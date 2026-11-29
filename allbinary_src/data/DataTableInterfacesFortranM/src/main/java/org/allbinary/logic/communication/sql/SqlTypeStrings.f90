! Generated Code Do Not Modify
! package org.allbinary.logic.communication.sql
module SqlTypeStrings_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: SqlTypeStrings
    character(len=:), allocatable :: f_CHAR_COLUMN
    character(len=:), allocatable :: f_INT_COLUMN
    character(len=:), allocatable :: f_MAX_SIZE
    character(len=:), allocatable :: f_SIXTY_SIZE
    character(len=:), allocatable :: f_NOT_NULL
    character(len=:), allocatable :: f_ONE_SIZE
    character(len=:), allocatable :: f_TWO_SIZE
    character(len=:), allocatable :: f_THREE_SIZE
    character(len=:), allocatable :: f_SIX_SIZE
    character(len=:), allocatable :: f_ELEVEN_SIZE
    character(len=:), allocatable :: f_TWELVE_SIZE
    character(len=:), allocatable :: f_ONE_KB_CHAR_COLUMN
    character(len=:), allocatable :: f_MAX_CHAR_COLUMN
    character(len=:), allocatable :: f_MAX_CHAR_COLUMN_NOT_NULL
    character(len=:), allocatable :: f_SIXTY_CHAR_COLUMN_NOT_NULL
    character(len=:), allocatable :: f_ONE_CHAR_COLUMN_NOT_NULL
    character(len=:), allocatable :: f_SIX_CHAR_COLUMN_NOT_NULL
    character(len=:), allocatable :: f_TWELVE_CHAR_COLUMN_NOT_NULL
    character(len=:), allocatable :: f_TWO_INT_NOT_NULL
    character(len=:), allocatable :: f_THREE_INT_NOT_NULL
    character(len=:), allocatable :: f_FOUR_INT_NOT_NULL
    character(len=:), allocatable :: f_MAX_INT_NOT_NULL
    character(len=:), allocatable :: f_MAX_INT_UNSIGNED
    character(len=:), allocatable :: f_MAX_INT_UNSIGNED_NOT_NULL
    character(len=:), allocatable :: f_MAX_BIG_INT_NOT_NULL
    character(len=:), allocatable :: f_MAX_BIG_INT_UNSIGNED
    character(len=:), allocatable :: f_MAX_BIG_INT_UNSIGNED_NOT_NULL
    character(len=:), allocatable :: f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL
    character(len=:), allocatable :: f_LONG_BLOB
    character(len=:), allocatable :: f_BLOB
    character(len=:), allocatable :: f_BLOB_NOT_NULL
  end type

  class(SqlTypeStrings), pointer, save :: SqlTypeStrings_jcell_instance => null()
  logical, save :: SqlTypeStrings_jset_instance = .false.

