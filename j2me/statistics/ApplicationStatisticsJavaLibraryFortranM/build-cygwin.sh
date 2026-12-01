#!/usr/bin/env bash

# Compiles the Fortran modules the Fortran converter generated with gfortran. Each file is compiled once, after the modules it uses (the order of the use lines), and
# the hand written runtime, the Fortran sources of the dependencies (META-INF/fortran/src of their jars),
# and this project are copied to one tree first. This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
# One locale however the script is started (Maven runs a plain bash.exe, a login shell sets en_US.UTF-8): the runtime
# hash sorts the runtime file names, so another sort order gives another hash and every dependency jar looks stale, and
# the gfortran messages the rules below match use ASCII quotes only in the C locale
export LC_ALL=C

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Fortran sources: $source_dir"
    exit 0
fi


rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$tree"
cp -R "$source_dir/." "$output_dir/src/"
# The runtime keeps java.* modules in java/... folders
cp -R "$runtime_dir/." "$tree/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
cp -R "$source_dir/." "$tree/"
# Variant classes (fortran-variants.txt, written by VariantMapper): a class several projects have (LogUtil, TsUtil...) is
# compiled by one chosen project only. gfortran orders a type's vtable by its compile context, so a class compiled twice
# has two layouts and a module that sees both fails ("Mismatch in components of derived type"). Any other project leaves
# its own copy out of the tree it compiles and out of the sources its jar gives its dependents, and uses the module of the
# chosen project's jar (its pom has an optional dependency on it).
variants_file="$(cygpath -u "${FORTRAN_VARIANTS:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/fortran/fortran-variants.txt}")"
# A line "!<artifactId>" keeps every class of that project (a leaf project of another variant group, such as JSEGyroSensor
# with the gyro classes, that no project of the build depends on: its own copies meet no other copy)
if [ -f "$variants_file" ] && ! tr -d '\r' < "$variants_file" | grep -qxF "!$artifact"; then
    while read -r variant chosen reason; do
        case "$variant" in ''|'#'*|'!'*) continue ;; esac
        [ "$chosen" = "$artifact" ] && continue
        if [ -f "$source_dir/$variant" ]; then
            echo "Fortran $variant: compiled by $chosen ($reason), its module is used"
            rm -f "$tree/$variant" "$output_dir/src/$variant"
        fi
    done < <(tr -d '\r' < "$variants_file")
fi

# gfortran can not open a path over the Windows 260 character limit, which a deep project folder plus a deep package
# reaches, so it compiles a short temporary copy of the tree
short_tree="$(mktemp -d /tmp/fortranXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || exit 1
mkdir -p jobj
# The compiled modules (.mod) of the dependencies, like Java class files: a dependency source that needs a module of an
# optional dependency of that dependency (not transitive) does not compile here but its module from its own build does
if [ -d "$dependency_dir/mod" ]; then
    cp "$dependency_dir/mod/"*.mod jobj/ 2>/dev/null
    # A project of another variant group (JSEGyroSensor with the gyro classes) unpacks the jar of that group to
    # target/fortran-preferred (a second unpack execution in its pom): its modules replace the copies the other jars ship
    preferred_dir="$dependency_dir/../../../fortran-preferred/META-INF/fortran/mod"
    if [ -d "$preferred_dir" ]; then
        echo "Fortran modules of the variant group: $(ls "$preferred_dir" | grep -c '\.mod$')"
        cp "$preferred_dir/"*.mod jobj/ 2>/dev/null
    fi
    # The runtime is compiled here from its source, so a module of the runtime from an older dependency build is removed:
    # a module compiled first (HashMap) would otherwise use the older one (Hashtable) and keep it
    # [[:space:]]* also takes the \r of a file with \r\n line ends (Cygwin sed keeps it)
    for module in $(cat $(find "$runtime_dir" -type f -name '*.f90') | sed -n 's/^module \([A-Za-z0-9_]*\)[[:space:]]*$/\1/p' | tr 'A-Z' 'a-z'); do
        rm -f "jobj/$module.mod"
    done
