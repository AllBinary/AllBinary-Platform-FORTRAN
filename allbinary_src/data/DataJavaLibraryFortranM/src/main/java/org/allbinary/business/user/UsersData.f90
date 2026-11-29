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
! package org.allbinary.business.user
module UsersData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UsersData
  end type

  character(len=:), allocatable, save :: UsersData_jcell_NAME
  logical, save :: UsersData_jset_NAME = .false.

contains

  function UsersData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UsersData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UsersData)
      jresult => object
    end select
  end function

  function UsersData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UsersData_jset_NAME) then
      UsersData_jset_NAME = .true.
      UsersData_jcell_NAME = 'USERS_NAME'
    end if
    jresult = UsersData_jcell_NAME
  end function

  subroutine UsersData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UsersData_jset_NAME = .true.
    UsersData_jcell_NAME = jvalue
  end subroutine

  recursive function UsersData_jnew_0() result(this)
    class(UsersData), pointer :: this
    allocate(this)
    this%jclass = 'UsersData'
        continue
  end function
end module UsersData_m