contains

  function SqlTypeStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SqlTypeStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SqlTypeStrings)
      jresult => object
    end select
  end function

  function SqlTypeStrings_jstatic_instance() result(jresult)
    class(SqlTypeStrings), pointer :: jresult
    if (.not. SqlTypeStrings_jset_instance) then
      SqlTypeStrings_jset_instance = .true.
      SqlTypeStrings_jcell_instance => SqlTypeStrings_jnew_0()
    end if
    jresult => SqlTypeStrings_jcell_instance
  end function

  subroutine SqlTypeStrings_jsetstatic_instance(jvalue)
    class(SqlTypeStrings), target, optional :: jvalue
    SqlTypeStrings_jset_instance = .true.
    if (present(jvalue)) then
      SqlTypeStrings_jcell_instance => jvalue
    else
      SqlTypeStrings_jcell_instance => null()
    end if
  end subroutine

  function SqlTypeStrings_jnew_0() result(this)
    class(SqlTypeStrings), pointer :: this
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(CommonSeps), pointer :: jtemp6
    class(CommonSeps), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(CommonSeps), pointer :: jtemp13
    class(CommonSeps), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(CommonSeps), pointer :: jtemp22
    class(CommonSeps), pointer :: jtemp23
    class(CommonSeps), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(CommonSeps), pointer :: jtemp31
    class(CommonSeps), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(CommonSeps), pointer :: jtemp39
    class(CommonSeps), pointer :: jtemp40
    class(StringMaker), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(StringMaker), pointer :: jtemp44
    class(StringMaker), pointer :: jtemp45
    class(StringMaker), pointer :: jtemp46
    class(CommonSeps), pointer :: jtemp47
    class(CommonSeps), pointer :: jtemp48
    class(StringMaker), pointer :: jtemp49
    class(StringMaker), pointer :: jtemp50
    class(StringMaker), pointer :: jtemp51
    class(StringMaker), pointer :: jtemp52
    class(StringMaker), pointer :: jtemp53
    class(StringMaker), pointer :: jtemp54
    class(CommonSeps), pointer :: jtemp55
    class(CommonSeps), pointer :: jtemp56
    allocate(this)
    this%jclass = 'SqlTypeStrings'
    this%f_CHAR_COLUMN = ''
    this%f_INT_COLUMN = ''
    this%f_MAX_SIZE = ''
    this%f_SIXTY_SIZE = ''
    this%f_NOT_NULL = ''
    this%f_ONE_SIZE = ''
    this%f_TWO_SIZE = ''
    this%f_THREE_SIZE = ''
    this%f_SIX_SIZE = ''
    this%f_ELEVEN_SIZE = ''
    this%f_TWELVE_SIZE = ''
    this%f_ONE_KB_CHAR_COLUMN = ''
    this%f_MAX_CHAR_COLUMN = ''
    this%f_MAX_CHAR_COLUMN_NOT_NULL = ''
    this%f_SIXTY_CHAR_COLUMN_NOT_NULL = ''
    this%f_ONE_CHAR_COLUMN_NOT_NULL = ''
    this%f_SIX_CHAR_COLUMN_NOT_NULL = ''
    this%f_TWELVE_CHAR_COLUMN_NOT_NULL = ''
    this%f_TWO_INT_NOT_NULL = ''
    this%f_THREE_INT_NOT_NULL = ''
    this%f_FOUR_INT_NOT_NULL = ''
    this%f_MAX_INT_NOT_NULL = ''
    this%f_MAX_INT_UNSIGNED = ''
    this%f_MAX_INT_UNSIGNED_NOT_NULL = ''
    this%f_MAX_BIG_INT_NOT_NULL = ''
    this%f_MAX_BIG_INT_UNSIGNED = ''
    this%f_MAX_BIG_INT_UNSIGNED_NOT_NULL = ''
    this%f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = ''
    this%f_LONG_BLOB = ''
    this%f_BLOB = ''
    this%f_BLOB_NOT_NULL = ''
    this%f_CHAR_COLUMN = 'VARCHAR'
    this%f_INT_COLUMN = 'VARCHAR'
    this%f_MAX_SIZE = '(255)'
    this%f_SIXTY_SIZE = '(60)'
    this%f_NOT_NULL = 'NOT NULL'
    this%f_ONE_SIZE = '(1)'
    this%f_TWO_SIZE = '(2)'
    this%f_THREE_SIZE = '(3)'
    this%f_SIX_SIZE = '(6)'
    this%f_ELEVEN_SIZE = '(11)'
    this%f_TWELVE_SIZE = '(12)'
    jtemp6 => CommonSeps_jm_getInstance_0()
    jtemp5 => StringMaker_jnew_0()
    jtemp4 => jtemp5%jm_append_1(jtemp6%f_SPACE)
    jtemp7 => CommonSeps_jm_getInstance_0()
    jtemp3 => jtemp4%jm_append_1(this%f_CHAR_COLUMN)
    jtemp2 => jtemp3%jm_append_1('(1024)')
    jtemp1 => jtemp2%jm_append_1(jtemp7%f_COMMA_SEP)
    this%f_ONE_KB_CHAR_COLUMN = jtemp1%jm_toString_0()
    jtemp13 => CommonSeps_jm_getInstance_0()
    jtemp12 => StringMaker_jnew_0()
    jtemp11 => jtemp12%jm_append_1(jtemp13%f_SPACE)
    jtemp14 => CommonSeps_jm_getInstance_0()
    jtemp10 => jtemp11%jm_append_1(this%f_CHAR_COLUMN)
    jtemp9 => jtemp10%jm_append_1(this%f_MAX_SIZE)
    jtemp8 => jtemp9%jm_append_1(jtemp14%f_COMMA_SEP)
    this%f_MAX_CHAR_COLUMN = jtemp8%jm_toString_0()
    jtemp22 => CommonSeps_jm_getInstance_0()
    jtemp21 => StringMaker_jnew_0()
    jtemp20 => jtemp21%jm_append_1(jtemp22%f_SPACE)
    jtemp23 => CommonSeps_jm_getInstance_0()
    jtemp19 => jtemp20%jm_append_1(this%f_CHAR_COLUMN)
    jtemp18 => jtemp19%jm_append_1(this%f_MAX_SIZE)
    jtemp24 => CommonSeps_jm_getInstance_0()
    jtemp17 => jtemp18%jm_append_1(jtemp23%f_SPACE)
    jtemp16 => jtemp17%jm_append_1(this%f_NOT_NULL)
    jtemp15 => jtemp16%jm_append_1(jtemp24%f_COMMA_SEP)
    this%f_MAX_CHAR_COLUMN_NOT_NULL = jtemp15%jm_toString_0()
    jtemp31 => CommonSeps_jm_getInstance_0()
    jtemp30 => StringMaker_jnew_0()
    jtemp29 => jtemp30%jm_append_1(jtemp31%f_SPACE)
    jtemp28 => jtemp29%jm_append_1(this%f_CHAR_COLUMN)
    jtemp32 => CommonSeps_jm_getInstance_0()
    jtemp27 => jtemp28%jm_append_1(this%f_SIXTY_SIZE)
    jtemp26 => jtemp27%jm_append_1(this%f_NOT_NULL)
    jtemp25 => jtemp26%jm_append_1(jtemp32%f_COMMA_SEP)
    this%f_SIXTY_CHAR_COLUMN_NOT_NULL = jtemp25%jm_toString_0()
    jtemp39 => CommonSeps_jm_getInstance_0()
    jtemp38 => StringMaker_jnew_0()
    jtemp37 => jtemp38%jm_append_1(jtemp39%f_SPACE)
    jtemp36 => jtemp37%jm_append_1(this%f_CHAR_COLUMN)
    jtemp40 => CommonSeps_jm_getInstance_0()
    jtemp35 => jtemp36%jm_append_1(this%f_ONE_SIZE)
    jtemp34 => jtemp35%jm_append_1(this%f_NOT_NULL)
    jtemp33 => jtemp34%jm_append_1(jtemp40%f_COMMA_SEP)
    this%f_ONE_CHAR_COLUMN_NOT_NULL = jtemp33%jm_toString_0()
    jtemp47 => CommonSeps_jm_getInstance_0()
    jtemp46 => StringMaker_jnew_0()
    jtemp45 => jtemp46%jm_append_1(jtemp47%f_SPACE)
    jtemp44 => jtemp45%jm_append_1(this%f_CHAR_COLUMN)
    jtemp48 => CommonSeps_jm_getInstance_0()
    jtemp43 => jtemp44%jm_append_1(this%f_SIX_SIZE)
    jtemp42 => jtemp43%jm_append_1(this%f_NOT_NULL)
    jtemp41 => jtemp42%jm_append_1(jtemp48%f_COMMA_SEP)
    this%f_SIX_CHAR_COLUMN_NOT_NULL = jtemp41%jm_toString_0()
    jtemp55 => CommonSeps_jm_getInstance_0()
    jtemp54 => StringMaker_jnew_0()
    jtemp53 => jtemp54%jm_append_1(jtemp55%f_SPACE)
    jtemp52 => jtemp53%jm_append_1(this%f_CHAR_COLUMN)
    jtemp56 => CommonSeps_jm_getInstance_0()
    jtemp51 => jtemp52%jm_append_1(this%f_TWELVE_SIZE)
    jtemp50 => jtemp51%jm_append_1(this%f_NOT_NULL)
    jtemp49 => jtemp50%jm_append_1(jtemp56%f_COMMA_SEP)
    this%f_TWELVE_CHAR_COLUMN_NOT_NULL = jtemp49%jm_toString_0()
    this%f_TWO_INT_NOT_NULL = ' INT(2) NOT NULL, '
    this%f_THREE_INT_NOT_NULL = ' INT(3) NOT NULL, '
    this%f_FOUR_INT_NOT_NULL = ' INT(4) NOT NULL, '
    this%f_MAX_INT_NOT_NULL = ' INT(11) NOT NULL, '
    this%f_MAX_INT_UNSIGNED = ' INT(11) UNSIGNED, '
    this%f_MAX_INT_UNSIGNED_NOT_NULL = ' INT(11) UNSIGNED NOT NULL, '
    this%f_MAX_BIG_INT_NOT_NULL = ' BIGINT(19) NOT NULL, '
    this%f_MAX_BIG_INT_UNSIGNED = ' BIGINT(19) UNSIGNED, '
    this%f_MAX_BIG_INT_UNSIGNED_NOT_NULL = ' BIGINT(19) UNSIGNED NOT NULL, '
    this%f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = ' BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,'
    this%f_LONG_BLOB = ' LONGBLOB, '
    this%f_BLOB = ' BLOB, '
    this%f_BLOB_NOT_NULL = ' BLOB NOT NULL, '
  end function

  recursive function SqlTypeStrings_jm_getInstance_0() result(jresult)
    class(SqlTypeStrings), pointer :: jresult
        jresult => SqlTypeStrings_jstatic_instance()
        return
  end function
end module SqlTypeStrings_m

