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
module UserRoleData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserRoleData
  end type

  character(len=:), allocatable, save :: UserRoleData_jcell_NAME
  logical, save :: UserRoleData_jset_NAME = .false.

contains

  function UserRoleData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserRoleData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserRoleData)
      jresult => object
    end select
  end function

  function UserRoleData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserRoleData_jset_NAME) then
      UserRoleData_jset_NAME = .true.
      UserRoleData_jcell_NAME = 'ROLE'
    end if
    jresult = UserRoleData_jcell_NAME
  end function

  subroutine UserRoleData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserRoleData_jset_NAME = .true.
    UserRoleData_jcell_NAME = jvalue
  end subroutine

  recursive function UserRoleData_jnew_0() result(this)
    class(UserRoleData), pointer :: this
    allocate(this)
    this%jclass = 'UserRoleData'
        continue
  end function
end module UserRoleData_m

