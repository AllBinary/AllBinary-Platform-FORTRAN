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
! package org.allbinary.business.user.role
module BasicUserRoleData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicUserRoleData
  end type

  character(len=:), allocatable, save :: BasicUserRoleData_jcell_NAME
  logical, save :: BasicUserRoleData_jset_NAME = .false.

contains

  function BasicUserRoleData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicUserRoleData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicUserRoleData)
      jresult => object
    end select
  end function

  function BasicUserRoleData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicUserRoleData_jset_NAME) then
      BasicUserRoleData_jset_NAME = .true.
      BasicUserRoleData_jcell_NAME = 'BASIC_USER_ROLE_NAME'
    end if
    jresult = BasicUserRoleData_jcell_NAME
  end function

  subroutine BasicUserRoleData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicUserRoleData_jset_NAME = .true.
    BasicUserRoleData_jcell_NAME = jvalue
  end subroutine

  recursive function BasicUserRoleData_jnew_0() result(this)
    class(BasicUserRoleData), pointer :: this
    allocate(this)
    this%jclass = 'BasicUserRoleData'
        continue
  end function
end module BasicUserRoleData_m

