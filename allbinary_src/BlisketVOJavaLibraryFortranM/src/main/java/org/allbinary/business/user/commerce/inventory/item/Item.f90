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
! package org.allbinary.business.user.commerce.inventory.item
module Item_m
  use JR_m
  use HashMap_m
  use EntryData_m
  use ShippingAddressData_m
  use StreetAddress_m
  use StreetAddressData_m
  use OrderHistoryData_m
  use MoneyException_m
  use ShippingMethodData_m
  use StringUtil_m
  use BasicItem_m
  use OrderItemInterface_m
  implicit none

  type, extends(BasicItem) :: Item
    character(len=:), allocatable :: f_group
    character(len=:), allocatable :: f_tax
    character(len=:), allocatable :: f_shippingType
    character(len=:), allocatable :: f_shippingCost
    character(len=:), allocatable :: f_shippedDate
    class(StreetAddress), pointer :: f_shippingAddress => null()
    character(len=:), allocatable :: f_special
  contains
    procedure :: jm_setData_1 => Item_jm_setData_1
    procedure :: jm_setGroup_1 => Item_jm_setGroup_1
    procedure :: jm_setTax_1 => Item_jm_setTax_1
    procedure :: jm_setShippingType_1 => Item_jm_setShippingType_1
    procedure :: jm_setShippingCost_1 => Item_jm_setShippingCost_1
    procedure :: jm_setShippingAddress_1 => Item_jm_setShippingAddress_1
    procedure :: jm_setSpecial_1 => Item_jm_setSpecial_1
    procedure :: jm_getGroup_0 => Item_jm_getGroup_0
    procedure :: jm_getTax_0 => Item_jm_getTax_0
    procedure :: jm_getShippingType_0 => Item_jm_getShippingType_0
    procedure :: jm_getShippingCost_0 => Item_jm_getShippingCost_0
    procedure :: jm_getShippingAddress_0 => Item_jm_getShippingAddress_0
    procedure :: jm_getSpecial_0 => Item_jm_getSpecial_0
    procedure :: jm_toHashMap_0 => Item_jm_toHashMap_0
  end type

  ! Item used as a OrderItemInterface
  type, extends(OrderItemInterface) :: Item_jas_OrderItemInterface
    class(Item), pointer :: jtarget => null()
  contains
    procedure :: jm_setGroup_1 => Item_jas_OrderItemInterface_jm_setGroup_1
    procedure :: jm_setTax_1 => Item_jas_OrderItemInterface_jm_setTax_1
    procedure :: jm_setShippingType_1 => Item_jas_OrderItemInterface_jm_setShippingType_1
    procedure :: jm_setShippingCost_1 => Item_jas_OrderItemInterface_jm_setShippingCost_1
    procedure :: jm_setShippingAddress_1 => Item_jas_OrderItemInterface_jm_setShippingAddress_1
    procedure :: jm_setSpecial_1 => Item_jas_OrderItemInterface_jm_setSpecial_1
    procedure :: jm_getGroup_0 => Item_jas_OrderItemInterface_jm_getGroup_0
    procedure :: jm_getTax_0 => Item_jas_OrderItemInterface_jm_getTax_0
    procedure :: jm_getShippingType_0 => Item_jas_OrderItemInterface_jm_getShippingType_0
    procedure :: jm_getShippingCost_0 => Item_jas_OrderItemInterface_jm_getShippingCost_0
    procedure :: jm_getShippingAddress_0 => Item_jas_OrderItemInterface_jm_getShippingAddress_0
    procedure :: jm_getSpecial_0 => Item_jas_OrderItemInterface_jm_getSpecial_0
  end type


