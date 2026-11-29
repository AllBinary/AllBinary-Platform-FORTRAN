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
! package org.allbinary.business.user.group
module GroupData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GroupData
  end type

  character(len=:), allocatable, save :: GroupData_jcell_NAME
  logical, save :: GroupData_jset_NAME = .false.

contains

  function GroupData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GroupData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GroupData)
      jresult => object
    end select
  end function

  function GroupData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GroupData_jset_NAME) then
      GroupData_jset_NAME = .true.
      GroupData_jcell_NAME = 'GROUP_NAME'
    end if
    jresult = GroupData_jcell_NAME
  end function

  subroutine GroupData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GroupData_jset_NAME = .true.
    GroupData_jcell_NAME = jvalue
  end subroutine

  recursive function GroupData_jnew_0() result(this)
    class(GroupData), pointer :: this
    allocate(this)
    this%jclass = 'GroupData'
        continue
  end function
end module GroupData_m

