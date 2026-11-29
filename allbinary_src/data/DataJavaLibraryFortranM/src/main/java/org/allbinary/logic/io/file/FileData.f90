!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.logic.io.file
module FileData_m
  use JR_m
  implicit none

  type, extends(JObject) :: FileData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_ISFILE
    character(len=:), allocatable :: f_ISDIRECTORY
    character(len=:), allocatable :: f_ISHIDDEN
    character(len=:), allocatable :: f_ISABSOLUTE
    character(len=:), allocatable :: f_ROOT_NAME
    character(len=:), allocatable :: f_PATH
    character(len=:), allocatable :: f_ABSOLUTE_PATH
    character(len=:), allocatable :: f_CANONICAL_PATH
    character(len=:), allocatable :: f_PARENT
    integer(4) :: f_MINLEN = 0
    integer(4) :: f_MAXLEN = 0
    integer(4) :: f_MAXIMAGEFILESIZE = 0
    integer(4) :: f_MINIMAGEFILESIZE = 0
    integer(4) :: f_MAXDOWNLOADABLEFILESIZE = 0
    integer(4) :: f_MINDOWNLOADABLEFILESIZE = 0
  end type

  class(FileData), pointer, save :: FileData_jcell_instance => null()
  logical, save :: FileData_jset_instance = .false.

contains

  function FileData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileData)
      jresult => object
    end select
  end function

  function FileData_jstatic_instance() result(jresult)
    class(FileData), pointer :: jresult
    if (.not. FileData_jset_instance) then
      FileData_jset_instance = .true.
      FileData_jcell_instance => FileData_jnew_0()
    end if
    jresult => FileData_jcell_instance
  end function

  subroutine FileData_jsetstatic_instance(jvalue)
    class(FileData), target, optional :: jvalue
    FileData_jset_instance = .true.
    if (present(jvalue)) then
      FileData_jcell_instance => jvalue
    else
      FileData_jcell_instance => null()
    end if
  end subroutine

  recursive function FileData_jnew_0() result(this)
    class(FileData), pointer :: this
    allocate(this)
    this%jclass = 'FileData'
    this%f_NAME = ''
    this%f_ISFILE = ''
    this%f_ISDIRECTORY = ''
    this%f_ISHIDDEN = ''
    this%f_ISABSOLUTE = ''
    this%f_ROOT_NAME = ''
    this%f_PATH = ''
    this%f_ABSOLUTE_PATH = ''
    this%f_CANONICAL_PATH = ''
    this%f_PARENT = ''
    this%f_NAME = 'FILE_NAME'
    this%f_ISFILE = 'FILE_ISFILE'
    this%f_ISDIRECTORY = 'FILE_ISDIRECTORY'
    this%f_ISHIDDEN = 'FILE_ISHIDDEN'
    this%f_ISABSOLUTE = 'FILE_ISABSOLUTE'
    this%f_ROOT_NAME = 'FILE_ROOT_NAME'
    this%f_PATH = 'FILE_PATH'
    this%f_ABSOLUTE_PATH = 'FILE_ABSOLUTE_PATH'
    this%f_CANONICAL_PATH = 'FILE_CANONICAL_PATH'
    this%f_PARENT = 'FILE_PARENT'
    this%f_MINLEN = 1
    this%f_MAXLEN = 120
    this%f_MAXIMAGEFILESIZE = 1048576
    this%f_MINIMAGEFILESIZE = 32
    this%f_MAXDOWNLOADABLEFILESIZE = (1048576 * 20)
    this%f_MINDOWNLOADABLEFILESIZE = 1
        continue
  end function

  recursive function FileData_jm_getInstance_0() result(jresult)
    class(FileData), pointer :: jresult
        jresult => FileData_jstatic_instance()
        return
  end function
end module FileData_m

