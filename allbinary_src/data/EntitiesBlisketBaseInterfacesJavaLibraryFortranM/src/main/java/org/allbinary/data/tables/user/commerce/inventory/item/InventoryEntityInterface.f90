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
! package org.allbinary.data.tables.user.commerce.inventory.item
module InventoryEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use ItemInterface_m
  use MoneyException_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: InventoryEntityInterface
  contains
    procedure :: jm_getItem_1 => InventoryEntityInterface_jm_getItem_1
    procedure :: jm_getItems_1 => InventoryEntityInterface_jm_getItems_1
    procedure :: jm_getWeight_1 => InventoryEntityInterface_jm_getWeight_1
    procedure :: jm_deleteWhere_2 => InventoryEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => InventoryEntityInterface_jm_insert_1
    procedure :: jm_update_1 => InventoryEntityInterface_jm_update_1
  end type


contains

  function InventoryEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryEntityInterface)
      jresult => object
    end select
  end function

  function InventoryEntityInterface_jnew_0() result(this)
    class(InventoryEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'InventoryEntityInterface'
  end function

  recursive function InventoryEntityInterface_jm_getItem_1(this, j_id) result(jresult)
    class(InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    class(ItemInterface), pointer :: jresult
    error stop 'AbstractMethodError: InventoryEntityInterface.getItem'
  end function

  recursive function InventoryEntityInterface_jm_getItems_1(this, j_storeFrontInterface) result(jresult)
    class(InventoryEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: InventoryEntityInterface.getItems'
  end function

  recursive function InventoryEntityInterface_jm_getWeight_1(this, j_id) result(jresult)
    class(InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InventoryEntityInterface.getWeight'
  end function

  recursive subroutine InventoryEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: InventoryEntityInterface.deleteWhere'
  end subroutine

  recursive subroutine InventoryEntityInterface_jm_insert_1(this, j_values)
    class(InventoryEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: InventoryEntityInterface.insert'
  end subroutine

  recursive subroutine InventoryEntityInterface_jm_update_1(this, j_updatedValues)
    class(InventoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: InventoryEntityInterface.update'
  end subroutine
end module InventoryEntityInterface_m