contains

  function Item_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Item), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Item)
      jresult => object
    class is (Item_jas_OrderItemInterface)
      jresult => object%jtarget
    end select
  end function

  function Item_jas_OrderItemInterface_jnew(object) result(jresult)
    class(Item), target :: object
    class(Item_jas_OrderItemInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Item'
    jresult%jtarget => object
  end function

  recursive subroutine Item_jas_OrderItemInterface_jm_setGroup_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setGroup_1(j_value)
  end subroutine

  recursive subroutine Item_jas_OrderItemInterface_jm_setTax_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setTax_1(j_value)
  end subroutine

  recursive subroutine Item_jas_OrderItemInterface_jm_setShippingType_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setShippingType_1(j_value)
  end subroutine

  recursive subroutine Item_jas_OrderItemInterface_jm_setShippingCost_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setShippingCost_1(j_value)
  end subroutine

  recursive subroutine Item_jas_OrderItemInterface_jm_setShippingAddress_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    class(StreetAddress), target, optional :: j_value
    call this%jtarget%jm_setShippingAddress_1(j_value)
  end subroutine

  recursive subroutine Item_jas_OrderItemInterface_jm_setSpecial_1(this, j_value)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setSpecial_1(j_value)
  end subroutine

  recursive function Item_jas_OrderItemInterface_jm_getGroup_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getGroup_0()
  end function

  recursive function Item_jas_OrderItemInterface_jm_getTax_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getTax_0()
  end function

  recursive function Item_jas_OrderItemInterface_jm_getShippingType_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getShippingType_0()
  end function

  recursive function Item_jas_OrderItemInterface_jm_getShippingCost_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getShippingCost_0()
  end function

  recursive function Item_jas_OrderItemInterface_jm_getShippingAddress_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    class(StreetAddress), pointer :: jresult
    jresult => this%jtarget%jm_getShippingAddress_0()
  end function

  recursive function Item_jas_OrderItemInterface_jm_getSpecial_0(this) result(jresult)
    class(Item_jas_OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getSpecial_0()
  end function

  recursive function Item_jnew_1(j_itemHashMap) result(this)
    class(HashMap), target, optional :: j_itemHashMap
    class(Item), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Item'
    this%f_group = ''
    this%f_tax = ''
    this%f_shippingType = ''
    this%f_shippingCost = ''
    this%f_shippedDate = ''
    this%f_special = ''
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_setData_1(j_itemHashMap)
  end function

  recursive function Item_jnew_0() result(this)
    class(Item), pointer :: this
    character(len=:), allocatable :: j_EMPTY
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'Item'
    this%f_group = ''
    this%f_tax = ''
    this%f_shippingType = ''
    this%f_shippingCost = ''
    this%f_shippedDate = ''
    this%f_special = ''
    
    
    
    
    
    
    
        jtemp1 => StringUtil_jm_getInstance_0()
        j_EMPTY = jtemp1%f_EMPTY_STRING
        this%f_group = j_EMPTY
        this%f_tax = j_EMPTY
        this%f_shippingType = j_EMPTY
        this%f_shippingCost = j_EMPTY
        this%f_shippingAddress => StreetAddress_jnew_0()
  end function

  recursive subroutine Item_jm_setData_1(this, j_itemHashMap)
    class(Item), target :: this
    class(HashMap), target, optional :: j_itemHashMap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_group = JR_toString(j_itemHashMap%jm_get_1(ShippingMethodData_jstatic_GROUP()))
        this%f_tax = JR_toString(j_itemHashMap%jm_get_1(OrderHistoryData_jstatic_TAX()))
        this%f_shippingType = JR_toString(j_itemHashMap%jm_get_1(ShippingMethodData_jstatic_NAME()))
        this%f_shippingCost = JR_toString(j_itemHashMap%jm_get_1(ShippingMethodData_jstatic_COST()))
        this%f_shippedDate = JR_toString(j_itemHashMap%jm_get_1(OrderHistoryData_jstatic_SHIPPEDDATE()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_NAME(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_NAME()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_STREET(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_STREET()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_CITY(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_CITY()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_STATE(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_STATE()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_CODE(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_CODE()))
        jdiscardRef => j_itemHashMap%jm_put_2(StreetAddressData_jstatic_COUNTRY(), j_itemHashMap%jm_get_1(ShippingAddressData_jstatic_COUNTRY()))
        this%f_shippingAddress => StreetAddress_jnew_1(j_itemHashMap)
  end subroutine

  recursive subroutine Item_jm_setGroup_1(this, j_value)
    class(Item), target :: this
    character(len=*), intent(in) :: j_value
        this%f_group = j_value
  end subroutine

  recursive subroutine Item_jm_setTax_1(this, j_value)
    class(Item), target :: this
    character(len=*), intent(in) :: j_value
        this%f_tax = j_value
  end subroutine

  recursive subroutine Item_jm_setShippingType_1(this, j_value)
    class(Item), target :: this
    character(len=*), intent(in) :: j_value
        this%f_shippingType = j_value
  end subroutine

  recursive subroutine Item_jm_setShippingCost_1(this, j_value)
    class(Item), target :: this
    character(len=*), intent(in) :: j_value
        this%f_shippingCost = j_value
  end subroutine

  recursive subroutine Item_jm_setShippingAddress_1(this, j_value)
    class(Item), target :: this
    class(StreetAddress), target, optional :: j_value
        this%f_shippingAddress => j_value
  end subroutine

  recursive subroutine Item_jm_setSpecial_1(this, j_value)
    class(Item), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special = j_value
  end subroutine

  recursive function Item_jm_getGroup_0(this) result(jresult)
    class(Item), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_group
        return
  end function

  recursive function Item_jm_getTax_0(this) result(jresult)
    class(Item), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_tax
        return
  end function

  recursive function Item_jm_getShippingType_0(this) result(jresult)
    class(Item), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_shippingType
        return
  end function

  recursive function Item_jm_getShippingCost_0(this) result(jresult)
    class(Item), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_shippingCost
        return
  end function

  recursive function Item_jm_getShippingAddress_0(this) result(jresult)
    class(Item), target :: this
    class(StreetAddress), pointer :: jresult
        jresult => this%f_shippingAddress
        return
  end function

  recursive function Item_jm_getSpecial_0(this) result(jresult)
    class(Item), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special
        return
  end function

  recursive function Item_jm_toHashMap_0(this) result(jresult)
    class(Item), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(EntryData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%BasicItem%jm_toHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(ShippingMethodData_jstatic_GROUP(), this%f_group)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_TAX(), this%f_tax)
        jdiscardRef => j_hashMap%jm_put_2(ShippingMethodData_jstatic_NAME(), this%f_shippingType)
        jdiscardRef => j_hashMap%jm_put_2(ShippingMethodData_jstatic_COST(), this%f_shippingCost)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPEDDATE(), this%f_shippedDate)
        jtemp2 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp2%f_SPECIAL, this%f_special)
        jresult => j_hashMap
        return
  end function
end module Item_m

function Item_jnew_0_jext() result(this)
  use Item_m, only: JObject, Item_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => Item_jnew_0()
end function

