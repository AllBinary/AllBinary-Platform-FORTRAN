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
! package org.allbinary.logic.io.file.directory
module TrackedStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: TrackedStrings
    character(len=:), allocatable :: f_TARGET_PATH_WINDOWS
    character(len=:), allocatable :: f_TARGET_PATH_UNIX
    character(len=:), allocatable :: f_HTML_TEMP
    character(len=:), allocatable :: f_APPLICATION
    character(len=:), allocatable :: f_APP
    character(len=:), allocatable :: f_GIT_COMMAND
    character(len=:), allocatable :: f_CHANGE_DIRECTORY_OPTION
    character(len=:), allocatable :: f_LIST_FILES_COMMAND
    character(len=:), allocatable :: f_ERROR_UNMATCH_OPTION
    character(len=:), allocatable :: f_PATHSPEC_SEPARATOR
    character(len=:), allocatable :: f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE
  end type

  class(TrackedStrings), pointer, save :: TrackedStrings_jcell_instance => null()
  logical, save :: TrackedStrings_jset_instance = .false.

contains

  function TrackedStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TrackedStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TrackedStrings)
      jresult => object
    end select
  end function

  function TrackedStrings_jstatic_instance() result(jresult)
    class(TrackedStrings), pointer :: jresult
    if (.not. TrackedStrings_jset_instance) then
      TrackedStrings_jset_instance = .true.
      TrackedStrings_jcell_instance => TrackedStrings_jnew_0()
    end if
    jresult => TrackedStrings_jcell_instance
  end function

  subroutine TrackedStrings_jsetstatic_instance(jvalue)
    class(TrackedStrings), target, optional :: jvalue
    TrackedStrings_jset_instance = .true.
    if (present(jvalue)) then
      TrackedStrings_jcell_instance => jvalue
    else
      TrackedStrings_jcell_instance => null()
    end if
  end subroutine

  function TrackedStrings_jnew_0() result(this)
    class(TrackedStrings), pointer :: this
    allocate(this)
    this%jclass = 'TrackedStrings'
    this%f_TARGET_PATH_WINDOWS = ''
    this%f_TARGET_PATH_UNIX = ''
    this%f_HTML_TEMP = ''
    this%f_APPLICATION = ''
    this%f_APP = ''
    this%f_GIT_COMMAND = ''
    this%f_CHANGE_DIRECTORY_OPTION = ''
    this%f_LIST_FILES_COMMAND = ''
    this%f_ERROR_UNMATCH_OPTION = ''
    this%f_PATHSPEC_SEPARATOR = ''
    this%f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = ''
    this%f_TARGET_PATH_WINDOWS = JR_unescape('\\target\\')
    this%f_TARGET_PATH_UNIX = '/target/'
    this%f_HTML_TEMP = 'HTMLTemp'
    this%f_APPLICATION = 'Application'
    this%f_APP = JR_unescape('\\app')
    this%f_GIT_COMMAND = 'git'
    this%f_CHANGE_DIRECTORY_OPTION = '-C'
    this%f_LIST_FILES_COMMAND = 'ls-files'
    this%f_ERROR_UNMATCH_OPTION = '--error-unmatch'
    this%f_PATHSPEC_SEPARATOR = '--'
    this%f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = '-z'
  end function

  recursive function TrackedStrings_jm_getInstance_0() result(jresult)
    class(TrackedStrings), pointer :: jresult
        jresult => TrackedStrings_jstatic_instance()
        return
  end function
end module TrackedStrings_m

