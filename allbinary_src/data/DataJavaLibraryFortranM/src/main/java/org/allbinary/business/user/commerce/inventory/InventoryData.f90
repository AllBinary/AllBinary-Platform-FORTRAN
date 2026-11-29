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
! package org.allbinary.business.user.commerce.inventory
module InventoryData_m
  use JR_m
  implicit none

  type, extends(JObject) :: InventoryData
  end type

  character(len=:), allocatable, save :: InventoryData_jcell_INVENTORY
  logical, save :: InventoryData_jset_INVENTORY = .false.

contains

  function InventoryData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryData)
      jresult => object
    end select
  end function

  function InventoryData_jstatic_INVENTORY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryData_jset_INVENTORY) then
      InventoryData_jset_INVENTORY = .true.
      InventoryData_jcell_INVENTORY = 'INVENTORY'
    end if
    jresult = InventoryData_jcell_INVENTORY
  end function

  subroutine InventoryData_jsetstatic_INVENTORY(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryData_jset_INVENTORY = .true.
    InventoryData_jcell_INVENTORY = jvalue
  end subroutine

  function InventoryData_jnew_0() result(this)
    class(InventoryData), pointer :: this
    allocate(this)
    this%jclass = 'InventoryData'
  end function
end module InventoryData_m

