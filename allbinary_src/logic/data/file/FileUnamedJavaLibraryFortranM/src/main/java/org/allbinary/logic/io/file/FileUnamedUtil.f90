! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module FileUnamedUtil_m
  use JR_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: FileUnamedUtil
    class(CommonSeps), pointer :: f_commonSeps => null()
  contains
    procedure :: jm_process_1 => FileUnamedUtil_jm_process_1
  end type

  class(FileUnamedUtil), pointer, save :: FileUnamedUtil_jcell_instance => null()
  logical, save :: FileUnamedUtil_jset_instance = .false.

contains

  function FileUnamedUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileUnamedUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileUnamedUtil)
      jresult => object
    end select
  end function

  function FileUnamedUtil_jstatic_instance() result(jresult)
    class(FileUnamedUtil), pointer :: jresult
    if (.not. FileUnamedUtil_jset_instance) then
      FileUnamedUtil_jset_instance = .true.
      FileUnamedUtil_jcell_instance => FileUnamedUtil_jnew_0()
    end if
    jresult => FileUnamedUtil_jcell_instance
  end function

  subroutine FileUnamedUtil_jsetstatic_instance(jvalue)
    class(FileUnamedUtil), target, optional :: jvalue
    FileUnamedUtil_jset_instance = .true.
    if (present(jvalue)) then
      FileUnamedUtil_jcell_instance => jvalue
    else
      FileUnamedUtil_jcell_instance => null()
    end if
  end subroutine

  function FileUnamedUtil_jnew_0() result(this)
    class(FileUnamedUtil), pointer :: this
    allocate(this)
    this%jclass = 'FileUnamedUtil'
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
  end function

  recursive function FileUnamedUtil_jm_getInstance_0() result(jresult)
    class(FileUnamedUtil), pointer :: jresult
        jresult => FileUnamedUtil_jstatic_instance()
        return
  end function

  recursive function FileUnamedUtil_jm_process_1(this, j_string) result(jresult)
    class(FileUnamedUtil), target :: this
    character(len=*), intent(in) :: j_string
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_simplifiedString
        j_simplifiedString = JR_toLowerCase(j_string)
        j_simplifiedString = JR_replace(j_simplifiedString, this%f_commonSeps%f_SPACE, this%f_commonSeps%f_UNDERSCORE)
        j_simplifiedString = JR_replace(j_simplifiedString, this%f_commonSeps%f_DASH, this%f_commonSeps%f_UNDERSCORE)
        jresult = j_simplifiedString
        return
  end function
end module FileUnamedUtil_m

