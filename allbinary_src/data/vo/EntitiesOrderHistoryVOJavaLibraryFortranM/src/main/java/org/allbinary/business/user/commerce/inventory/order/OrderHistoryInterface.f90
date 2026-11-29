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
! package org.allbinary.business.user.commerce.inventory.order
module OrderHistoryInterface_m
  use JR_m
  use StreetAddress_m
  use Money_m
  use Payment_m
  implicit none

  type, extends(JObject) :: OrderHistoryInterface
  contains
    procedure :: jm_setUserName_1 => OrderHistoryInterface_jm_setUserName_1
    procedure :: jm_setDefaultShippingAddress_1 => OrderHistoryInterface_jm_setDefaultShippingAddress_1
    procedure :: jm_setBillingAddress_1 => OrderHistoryInterface_jm_setBillingAddress_1
    procedure :: jm_setPaymentInfo_1 => OrderHistoryInterface_jm_setPaymentInfo_1
    procedure :: jm_setShipDate_1 => OrderHistoryInterface_jm_setShipDate_1
    procedure :: jm_setOrderDate_1 => OrderHistoryInterface_jm_setOrderDate_1
    procedure :: jm_setTransDate_1 => OrderHistoryInterface_jm_setTransDate_1
    procedure :: jm_setCancelDate_1 => OrderHistoryInterface_jm_setCancelDate_1
    procedure :: jm_setStatus_1 => OrderHistoryInterface_jm_setStatus_1
    procedure :: jm_setSubTotal_1 => OrderHistoryInterface_jm_setSubTotal_1
    procedure :: jm_setShippingCost_1 => OrderHistoryInterface_jm_setShippingCost_1
    procedure :: jm_setTaxes_1 => OrderHistoryInterface_jm_setTaxes_1
    procedure :: jm_setTotal_1 => OrderHistoryInterface_jm_setTotal_1
    procedure :: jm_getUserName_0 => OrderHistoryInterface_jm_getUserName_0
    procedure :: jm_getShippingAddress_0 => OrderHistoryInterface_jm_getShippingAddress_0
    procedure :: jm_getBillingAddress_0 => OrderHistoryInterface_jm_getBillingAddress_0
    procedure :: jm_getPaymentInfo_0 => OrderHistoryInterface_jm_getPaymentInfo_0
    procedure :: jm_getShipDate_0 => OrderHistoryInterface_jm_getShipDate_0
    procedure :: jm_getOrderDate_0 => OrderHistoryInterface_jm_getOrderDate_0
    procedure :: jm_getTransDate_0 => OrderHistoryInterface_jm_getTransDate_0
    procedure :: jm_getCancelDate_0 => OrderHistoryInterface_jm_getCancelDate_0
    procedure :: jm_getStatus_0 => OrderHistoryInterface_jm_getStatus_0
    procedure :: jm_getSubTotal_0 => OrderHistoryInterface_jm_getSubTotal_0
    procedure :: jm_getShippingCost_0 => OrderHistoryInterface_jm_getShippingCost_0
    procedure :: jm_getTaxes_0 => OrderHistoryInterface_jm_getTaxes_0
    procedure :: jm_getTotal_0 => OrderHistoryInterface_jm_getTotal_0
    procedure :: jm_getPaymentMethod_0 => OrderHistoryInterface_jm_getPaymentMethod_0
  end type


contains

  function OrderHistoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryInterface)
      jresult => object
    end select
  end function

  function OrderHistoryInterface_jnew_0() result(this)
    class(OrderHistoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryInterface'
  end function

  recursive subroutine OrderHistoryInterface_jm_setUserName_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setUserName'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setDefaultShippingAddress_1(this, j_shippingAddress)
    class(OrderHistoryInterface), target :: this
    class(StreetAddress), target, optional :: j_shippingAddress
    error stop 'AbstractMethodError: OrderHistoryInterface.setDefaultShippingAddress'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setBillingAddress_1(this, j_billingAddress)
    class(OrderHistoryInterface), target :: this
    class(StreetAddress), target, optional :: j_billingAddress
    error stop 'AbstractMethodError: OrderHistoryInterface.setBillingAddress'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setPaymentInfo_1(this, j_payment)
    class(OrderHistoryInterface), target :: this
    class(Payment), target, optional :: j_payment
    error stop 'AbstractMethodError: OrderHistoryInterface.setPaymentInfo'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setShipDate_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setShipDate'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setOrderDate_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setOrderDate'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setTransDate_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setTransDate'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setCancelDate_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setCancelDate'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setStatus_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setStatus'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setSubTotal_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setSubTotal'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setShippingCost_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setShippingCost'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setTaxes_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setTaxes'
  end subroutine

  recursive subroutine OrderHistoryInterface_jm_setTotal_1(this, j_value)
    class(OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    error stop 'AbstractMethodError: OrderHistoryInterface.setTotal'
  end subroutine

  recursive function OrderHistoryInterface_jm_getUserName_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getUserName'
  end function

  recursive function OrderHistoryInterface_jm_getShippingAddress_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(StreetAddress), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getShippingAddress'
  end function

  recursive function OrderHistoryInterface_jm_getBillingAddress_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(StreetAddress), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getBillingAddress'
  end function

  recursive function OrderHistoryInterface_jm_getPaymentInfo_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(Payment), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getPaymentInfo'
  end function

  recursive function OrderHistoryInterface_jm_getShipDate_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getShipDate'
  end function

  recursive function OrderHistoryInterface_jm_getOrderDate_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getOrderDate'
  end function

  recursive function OrderHistoryInterface_jm_getTransDate_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getTransDate'
  end function

  recursive function OrderHistoryInterface_jm_getCancelDate_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getCancelDate'
  end function

  recursive function OrderHistoryInterface_jm_getStatus_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getStatus'
  end function

  recursive function OrderHistoryInterface_jm_getSubTotal_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getSubTotal'
  end function

  recursive function OrderHistoryInterface_jm_getShippingCost_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getShippingCost'
  end function

  recursive function OrderHistoryInterface_jm_getTaxes_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getTaxes'
  end function

  recursive function OrderHistoryInterface_jm_getTotal_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getTotal'
  end function

  recursive function OrderHistoryInterface_jm_getPaymentMethod_0(this) result(jresult)
    class(OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderHistoryInterface.getPaymentMethod'
  end function
end module OrderHistoryInterface_m

