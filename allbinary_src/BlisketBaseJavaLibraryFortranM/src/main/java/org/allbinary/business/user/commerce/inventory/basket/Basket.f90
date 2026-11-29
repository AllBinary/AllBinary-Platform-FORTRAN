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
! package org.allbinary.business.user.commerce.inventory.basket
module Basket_m
  use JR_m
  use Serializable_m
  use HashMap_m
  use Set_m
  use ItemInterface_m
  use Money_m
  use MoneyException_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use StdUtil_m
  use Integer_m
  use Float_m
  use BasketInterface_m
  use Integer_m
  implicit none

  type, extends(BasketInterface) :: Basket
    class(HashMap), pointer :: f_items => null()
  contains
    procedure :: jm_addItem_2 => Basket_jm_addItem_2
    procedure :: jm_removeItem_1 => Basket_jm_removeItem_1
    procedure :: jm_adjustItem_2 => Basket_jm_adjustItem_2
    procedure :: jm_getTotalWeight_0 => Basket_jm_getTotalWeight_0
    procedure :: jm_getNumberOfItems_0 => Basket_jm_getNumberOfItems_0
    procedure :: jm_getIds_0 => Basket_jm_getIds_0
    procedure :: jm_getItems_0 => Basket_jm_getItems_0
    procedure :: jm_getNumberOf_1 => Basket_jm_getNumberOf_1
    procedure :: jm_getSubTotal_0 => Basket_jm_getSubTotal_0
  end type


contains

  function Basket_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Basket), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Basket)
      jresult => object
    end select
  end function

  recursive function Basket_jnew_0() result(this)
    class(Basket), pointer :: this
    class(StdUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'Basket'
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_items => jtemp1%jm_createHashMap_0()
        continue
  end function

  recursive subroutine Basket_jm_addItem_2(this, j_id, j_num)
    class(Basket), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_num
    character(len=:), allocatable :: j_oldNumStr
    integer(4) :: j_oldNumInt
    integer(4) :: j_numInt
    integer(4) :: j_newNumInt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_items%jm_containsKey_1(j_id)) then
            j_oldNumStr = JR_toString(this%f_items%jm_get_1(j_id))
            j_oldNumInt = Integer_jm_parseInt_1(j_oldNumStr)
            j_numInt = Integer_jm_parseInt_1(j_num)
            j_newNumInt = (int(j_oldNumInt, 4) + int(j_numInt, 4))
            jdiscardRef => this%f_items%jm_put_2(j_id, JR_toString(j_newNumInt))
        else
            jdiscardRef => this%f_items%jm_put_2(j_id, j_num)
        end if
  end subroutine

  recursive subroutine Basket_jm_removeItem_1(this, j_id)
    class(Basket), target :: this
    character(len=*), intent(in) :: j_id
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_items%jm_remove_1(j_id)
  end subroutine

  recursive subroutine Basket_jm_adjustItem_2(this, j_id, j_num)
    class(Basket), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_num
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 = Integer_jm_parseInt_1(j_num)
        if ((int(jtemp2, 4) > 0)) then
            jdiscardRef => this%f_items%jm_put_2(j_id, j_num)
        else
            jdiscardRef => this%f_items%jm_remove_1(j_id)
        end if
  end subroutine

  recursive function Basket_jm_getTotalWeight_0(this) result(jresult)
    class(Basket), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: j_itemsAndNumberInBasket
    class(Money), pointer :: j_totalWeight
    class(JObject), pointer :: j_items
    character(len=:), allocatable :: j_product
    real(4) :: j_weightFloat
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(InventoryEntity), pointer :: jtemp3
    integer(4) :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_itemsAndNumberInBasket => this%jm_getItems_0()
        j_totalWeight => Money_jnew_0()
        if ((j_itemsAndNumberInBasket%jm_size_0() > 0)) then
            j_items => j_itemsAndNumberInBasket%jm_keySet_0()
            continue
            continue
            j_itemArray = j_items%jm_toArray_0()
            j_size = size(j_itemArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_product = JR_toString(j_itemArray((j_index) + 1)%v)
                jtemp3 => InventoryEntity_jnew_0()
                j_weightFloat = jtemp3%jm_getWeight_1(j_product)
                jtemp4 = this%jm_getNumberOf_1(j_product)
                j_weightFloat = (real(jtemp4, 4) * real(j_weightFloat, 4))
                call j_totalWeight%jm_add_1(JR_toString(j_weightFloat))
                j_index = j_index + 1
            end do
        end if
        jresult = j_totalWeight%jm_toString_0()
        return
  end function

  recursive function Basket_jm_getNumberOfItems_0(this) result(jresult)
    class(Basket), target :: this
    integer(4) :: jresult
        jresult = this%f_items%jm_size_0()
        return
  end function

  recursive function Basket_jm_getIds_0(this) result(jresult)
    class(Basket), target :: this
    class(JObject), pointer :: jresult
    class(JObject), pointer :: j_set
        j_set => this%f_items%jm_keySet_0()
        jresult => j_set
        return
  end function

  recursive function Basket_jm_getItems_0(this) result(jresult)
    class(Basket), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_items
        return
  end function

  recursive function Basket_jm_getNumberOf_1(this, j_product) result(jresult)
    class(Basket), target :: this
    character(len=*), intent(in) :: j_product
    integer(4) :: jresult
    character(len=:), allocatable :: j_numStr
        j_numStr = JR_toString(this%f_items%jm_get_1(j_product))
        jresult = Integer_jm_parseInt_1(j_numStr)
        return
  end function

  recursive function Basket_jm_getSubTotal_0(this) result(jresult)
    class(Basket), target :: this
    class(Money), pointer :: jresult
    class(HashMap), pointer :: j_itemsAndNumberInBasket
    class(Money), pointer :: j_subTotal
    class(JObject), pointer :: j_items
    class(InventoryEntityFactory), pointer :: j_inventoryEntityFactory
    class(InventoryEntity), pointer :: j_inventoryEntity
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_product
    class(ItemInterface), pointer :: j_itemInterface
    class(Money), pointer :: j_productTotal
    integer(4) :: j_index
    integer(4) :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_itemsAndNumberInBasket => this%jm_getItems_0()
        j_subTotal => Money_jnew_0()
        if ((j_itemsAndNumberInBasket%jm_size_0() > 0)) then
            j_items => j_itemsAndNumberInBasket%jm_keySet_0()
            j_inventoryEntityFactory => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntity => InventoryEntity_jcast(j_inventoryEntityFactory%jm_getInventoryEntityInstance_0())
            j_itemArray = j_items%jm_toArray_0()
            j_size = size(j_itemArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_product = JR_toString(j_itemArray((j_index) + 1)%v)
                j_itemInterface => j_inventoryEntity%jm_getItem_1(j_product)
                j_productTotal => j_itemInterface%jm_getPrice_0()
                jtemp5 = this%jm_getNumberOf_1(j_product)
                call j_productTotal%jm_multiply_1(int(jtemp5, 4))
                call j_subTotal%jm_add_1(j_productTotal%jm_toString_0())
                j_index = j_index + 1
            end do
        end if
        jresult => j_subTotal
        return
  end function
end module Basket_m

