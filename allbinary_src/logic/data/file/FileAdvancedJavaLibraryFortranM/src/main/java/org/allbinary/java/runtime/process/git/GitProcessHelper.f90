! 
! AllBinary Open License Version 1 
! Copyright (c) 2026 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot 
!   
! Generated Code Do Not Modify
! package org.allbinary.java.runtime.process.git
module GitProcessHelper_m
  use JR_m
  use File_m
  use IOException_m
  use StandardCharsets_m
  use ArrayList_m
  use List_m
  use LogUtil_m
  use AbFile_m
  use AbFileNativeUtil_m
  use TrackedStrings_m
  use StringMaker_m
  use CommonStrings_m
  use ProcessBuilder_m
  use Process_m
  implicit none

  type, extends(JObject) :: GitProcessHelper
    class(TrackedStrings), pointer :: f_trackedStrings => null()
  contains
    procedure :: jm_trackedFiles_2 => GitProcessHelper_jm_trackedFiles_2
    procedure :: jm_trackedFiles_3 => GitProcessHelper_jm_trackedFiles_3
    procedure :: jm_isTracked_1 => GitProcessHelper_jm_isTracked_1
  end type

  class(GitProcessHelper), pointer, save :: GitProcessHelper_jcell_instance => null()
  logical, save :: GitProcessHelper_jset_instance = .false.

contains

  function GitProcessHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GitProcessHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GitProcessHelper)
      jresult => object
    end select
  end function

  function GitProcessHelper_jstatic_instance() result(jresult)
    class(GitProcessHelper), pointer :: jresult
    if (.not. GitProcessHelper_jset_instance) then
      GitProcessHelper_jset_instance = .true.
      GitProcessHelper_jcell_instance => GitProcessHelper_jnew_0()
    end if
    jresult => GitProcessHelper_jcell_instance
  end function

  subroutine GitProcessHelper_jsetstatic_instance(jvalue)
    class(GitProcessHelper), target, optional :: jvalue
    GitProcessHelper_jset_instance = .true.
    if (present(jvalue)) then
      GitProcessHelper_jcell_instance => jvalue
    else
      GitProcessHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function GitProcessHelper_jnew_0() result(this)
    class(GitProcessHelper), pointer :: this
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: j_THIS_IS_SLOW
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GitProcessHelper'
    this%f_trackedStrings => TrackedStrings_jm_getInstance_0()
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_THIS_IS_SLOW = 'This is slow consider path exclusion instead'
        call j_logUtil%jm_putF_3(j_THIS_IS_SLOW, this, j_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function GitProcessHelper_jm_getInstance_0() result(jresult)
    class(GitProcessHelper), pointer :: jresult
        jresult => GitProcessHelper_jstatic_instance()
        return
  end function

  recursive function GitProcessHelper_jm_trackedFiles_2(this, j_rootAsString, j_pathspec) result(jresult)
    class(GitProcessHelper), target :: this
    character(len=*), intent(in) :: j_rootAsString
    character(len=*), intent(in) :: j_pathspec
    class(JObject), pointer :: jresult
        jresult => this%jm_trackedFiles_3(j_rootAsString, j_pathspec, '.java')
        return
  end function

  recursive function GitProcessHelper_jm_trackedFiles_3(this, j_rootAsString, j_pathspec, j_suffix) result(jresult)
    class(GitProcessHelper), target :: this
    character(len=*), intent(in) :: j_rootAsString
    character(len=*), intent(in) :: j_pathspec
    character(len=*), intent(in) :: j_suffix
    class(JObject), pointer :: jresult
    class(Process), pointer :: j_process
    integer(4), allocatable :: j_output(:)
    integer(4) :: j_exitCode
    class(JObject), pointer :: j_files
    integer(4) :: j_start
    character(len=:), allocatable :: j_relativePath
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(ProcessBuilder), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N78054 => ProcessBuilder_jstatic_Redirect())
        jtemp2 => ProcessBuilder_jnew_7(this%f_trackedStrings%f_GIT_COMMAND, this%f_trackedStrings%f_CHANGE_DIRECTORY_OPTION, j_rootAsString, this%f_trackedStrings%f_LIST_FILES_COMMAND, this%f_trackedStrings%f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this%f_trackedStrings%f_PATHSPEC_SEPARATOR, j_pathspec)
        jtemp1 => jtemp2%jm_redirectError_1(jstatic_N78054%f_INHERIT)
        j_process => jtemp1%jm_start_0()
        end associate
        jtemp3 => j_process%jm_getInputStream_0()
        j_output = jtemp3%jm_readAllBytes_0()
        j_exitCode = j_process%jm_waitFor_0()
        if ((j_exitCode /= 0)) then
            jtemp8 => StringMaker_jnew_0()
            jtemp7 => jtemp8%jm_append_1('git ls-files failed for ')
            jtemp6 => jtemp7%jm_append_1(j_rootAsString)
            jtemp5 => jtemp6%jm_append_1(' with exit code ')
            jtemp4 => jtemp5%jm_appendint_1(j_exitCode)
            error stop JR_toString(JR_newJObject('IllegalStateException'))
        end if
        j_files => ArrayList_jnew_0()
        j_start = 0
        continue
        j_index = 0
        do while ((j_index < size(j_output, 1)))
            if ((j_output((j_index) + 1) == 0)) then
                j_relativePath = JR_fromChars(j_output, j_start, (j_index - j_start), StandardCharsets_jstatic_UTF_8())
                if (JR_endsWith(j_relativePath, j_suffix)) then
                    call j_files%jm_add_1(j_relativePath)
                end if
                j_start = (j_index + 1)
            end if
            j_index = j_index + 1
        end do
        jresult => j_files
        return
  end function

  recursive function GitProcessHelper_jm_isTracked_1(this, j_file) result(jresult)
    class(GitProcessHelper), target :: this
    class(AbFile), target, optional :: j_file
    logical :: jresult
    class(File), pointer :: j_nativeFile
    class(File), pointer :: j_parentFile
    class(Process), pointer :: j_process
    class(JObject), pointer :: jtemp9
    class(ProcessBuilder), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_nativeFile => AbFileNativeUtil_jm_get_1(j_file)
            j_parentFile => j_nativeFile%jm_getParentFile_0()
            jtemp10 => ProcessBuilder_jnew_7(this%f_trackedStrings%f_GIT_COMMAND, this%f_trackedStrings%f_CHANGE_DIRECTORY_OPTION, j_parentFile%jm_getPath_0(), this%f_trackedStrings%f_LIST_FILES_COMMAND, this%f_trackedStrings%f_ERROR_UNMATCH_OPTION, this%f_trackedStrings%f_PATHSPEC_SEPARATOR, j_nativeFile%jm_getName_0())
            jtemp9 => jtemp10%jm_redirectErrorStream_1(.true.)
            j_process => jtemp9%jm_start_0()
            jtemp11 => j_process%jm_getInputStream_0()
            call jtemp11%jm_readAllBytes_0()
            jresult = (j_process%jm_waitFor_0() == 0)
            return
  end function
end module GitProcessHelper_m