fi
gfortran_run() {
    "$compiler" "${compiler_flags[@]}" -Jjobj -c "$1" -o "jobj/$(echo "$1" | tr '/.' '__').o" 2>"jobj/$(echo "$1" | tr '/.' '__').log"
}
# The order the files compile in, from their module and use lines (a module after the modules it uses), so each file is
# compiled once instead of in passes that try every file left until no more compile. With "retry" only the files a used
# module of which (jobj/<module>.mod) is newer than their last compile (log) are listed: gfortran reads only the source
# and the modules it uses, so a file whose used modules did not change since it failed fails again.
cat > jobj/order.pl <<'PERL'
use strict;
use warnings;
use Time::HiRes qw(stat);
my ($mode, @files) = @ARGV;
my (%definedBy, %uses, %position);
for my $index (0 .. $#files) {
    my $file = $files[$index];
    $position{$file} = $index;
    open my $handle, '<', $file or next;
    my %seen;
    while (my $line = <$handle>) {
        if ($line =~ /^\s*module\s+(\w+)\s*$/i && lc $1 ne 'procedure') {
            $definedBy{lc $1} //= $file;
        } elsif ($line =~ /^\s*use\s*(?:,\s*\w+\s*::)?\s*(\w+)/i) {
            push @{$uses{$file}}, lc $1 unless $seen{lc $1}++;
        }
    }
    close $handle;
}
my @list = @files;
if ($mode eq 'retry') {
    @list = grep {
        my $file = $_;
        my $log = 'jobj/' . ($file =~ tr#/.#__#r) . '.log';
        my $logTime = (stat $log)[9];
        my $changed = !defined $logTime;
        for my $module (@{$uses{$file} || []}) {
            my $modTime = (stat "jobj/$module.mod")[9];
            $changed = 1 if defined $modTime && defined $logTime && $modTime > $logTime;
        }
        $changed;
    } @files;
}
my %in = map { $_ => 1 } @list;
my (%needs, %users);
for my $file (@list) {
    my %done;
    for my $module (@{$uses{$file} || []}) {
        my $other = $definedBy{$module};
        next unless defined $other && $other ne $file && $in{$other} && !$done{$other}++;
        $needs{$file}++;
        push @{$users{$other}}, $file;
    }
}
# Kahn's algorithm, the ready file first in the given order; files in a cycle (never compile) come last in the given order
my @ready = grep { !$needs{$_} } @list;
my (%placed, @ordered);
while (@ready) {
    @ready = sort { $position{$a} <=> $position{$b} } @ready;
    my $file = shift @ready;
    push @ordered, $file;
    $placed{$file} = 1;
    for my $user (@{$users{$file} || []}) {
        push @ready, $user if --$needs{$user} == 0;
    }
}
push @ordered, grep { !$placed{$_} } @list;
print "$_\n" for @ordered;
PERL
# A file (not of the runtime) compiles with "use x_m, only: <names>": the names of the module that the file mentions.
# Otherwise gfortran loads every name of every used module, and a module also has every name of the modules it uses (public
# by default), so a file using tens of modules loads the same thousands of names again and again (33 use lines of a merged
# module took 103 s, 2 s with only lists). The sources given to dependents (<output>/src) are not changed.
# A module compiled this way has only the names its file mentions, not every name of the modules it uses, so it is listed as
# partial (jobj/onlyuses/partial.txt, and <output>/mod/onlyuses.<artifact>.txt for dependents), and a name a file needs from
# a partial module comes from the module (found through the use lines of the sources) that has it, which is the module the
# partial module would have passed the name on from. A file that fails this way is compiled again as it is.
cat > jobj/onlyuses.pl <<'PERL'
use strict;
use warnings;
use Time::HiRes qw(stat);
# onlyuses.pl map <files...>: writes jobj/onlyuses/uses.txt, the use lines of every module of the sources
# onlyuses.pl file <file>: rewrites the use lines of the file
# onlyuses.pl partial <modules...>: prints the given modules that are partial
my ($mode, @arguments) = @ARGV;
if ($mode eq 'map') {
    mkdir 'jobj/onlyuses';
    open my $out, '>', 'jobj/onlyuses/uses.txt' or die;
    for my $file (@arguments) {
        open my $handle, '<', $file or next;
        my ($module, @edges);
        while (my $line = <$handle>) {
            if ($line =~ /^\s*module\s+(\w+)\s*$/i && lc $1 ne 'procedure') {
                $module = lc $1;
                @edges = ();
            } elsif (defined $module && $line =~ /^\s*end\s+module\b/i) {
                print $out join(' ', $module, @edges), "\n";
                undef $module;
            } elsif (defined $module && $line =~ /^\s*use\s+(\w+)\s*(?:,\s*only\s*:(.*))?$/i) {
                my ($used, $only) = (lc $1, $2);
                if (defined $only) {
                    my @names = map { lc } ($only =~ /(\w+)/g);
                    push @edges, "$used:" . join(',', @names);
                } else {
                    push @edges, $used;
                }
            }
        }
        close $handle;
    }
    close $out;
    exit 0;
}
my %uses;
if (open my $in, '<', 'jobj/onlyuses/uses.txt') {
    while (my $line = <$in>) {
        chomp $line;
        my ($module, @edges) = split / /, $line;
        $uses{$module} //= \@edges;
    }
    close $in;
}
my %listed;
if (open my $in, '<', 'jobj/onlyuses/partial.txt') {
    while (my $line = <$in>) {
        chomp $line;
        $listed{lc $line} = 1 if $line ne '';
    }
    close $in;
}
# Partial: compiled with only lists, or uses a partial module without an only list (a merged module's stub)
my %partial;
sub partial {
    my $module = shift;
    return $partial{$module} if exists $partial{$module};
    $partial{$module} = $listed{$module} ? 1 : 0;
    return 1 if $partial{$module};
    for my $edge (@{$uses{$module} || []}) {
        next if $edge =~ /:/;
        if (partial($edge)) {
            $partial{$module} = 1;
            last;
        }
    }
    return $partial{$module};
}
if ($mode eq 'partial') {
    print "$_\n" for grep { partial(lc $_) } @arguments;
    exit 0;
}
# The names in a module's .mod (its last list: 'name' ambiguous symbol), kept in jobj/onlyuses while the .mod does not change
my %symbols;
sub symbols {
    my $module = shift;
    return $symbols{$module} if exists $symbols{$module};
    my $mod = "jobj/$module.mod";
    return $symbols{$module} = undef unless -f $mod;
    my $list = "jobj/onlyuses/$module.txt";
    my @names;
    if (-f $list && (stat $list)[9] >= (stat $mod)[9]) {
        open my $in, '<', $list or return $symbols{$module} = undef;
        chomp(@names = <$in>);
        close $in;
    } else {
        open my $in, '-|', 'gzip', '-dc', $mod or return $symbols{$module} = undef;
        local $/;
        my $text = <$in>;
        close $in;
        return $symbols{$module} = undef unless defined $text;
        # The third part lists the generic names (interfaces, type names: ('name' 'module' symbols)), the last part every
        # name of the module ('name' ambiguous symbol, a type name capitalized)
        my @parts = split /\n\n/, $text;
        return $symbols{$module} = undef if @parts < 4;
        my %found;
        $found{lc $_} = 1 for $parts[2] =~ /\('([A-Za-z]\w*)'\s+'\w+'/g;
        $found{lc $_} = 1 for $parts[-1] =~ /'([A-Za-z]\w*)'\s+\d+\s+\d+/g;
        @names = sort keys %found;
        open my $out, '>', $list or return $symbols{$module} = undef;
        print $out "$_\n" for @names;
        close $out;
    }
    return $symbols{$module} = { map { $_ => 1 } @names };
}
# Where a name used from a module comes from: the module itself when its .mod has it, else (a partial module) the module
# its use lines lead to that has it
sub provider {
    my ($module, $name, $seen) = @_;
    return undef if $seen->{$module}++;
    my $symbols = symbols($module);
    return $module if defined $symbols && $symbols->{$name};
    return undef unless partial($module);
    for my $edge (@{$uses{$module} || []}) {
        my ($used, $only) = split /:/, $edge, 2;
        next if defined $only && !grep { $_ eq $name } split /,/, $only;
        my $found = provider($used, $name, $seen);
        return $found if defined $found;
    }
    return undef;
}
my ($file) = @arguments;
open my $handle, '<', $file or exit 1;
my @lines = <$handle>;
close $handle;
my %mentioned;
for my $line (@lines) {
    $mentioned{lc $1} = 1 while $line =~ /([A-Za-z]\w*)/g;
}
# A module name (jr_m) is in the names of a .mod too but is not an entity to import
delete $mentioned{$_} for grep { -f "jobj/$_.mod" } keys %mentioned;
my $changed = 0;
for my $line (@lines) {
    next unless $line =~ /^(\s*)use\s+(\w+)\s*(?:,\s*only\s*:(.*))?$/i;
    my ($indent, $module, $only) = ($1, lc $2, $3);
    next if defined $only && $only =~ /=>|&/;
    my $symbols = symbols($module);
    next unless defined $symbols;
    my @candidates;
    if (defined $only) {
        @candidates = map { lc } ($only =~ /(\w+)/g);
    } else {
        @candidates = grep { $mentioned{$_} } keys %$symbols;
        # A partial module passes on fewer names: the names the file mentions that the modules it uses have
        if (partial($module)) {
            my %more;
            my @stack = ($module);
            my %visited;
            while (@stack) {
                my $current = pop @stack;
                next if $visited{$current}++ || !partial($current);
                for my $edge (@{$uses{$current} || []}) {
                    my ($used) = split /:/, $edge;
                    my $usedSymbols = symbols($used);
                    if (defined $usedSymbols) {
                        $more{$_} = 1 for grep { $mentioned{$_} } keys %$usedSymbols;
                    }
                    push @stack, $used;
                }
            }
            my %have = map { $_ => 1 } @candidates;
            push @candidates, grep { !$have{$_} } keys %more;
        }
    }
    my %from;
    for my $name (@candidates) {
        my $provider = provider($module, $name, {});
        # A name no module has: the line stays as it is so the compile reports it as before
        if (!defined $provider) {
            %from = ();
            last if defined $only;
            next;
        }
        push @{$from{$provider}}, $name;
    }
    next if defined $only && !%from;
    # One line (statements separated by ;, the flags have no line length limit), so the line numbers of the compiler
    # messages are the line numbers of the source
    $from{$module} ||= [];
    $line = $indent . join('; ', map { "use $_, only: " . join(', ', sort @{$from{$_}}) } ($module, sort grep { $_ ne $module } keys %from)) . "\n";
    $changed = 1;
}
exit 0 unless $changed;
open my $out, '>', $file or exit 1;
print $out @lines;
close $out;
PERL
mkdir -p jobj/onlyuses jobj/onlyuses_original
# The partial modules of the dependencies
cat "$dependency_dir/mod"/onlyuses.*.txt 2>/dev/null | tr -d '\r' > jobj/onlyuses/partial.txt
# FORTRAN_ONLY_USES=false compiles every file as it is
only_uses="${FORTRAN_ONLY_USES:-true}"
compile() {
    local file="$1"
    if [ "$only_uses" = "true" ] && [ -f jobj/onlyuses/uses.txt ] && ! echo "${runtime_files:-}" | grep -qxF "$file" \
        && ! grep -q '^! [A-Za-z0-9_]* is in jcycle_' "$file"; then
        local original="jobj/onlyuses_original/$(echo "$file" | tr '/.' '__')"
        [ -f "$original" ] || cp "$file" "$original"
        perl jobj/onlyuses.pl file "$file"
        if ! cmp -s "$file" "$original"; then
            if gfortran_run "$file"; then
                cp "$original" "$file"
                sed -n 's/^[[:space:]]*module[[:space:]]\{1,\}\([A-Za-z0-9_]*\)[[:space:]]*$/\1/p' "$file" | tr 'A-Z' 'a-z' | grep -vx procedure >> jobj/onlyuses/partial.txt
                return 0
            fi
            cp "$original" "$file"
            local log="jobj/$(echo "$file" | tr '/.' '__').log"
            # Only an error about a name (one the only lists could have left out) can differ when compiled as it is: other
            # errors (types, a module that is not there) are the same, and compiling a failing merged module as it is
            # takes hours (GameJ2ME's second jcycle: 2 h 14 min, 82 s with only lists, the same first error)
            if ! grep -qE "IMPLICIT type|not found in module|has not been declared|before it is (defined|typed)|Unclassifiable statement|is not a member|ambiguous|Symbol '[^']*' at \(1\)|[Nn]o specific|already been used|is also the name" "$log"; then
                echo "$file" >> jobj/onlyuses_failed.txt
                return 1
            fi
            echo "$file $(grep -m1 "^Error" "$log")" >> jobj/onlyuses_fallback.txt
        fi
    fi
    gfortran_run "$file"
}
if ! compile allbinary_java.f90; then
    cat jobj/allbinary_java_f90.log
    echo "Fortran build failed: $artifact" >&2
    [ "$fail_on_error" = "true" ] && exit 1
    exit 0
fi
# The runtime, the dependencies, then this project, in the order of their use lines
own="$(cd "$source_dir" && find . -type f -name '*.f90' | sed 's|^\./||' | sort)"
runtime_files="$(cd "$runtime_dir" && find . -type f -name '*.f90' | sed 's|^\./||' | sort)"
remaining=$(find . -type f -name '*.f90' ! -name 'allbinary_java.f90' | sed 's|^\./||' | sort)
# A dependency source whose module (.mod) came with the dependency's own build is not compiled again, like a Java class
# file of a dependency: the module is already checked and compiling every dependency again (midp and its cycles) takes
# minutes per project. This project is always compiled, the runtime unless the dependency jars have its modules (below).
all_files="$remaining"
# The hash of the runtime sources: a dependency built against another runtime (its runtime.<artifact>.md5, written below
# next to its modules) has modules that do not match this runtime, so then every dependency source is compiled here
runtime_hash="$(cd "$runtime_dir" && cat $runtime_files | md5sum | cut -c1-32)"
dependencies_current=false
if [ -d "$dependency_dir/mod" ] && ls "$dependency_dir/mod"/runtime.*.md5 >/dev/null 2>&1; then
    dependencies_current=true
    for marker in "$dependency_dir/mod"/runtime.*.md5; do
        [ "$(cat "$marker")" = "$runtime_hash" ] || dependencies_current=false
    done
fi
# Dependencies built against this runtime have its modules (.mod) too, compiled from the same sources the same way (the same
# bytes as compiled here), so the runtime is not compiled again in every project: its modules come from the dependency jars
runtime_compiled=true
if [ "$dependencies_current" = "true" ]; then
    runtime_modules="$(cat $(find "$runtime_dir" -type f -name '*.f90') | sed -n 's/^module \([A-Za-z0-9_]*\)[[:space:]]*$/\1/p' | tr 'A-Z' 'a-z')"
    runtime_complete=true
    for module in $runtime_modules; do
        [ -f "$dependency_dir/mod/$module.mod" ] || runtime_complete=false
    done
    if [ "$runtime_complete" = "true" ]; then
        for module in $runtime_modules; do
            [ -f "jobj/$module.mod" ] || cp "$dependency_dir/mod/$module.mod" jobj/
        done
        runtime_compiled=false
        echo "Fortran runtime modules: from the dependency jars"
    fi
fi
if [ "$dependencies_current" = "true" ]; then
    if [ "$runtime_compiled" = "false" ]; then
        remaining="$(printf '%s\n' $remaining | grep -vxF "$runtime_files")"
    fi
    remaining="$(printf '%s\n' $remaining | perl -e '
        my ($modDir, $ownList, $runtimeList) = @ARGV;
        my %keep = map { $_ => 1 } (split(/\n/, $ownList), split(/\n/, $runtimeList));
        while (my $file = <STDIN>) {
            chomp $file;
            next if $file eq "";
            if (!$keep{$file} && open(my $handle, "<", $file)) {
                my $module;
                while (my $line = <$handle>) {
                    if ($line =~ /^module\s+(\w+)\s*$/i) { $module = lc $1; last; }
                }
                close $handle;
                next if defined $module && -f "$modDir/$module.mod";
            }
            print "$file\n";
        }' "$dependency_dir/mod" "$own" "$runtime_files")"
fi
echo "Fortran modules: $(echo "$own" | grep -c .)"
# After a module mismatch every module is compiled again from its source: compiling only the dependency sources that
# compile mixes their new modules with the modules already compiled against the dependency jars (one class in two
# layouts: a class of a merged cycle in its own build compiles standalone here), so all modules are removed first and
# only the modules of dependency sources that do not compile here come from the jars again
rebuild_all() {
    mkdir -p jobj/fromjars
    mv jobj/*.mod jobj/fromjars/ 2>/dev/null
    compile allbinary_java.f90
}
# After rebuild_all: the modules no source here compiled (a dependency file that needs an optional dependency of that
# dependency) come from the jars, then the files left are compiled again
rebuild_restore() {
    local restored=0
    for mod in jobj/fromjars/*.mod; do
        [ -f "$mod" ] || continue
        if [ ! -f "jobj/$(basename "$mod")" ]; then
            cp "$mod" jobj/
            restored=1
        fi
    done
    [ "$restored" = "1" ] && compile_passes
}
# The files left compile in the order of their use lines, then a file that failed is compiled again only when a module it
# uses changed since (a module compiled or restored later): the same files compile as with passes over every file left
compile_passes() {
    local mode=all candidates file next
    while [ -n "$remaining" ]; do
        candidates="$(perl jobj/order.pl $mode $remaining)"
        [ -z "$candidates" ] && break
        next=""
        for file in $remaining; do
            echo "$candidates" | grep -qxF "$file" || next="$next $file"
        done
        for file in $candidates; do
            compile "$file" || next="$next $file"
        done
        remaining="$(echo $next)"
        mode=retry
    done
}
# Fortran modules can not use each other: the modules of this project that use each other (ThreadPool and PooledThread) are
# merged into one module jcycle_<artifact md5>_N_m and each of their files becomes a module that uses it. A cycle never
# compiles, so it is merged before the compile (the passes used to find it only after no more files compiled).
cat > jobj/cyclemerge.pl <<'PERL'
use strict;
use warnings;
my (%fileOf, %uses, %text);
for my $file (@ARGV) {
    open my $handle, '<', $file or next;
    local $/;
    my $content = <$handle>;
    close $handle;
    next unless $content =~ /^module\s+(\w+)\s*$/m;
    my $module = lc $1;
    $fileOf{$module} = $file;
    $text{$file} = $content;
    $uses{$module} = [ map { lc } ($content =~ /^\s*use\s+(\w+)/mg) ];
}
my ($counter, @stack, %onStack, %index, %low, @components) = (0);
my $strong;
$strong = sub {
    my $vertex = shift;
    $index{$vertex} = $low{$vertex} = $counter++;
    push @stack, $vertex;
    $onStack{$vertex} = 1;
    for my $next (@{$uses{$vertex}}) {
        next unless exists $fileOf{$next};
        if (!exists $index{$next}) {
            $strong->($next);
            $low{$vertex} = $low{$next} if $low{$next} < $low{$vertex};
        } elsif ($onStack{$next}) {
            $low{$vertex} = $index{$next} if $index{$next} < $low{$vertex};
        }
    }
    if ($low{$vertex} == $index{$vertex}) {
        my @component;
        my $member;
        do {
            $member = pop @stack;
            $onStack{$member} = 0;
            push @component, $member;
        } while ($member ne $vertex);
        push @components, [@component] if @component > 1;
    }
};
for my $module (sort keys %fileOf) {
    $strong->($module) unless exists $index{$module};
}
my $number = 0;
for my $component (@components) {
    $number++;
    my %member = map { $_ => 1 } @$component;
    #The merged module name is unique to this project (its artifact): the .mod files of every dependency are unpacked to
    #one folder, so jcycle1_m of one dependency would replace jcycle1_m of another
    my $name = "jcycle_" . $ENV{JCYCLE_PREFIX} . "_${number}_m";
    my (%seen, @useLines);
    my ($spec, $procedures, $after) = ('', '', '');
    my (@typeOrder, %typeParent, %typeText);
    #A parent type is declared before a type that extends it (Shape before DeviceRectangle), so a module comes after the
    #modules of the component that declare the types it extends
    my (%declares, %extends);
    for my $module (@$component) {
        $declares{$module} = [ map { lc } ($text{$fileOf{$module}} =~ /^\s*type\s*(?:,[^:]*)?::\s*(\w+)/mg) ];
        $extends{$module} = [ map { lc } ($text{$fileOf{$module}} =~ /^\s*type\s*,\s*extends\s*\(\s*(\w+)\s*\)/mg) ];
    }
    my (%declaredBy, @ordered, %placed);
    for my $module (@$component) {
        $declaredBy{$_} = $module for @{$declares{$module}};
    }
    my @pending = sort @$component;
    while (@pending) {
        my @next;
        my $progress = 0;
        for my $module (@pending) {
            my $ready = 1;
            for my $parent (@{$extends{$module}}) {
                my $owner = $declaredBy{$parent};
                $ready = 0 if defined $owner && $owner ne $module && !$placed{$owner};
            }
            if ($ready) {
                push @ordered, $module;
                $placed{$module} = 1;
                $progress = 1;
            } else {
                push @next, $module;
            }
        }
        if (!$progress) {
            push @ordered, @next;
            last;
        }
        @pending = @next;
    }
    for my $module (@ordered) {
        my @lines = split /\n/, $text{$fileOf{$module}}, -1;
        my ($moduleLine) = grep { $lines[$_] =~ /^module\s+\w+\s*$/ } 0 .. $#lines;
        my ($implicitLine) = grep { $_ > $moduleLine && $lines[$_] =~ /^\s*implicit none\s*$/ } 0 .. $#lines;
        my ($endLine) = grep { $_ > $implicitLine && $lines[$_] =~ /^end module\b/i } 0 .. $#lines;
        my ($containsLine) = grep { $_ > $implicitLine && $_ < $endLine && $lines[$_] =~ /^contains\s*$/ } 0 .. $#lines;
        $containsLine = $endLine unless defined $containsLine;
        for my $line (@lines[$moduleLine + 1 .. $implicitLine - 1]) {
            if ($line =~ /^\s*use\s+(\w+)/ && !$member{lc $1}) {
                push @useLines, $line unless $seen{lc $line}++;
            }
        }
        #The derived types go first (a module variable such as class(Gauge), pointer :: Alert_jcell_NULL_GAUGE needs the
        #type of another module) and the other declarations after them
        my $inType = 0;
        for my $line (@lines[$implicitLine + 1 .. $containsLine - 1]) {
            if (!$inType && $line =~ /^\s*type\s*(?:,[^:]*)?::\s*(\w+)/) {
                $inType = 1;
                my $typeName = lc $1;
                my ($parent) = $line =~ /extends\s*\(\s*(\w+)\s*\)/i;
                push @typeOrder, $typeName;
                $typeParent{$typeName} = defined $parent ? lc $parent : '';
                $typeText{$typeName} = '';
            }
            if ($inType) {
                $typeText{$typeOrder[-1]} .= "$line\n";
                $inType = 0 if $line =~ /^\s*end\s*type\b/i;
            } else {
                $spec .= "$line\n";
            }
        }
        $procedures .= join("\n", @lines[$containsLine + 1 .. $endLine - 1]) . "\n" if $containsLine < $endLine;
        $after .= join("\n", @lines[$endLine + 1 .. $#lines]) . "\n";
    }
    #The types with each parent before the types that extend it
    my ($types, %typeDone) = ('');
    my $addType;
    $addType = sub {
        my $typeName = shift;
        return if $typeDone{$typeName}++;
        my $parent = $typeParent{$typeName};
        $addType->($parent) if $parent ne '' && exists $typeText{$parent};
        $types .= $typeText{$typeName};
    };
    $addType->($_) for @typeOrder;
    $spec = "$types$spec";
    #An associate of a function of this merged module (associate (x => ChoiceItem_jcast(...))), or of a type bound
    #procedure of a type of this merged module (associate (x => layer%jm_getPartInterfaceArray_0()), all its procedures
    #with one result type), is a block with a variable of the function's result type: gfortran does not know the type of
    #a function defined later in the module
    my (%resultSpec, %resultDims, %bindings);
    #The next lines are in a lookahead so a short function does not hide the one after it
    while ($procedures =~ /function\s+(\w+)\s*\([^)]*\)\s*result\(jresult\)\s*\n(?=((?:[^\n]*\n){0,12}))/g) {
        my ($function, $body) = (lc $1, $2);
        if ($body =~ /^\s*((?:class|type)\(\w+\)[^:\n]*|character\(len=:\)[^:\n]*|integer\(\d\)[^:\n]*|real\(\d\)[^:\n]*|logical[^:\n]*)::\s*jresult(\([:,]+\))?\s*$/m) {
            my ($declaration, $dims) = ($1, defined $2 ? $2 : '');
            $declaration =~ s/\s+$//;
            $resultSpec{$function} = $declaration;
            $resultDims{$function} = $dims;
        }
    }
    while ($types =~ /^\s*procedure\s*::\s*(\w+)\s*=>\s*(\w+)\s*$/mg) {
        push @{$bindings{lc $1}}, lc $2;
    }
    my @procedureLines = split /\n/, $procedures, -1;
    for my $index (0 .. $#procedureLines) {
        next unless $procedureLines[$index] =~ /^(\s*)associate \((\w+) => ((?:\w+%)*)(\w+)(\(.*\))\)\s*$/;
        my ($indent, $variable, $object, $name, $arguments) = ($1, $2, $3, lc $4, $5);
        my $function = $name;
        if ($object ne '') {
            #A type bound procedure: every procedure bound to the name in this module has the same result type
            my @functions = @{$bindings{$name} || []};
            next unless @functions;
            my %specs = map { (exists $resultSpec{$_} ? $resultSpec{$_} . '|' . $resultDims{$_} : '') => 1 } @functions;
            next if keys %specs != 1 || exists $specs{''};
            $function = $functions[0];
        }
        next unless exists $resultSpec{$function};
        my $declaration = $resultSpec{$function};
        my $dims = $resultDims{$function};
        my $operator = $declaration =~ /pointer/ ? '=>' : '=';
        my $call = $procedureLines[$index] =~ /=> ((?:\w+%)*\w+\(.*\))\)\s*$/ ? $1 : '';
        my $depth = 0;
        for my $end ($index + 1 .. $#procedureLines) {
            if ($procedureLines[$end] =~ /^\s*associate \(/) {
                $depth++;
            } elsif ($procedureLines[$end] =~ /^\s*end associate\s*$/) {
                if ($depth == 0) {
                    $procedureLines[$end] =~ s/end associate/end block/;
                    last;
                }
                $depth--;
            }
        }
        $procedureLines[$index] = "${indent}block\n${indent}$declaration :: $variable$dims\n${indent}$variable $operator $call";
    }
    $procedures = join "\n", @procedureLines;
    #The external constructor wrappers after the modules use the merged module
    for my $module (@$component) {
        $after =~ s/^(\s*use\s+)$module\b/$1$name/mgi;
    }
    open my $output, '>', "$name.f90" or die "$name.f90";
    print $output "! Modules that use each other merged into one module since Fortran modules can not use each other\nmodule $name\n"
        . join("\n", @useLines) . "\n  implicit none\n$spec\ncontains\n$procedures\nend module $name\n$after";
    close $output;
    print "$name.f90\n";
    for my $module (@$component) {
        my $file = $fileOf{$module};
        my ($original) = $text{$file} =~ /^module\s+(\w+)\s*$/m;
        open my $stub, '>', $file or die $file;
        print $stub "! $original is in $name with the modules that use each other\nmodule $original\n  use $name\n  implicit none\nend module $original\n";
        close $stub;
    }
}
PERL
cycle_prefix="$(printf '%s' "$artifact" | md5sum | cut -c1-8)"
# Only this project's files are merged: a dependency file left uncompiled (it needs a module of an optional dependency
# of that dependency) keeps the module of its jar, so merging it here would make a second copy of its class in this
# project's merged module (SmallIntegerSingletonFactory in GameConfiguration's jcycle and in BasicMath: one type in two
# layouts, "Mismatch in components of derived type")
own_remaining=""
for file in $remaining; do
    echo "$own" | grep -qxF "$file" && own_remaining="$own_remaining $file"
done
merged="$(JCYCLE_PREFIX="$cycle_prefix" perl jobj/cyclemerge.pl $own_remaining)"
if [ -n "$merged" ]; then
    echo "Fortran merged modules that use each other: $(echo $merged)"
    remaining="$(echo $merged $remaining)"
    all_files="$(echo $merged $all_files)"
fi
# The use lines of every module (after the merge) for the only lists
perl jobj/onlyuses.pl map $(find . -type f -name "*.f90" | sed "s|^./||")
compile_passes
# A dependency module compiled against an older runtime (a JObject binding added since) does not match the runtime
# compiled here ("Mismatch in components of derived type"), so then the dependency sources are compiled here after all
stale=""
for file in $remaining; do
    if grep -qE "Mismatch in components of derived type|created by a different version" "jobj/$(echo "$file" | tr '/.' '__').log" 2>/dev/null; then
        stale="$file"
        break
    fi
done
if [ -n "$stale" ] && [ "$dependencies_current" = "true" ]; then
    # gfortran orders the bindings of a type's vtable by its compile context, so a class compiled twice (a dependency
    # rebuilt after the jars built against it) has two layouts. Compiling dependency sources here would add a third, so
    # the dependency jars have to be built again in order (base, microemu, the stubs, then the root without base).
    echo "Fortran dependency jars were built against another compile of a class ($stale): rebuild the dependencies in order"
elif [ -n "$stale" ]; then
    # Dependencies built against another runtime: their sources are compiled here
    echo "Fortran dependency modules older than the runtime ($stale): compiling the dependency sources"
    rebuild_all
    remaining="$all_files"
    compile_passes
    rebuild_restore
fi
# The files compiled again as they are after a failed compile with only lists
if [ -s jobj/onlyuses_fallback.txt ]; then
    echo "Fortran compiled again without only lists: $(cut -d" " -f1 jobj/onlyuses_fallback.txt | sort -u | grep -c .)"
    sed "s/^/  /" jobj/onlyuses_fallback.txt
fi
if [ -s jobj/onlyuses_failed.txt ]; then
    echo "Fortran failed with only lists, not a name error (not compiled again): $(sort -u jobj/onlyuses_failed.txt | grep -c .)"
fi
# A dependency file can need a module of an optional dependency of that dependency (not transitive like Java), so only
# this project's files must compile
failed=""
for file in $remaining; do
    if echo "$own" | grep -qxF "$file" || case "$file" in jcycle*) true;; *) false;; esac; then
        # A class a dependency already has (NullJ2ME NullCanvas and the microemu-midp NullCanvas, same Java name): a
        # module that uses the merged module of the dependency's class gets that class's type too, so this file's type
        # is defined twice. Like a duplicate class on a Java class path the dependency's module is used.
        module="$(sed -n 's/^module \([A-Za-z0-9_]*\)[[:space:]]*$/\1/p' "$file" | head -1 | tr 'A-Z' 'a-z')"
        log="jobj/$(echo "$file" | tr '/.' '__').log"
        # The first error is that this module's own type (module X_m, type X) is defined already: a module it uses has it
        first_error="$(grep -m1 '^Error:' "$log" 2>/dev/null)"
        # or a module it uses uses another module of this name (J2MEOnly TsUtil uses the microemu Displayable, whose merged
        # module uses the TsUtil microemu was compiled with)
        if [ -n "$module" ] && echo "$first_error" | grep -qE "^Error: (Derived type definition of '${module%_m}' at \(1\) has already been defined|'${module}' of module '[a-z0-9_]+', imported at \(1\), is also the name of the current program unit)"; then
            echo "Fortran $file: $module is a class of a dependency (its module is used)"
            # gfortran deletes the .mod of a module whose compile fails, so this file's failed compile removed the
            # dependency's module: it comes from the dependency jar again
            if [ -f "$dependency_dir/mod/$module.mod" ] && [ ! -f "jobj/$module.mod" ]; then
                cp "$dependency_dir/mod/$module.mod" jobj/
                restored_duplicate=1
            fi
            continue
        fi
        failed="$failed $file"
    fi
done
# The files that failed for a dependency module a duplicate's compile deleted (OpenGLESDeviceImageTranslate uses
# OpenGLESImage_m) are compiled again with the restored module
if [ -n "$failed" ] && [ "${restored_duplicate:-0}" = "1" ]; then
    echo "Fortran restored dependency modules of duplicate classes: compiling the failed files again"
    remaining="$(echo $failed)"
    compile_passes
    failed="$remaining"
fi
if [ -n "$failed" ]; then
    for file in $failed; do
        echo "== $file"
        # A merged module (jcycleN_m) has the errors of every module it merged
        case "$file" in jcycle*) lines=400;; *) lines=40;; esac
        head -$lines "jobj/$(echo "$file" | tr '/.' '__').log"
    done
    echo "Fortran build failed: $artifact" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
fi
# The modules for the projects that depend on this one (META-INF/fortran/mod of the jar)
mkdir -p "$output_dir/mod"
cp jobj/*.mod "$output_dir/mod/" 2>/dev/null
# The modules compiled with only lists (and the modules that pass on their names) for the dependents
(cd jobj && ls *.mod 2>/dev/null | sed "s/.mod$//") | xargs perl jobj/onlyuses.pl partial > "$output_dir/mod/onlyuses.$artifact.txt"
# The runtime these modules were compiled against
echo "$runtime_hash" > "$output_dir/mod/runtime.$artifact.md5"
echo "Fortran compiled: $artifact"
exit 0
