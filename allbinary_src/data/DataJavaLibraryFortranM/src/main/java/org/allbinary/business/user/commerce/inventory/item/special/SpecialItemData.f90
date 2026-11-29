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
! package org.allbinary.business.user.commerce.inventory.item.special
module SpecialItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: SpecialItemData
  end type

  character(len=:), allocatable, save :: SpecialItemData_jcell_START_TIME
  logical, save :: SpecialItemData_jset_START_TIME = .false.
  character(len=:), allocatable, save :: SpecialItemData_jcell_END_TIME
  logical, save :: SpecialItemData_jset_END_TIME = .false.

contains

  function SpecialItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemData)
      jresult => object
    end select
  end function

  function SpecialItemData_jstatic_START_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemData_jset_START_TIME) then
      SpecialItemData_jset_START_TIME = .true.
      SpecialItemData_jcell_START_TIME = 'SPECIALITEM_START_TIME'
    end if
    jresult = SpecialItemData_jcell_START_TIME
  end function

  subroutine SpecialItemData_jsetstatic_START_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemData_jset_START_TIME = .true.
    SpecialItemData_jcell_START_TIME = jvalue
  end subroutine

  function SpecialItemData_jstatic_END_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemData_jset_END_TIME) then
      SpecialItemData_jset_END_TIME = .true.
      SpecialItemData_jcell_END_TIME = 'SPECIALITEM_END_TIME'
    end if
    jresult = SpecialItemData_jcell_END_TIME
  end function

  subroutine SpecialItemData_jsetstatic_END_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemData_jset_END_TIME = .true.
    SpecialItemData_jcell_END_TIME = jvalue
  end subroutine

  function SpecialItemData_jnew_0() result(this)
    class(SpecialItemData), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemData'
  end function
end module SpecialItemData_m

