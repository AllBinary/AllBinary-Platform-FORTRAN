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
module OrderItemInterface_m
  use JR_m
  use StreetAddress_m
  use ItemInterface_m
  implicit none

  type, extends(ItemInterface) :: OrderItemInterface
  contains
    procedure :: jm_setGroup_1 => OrderItemInterface_jm_setGroup_1
    procedure :: jm_setTax_1 => OrderItemInterface_jm_setTax_1
    procedure :: jm_setShippingType_1 => OrderItemInterface_jm_setShippingType_1
    procedure :: jm_setShippingCost_1 => OrderItemInterface_jm_setShippingCost_1
    procedure :: jm_setShippingAddress_1 => OrderItemInterface_jm_setShippingAddress_1
    procedure :: jm_setSpecial_1 => OrderItemInterface_jm_setSpecial_1
    procedure :: jm_getGroup_0 => OrderItemInterface_jm_getGroup_0
    procedure :: jm_getTax_0 => OrderItemInterface_jm_getTax_0
    procedure :: jm_getShippingType_0 => OrderItemInterface_jm_getShippingType_0
    procedure :: jm_getShippingCost_0 => OrderItemInterface_jm_getShippingCost_0
    procedure :: jm_getShippingAddress_0 => OrderItemInterface_jm_getShippingAddress_0
    procedure :: jm_getSpecial_0 => OrderItemInterface_jm_getSpecial_0
  end type


contains

  function OrderItemInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemInterface)
      jresult => object
    end select
  end function

  function OrderItemInterface_jnew_0() result(this)
    class(OrderItemInterface), pointer :: this
    allocate(this)
    this%jclass = 'OrderItemInterface'
  end function

  recursive subroutine OrderItemInterface_jm_setGroup_1(this, j_value)
    class(OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setGroup'
  end subroutine

  recursive subroutine OrderItemInterface_jm_setTax_1(this, j_value)
    class(OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setTax'
  end subroutine

  recursive subroutine OrderItemInterface_jm_setShippingType_1(this, j_value)
    class(OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setShippingType'
  end subroutine

  recursive subroutine OrderItemInterface_jm_setShippingCost_1(this, j_value)
    class(OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setShippingCost'
  end subroutine

  recursive subroutine OrderItemInterface_jm_setShippingAddress_1(this, j_value)
    class(OrderItemInterface), target :: this
    class(StreetAddress), target, optional :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setShippingAddress'
  end subroutine

  recursive subroutine OrderItemInterface_jm_setSpecial_1(this, j_value)
    class(OrderItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderItemInterface.setSpecial'
  end subroutine

  recursive function OrderItemInterface_jm_getGroup_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getGroup'
  end function

  recursive function OrderItemInterface_jm_getTax_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getTax'
  end function

  recursive function OrderItemInterface_jm_getShippingType_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getShippingType'
  end function

  recursive function OrderItemInterface_jm_getShippingCost_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getShippingCost'
  end function

  recursive function OrderItemInterface_jm_getShippingAddress_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    class(StreetAddress), pointer :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getShippingAddress'
  end function

  recursive function OrderItemInterface_jm_getSpecial_0(this) result(jresult)
    class(OrderItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderItemInterface.getSpecial'
  end function
end module OrderItemInterface_m

