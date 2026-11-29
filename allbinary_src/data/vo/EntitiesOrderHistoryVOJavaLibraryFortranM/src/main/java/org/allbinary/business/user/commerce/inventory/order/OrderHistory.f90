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
module OrderHistory_m
  use JR_m
  use Date_m
  use HashMap_m
  use Set_m
  use StoreFrontData_m
  use EntryData_m
  use UserData_m
  use BillingAddressData_m
  use ShippingAddressData_m
  use StreetAddress_m
  use BasketInterface_m
  use Money_m
  use MoneyException_m
  use Payment_m
  use PaymentData_m
  use ShippingMethodData_m
  use ModDomHelper_m
  use StdUtil_m
  use StringUtil_m
  use Document_m
  use Node_m
  use Long_m
  use Order_m
  use OrderHistoryInterface_m
  use OrderData_m
  use OrderHistoryData_m
  use Long_m
  implicit none

  type, extends(Order) :: OrderHistory
    character(len=:), allocatable :: f_userName
    class(StreetAddress), pointer :: f_shippingAddress => null()
    class(StreetAddress), pointer :: f_billingAddress => null()
    class(Payment), pointer :: f_payment => null()
    character(len=:), allocatable :: f_shipDate
    character(len=:), allocatable :: f_orderDate
    character(len=:), allocatable :: f_transDate
    character(len=:), allocatable :: f_cancelDate
    character(len=:), allocatable :: f_status
    class(Money), pointer :: f_subTotal => null()
    class(Money), pointer :: f_shippingCost => null()
    class(Money), pointer :: f_taxes => null()
    class(Money), pointer :: f_total => null()
  contains
    procedure :: jm_setUserName_1 => OrderHistory_jm_setUserName_1
    procedure :: jm_setDefaultShippingAddress_1 => OrderHistory_jm_setDefaultShippingAddress_1
    procedure :: jm_setBillingAddress_1 => OrderHistory_jm_setBillingAddress_1
    procedure :: jm_setPaymentInfo_1 => OrderHistory_jm_setPaymentInfo_1
    procedure :: jm_setShipDate_1 => OrderHistory_jm_setShipDate_1
    procedure :: jm_setOrderDate_1 => OrderHistory_jm_setOrderDate_1
    procedure :: jm_setTransDate_1 => OrderHistory_jm_setTransDate_1
    procedure :: jm_setCancelDate_1 => OrderHistory_jm_setCancelDate_1
    procedure :: jm_setStatus_1 => OrderHistory_jm_setStatus_1
    procedure :: jm_setSubTotal_1 => OrderHistory_jm_setSubTotal_1
    procedure :: jm_setShippingCost_1 => OrderHistory_jm_setShippingCost_1
    procedure :: jm_setTaxes_1 => OrderHistory_jm_setTaxes_1
    procedure :: jm_setTotal_1 => OrderHistory_jm_setTotal_1
    procedure :: jm_getUserName_0 => OrderHistory_jm_getUserName_0
    procedure :: jm_getShippingAddress_0 => OrderHistory_jm_getShippingAddress_0
    procedure :: jm_getBillingAddress_0 => OrderHistory_jm_getBillingAddress_0
    procedure :: jm_getPaymentInfo_0 => OrderHistory_jm_getPaymentInfo_0
    procedure :: jm_getShipDate_0 => OrderHistory_jm_getShipDate_0
    procedure :: jm_getOrderDate_0 => OrderHistory_jm_getOrderDate_0
    procedure :: jm_getTransDate_0 => OrderHistory_jm_getTransDate_0
    procedure :: jm_getCancelDate_0 => OrderHistory_jm_getCancelDate_0
    procedure :: jm_getStatus_0 => OrderHistory_jm_getStatus_0
    procedure :: jm_getSubTotal_0 => OrderHistory_jm_getSubTotal_0
    procedure :: jm_getShippingCost_0 => OrderHistory_jm_getShippingCost_0
    procedure :: jm_getTaxes_0 => OrderHistory_jm_getTaxes_0
    procedure :: jm_getTotal_0 => OrderHistory_jm_getTotal_0
    procedure :: jm_toHashMap_0 => OrderHistory_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => OrderHistory_jm_toXmlNode_1
    procedure :: jm_getPaymentMethod_0 => OrderHistory_jm_getPaymentMethod_0
  end type

  ! OrderHistory used as a OrderHistoryInterface
  type, extends(OrderHistoryInterface) :: OrderHistory_jas_OrderHistoryInterface
    class(OrderHistory), pointer :: jtarget => null()
  contains
    procedure :: jm_setUserName_1 => OrderHistory_jas_OrderHistoryInterface_jm_setUserName_1
    procedure :: jm_setDefaultShippingAddress_1 => OrderHistory_jas_OrderHistoryInterface_jm_setDefaultSh_131b9825
    procedure :: jm_setBillingAddress_1 => OrderHistory_jas_OrderHistoryInterface_jm_setBillingAddress_1
    procedure :: jm_setPaymentInfo_1 => OrderHistory_jas_OrderHistoryInterface_jm_setPaymentInfo_1
    procedure :: jm_setShipDate_1 => OrderHistory_jas_OrderHistoryInterface_jm_setShipDate_1
    procedure :: jm_setOrderDate_1 => OrderHistory_jas_OrderHistoryInterface_jm_setOrderDate_1
    procedure :: jm_setTransDate_1 => OrderHistory_jas_OrderHistoryInterface_jm_setTransDate_1
    procedure :: jm_setCancelDate_1 => OrderHistory_jas_OrderHistoryInterface_jm_setCancelDate_1
    procedure :: jm_setStatus_1 => OrderHistory_jas_OrderHistoryInterface_jm_setStatus_1
    procedure :: jm_setSubTotal_1 => OrderHistory_jas_OrderHistoryInterface_jm_setSubTotal_1
    procedure :: jm_setShippingCost_1 => OrderHistory_jas_OrderHistoryInterface_jm_setShippingCost_1
    procedure :: jm_setTaxes_1 => OrderHistory_jas_OrderHistoryInterface_jm_setTaxes_1
    procedure :: jm_setTotal_1 => OrderHistory_jas_OrderHistoryInterface_jm_setTotal_1
    procedure :: jm_getUserName_0 => OrderHistory_jas_OrderHistoryInterface_jm_getUserName_0
    procedure :: jm_getShippingAddress_0 => OrderHistory_jas_OrderHistoryInterface_jm_getShippingAddress_0
    procedure :: jm_getBillingAddress_0 => OrderHistory_jas_OrderHistoryInterface_jm_getBillingAddress_0
    procedure :: jm_getPaymentInfo_0 => OrderHistory_jas_OrderHistoryInterface_jm_getPaymentInfo_0
    procedure :: jm_getShipDate_0 => OrderHistory_jas_OrderHistoryInterface_jm_getShipDate_0
    procedure :: jm_getOrderDate_0 => OrderHistory_jas_OrderHistoryInterface_jm_getOrderDate_0
    procedure :: jm_getTransDate_0 => OrderHistory_jas_OrderHistoryInterface_jm_getTransDate_0
    procedure :: jm_getCancelDate_0 => OrderHistory_jas_OrderHistoryInterface_jm_getCancelDate_0
    procedure :: jm_getStatus_0 => OrderHistory_jas_OrderHistoryInterface_jm_getStatus_0
    procedure :: jm_getSubTotal_0 => OrderHistory_jas_OrderHistoryInterface_jm_getSubTotal_0
    procedure :: jm_getShippingCost_0 => OrderHistory_jas_OrderHistoryInterface_jm_getShippingCost_0
    procedure :: jm_getTaxes_0 => OrderHistory_jas_OrderHistoryInterface_jm_getTaxes_0
    procedure :: jm_getTotal_0 => OrderHistory_jas_OrderHistoryInterface_jm_getTotal_0
    procedure :: jm_getPaymentMethod_0 => OrderHistory_jas_OrderHistoryInterface_jm_getPaymentMethod_0
  end type


contains

  function OrderHistory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistory)
      jresult => object
    class is (OrderHistory_jas_OrderHistoryInterface)
      jresult => object%jtarget
    end select
  end function

  function OrderHistory_jas_OrderHistoryInterface_jnew(object) result(jresult)
    class(OrderHistory), target :: object
    class(OrderHistory_jas_OrderHistoryInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'OrderHistory'
    jresult%jtarget => object
  end function

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setUserName_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setUserName_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setDefaultSh_131b9825(this, j_shippingAddress)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(StreetAddress), target, optional :: j_shippingAddress
    call this%jtarget%jm_setDefaultShippingAddress_1(j_shippingAddress)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setBillingAddress_1(this, j_billingAddress)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(StreetAddress), target, optional :: j_billingAddress
    call this%jtarget%jm_setBillingAddress_1(j_billingAddress)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setPaymentInfo_1(this, j_payment)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Payment), target, optional :: j_payment
    call this%jtarget%jm_setPaymentInfo_1(j_payment)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setShipDate_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setShipDate_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setOrderDate_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setOrderDate_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setTransDate_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setTransDate_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setCancelDate_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setCancelDate_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setStatus_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setStatus_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setSubTotal_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    call this%jtarget%jm_setSubTotal_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setShippingCost_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    call this%jtarget%jm_setShippingCost_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setTaxes_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    call this%jtarget%jm_setTaxes_1(j_value)
  end subroutine

  recursive subroutine OrderHistory_jas_OrderHistoryInterface_jm_setTotal_1(this, j_value)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), target, optional :: j_value
    call this%jtarget%jm_setTotal_1(j_value)
  end subroutine

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getUserName_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getUserName_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getShippingAddress_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(StreetAddress), pointer :: jresult
    jresult => this%jtarget%jm_getShippingAddress_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getBillingAddress_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(StreetAddress), pointer :: jresult
    jresult => this%jtarget%jm_getBillingAddress_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getPaymentInfo_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Payment), pointer :: jresult
    jresult => this%jtarget%jm_getPaymentInfo_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getShipDate_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getShipDate_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getOrderDate_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getOrderDate_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getTransDate_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getTransDate_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getCancelDate_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getCancelDate_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getStatus_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getStatus_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getSubTotal_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    jresult => this%jtarget%jm_getSubTotal_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getShippingCost_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    jresult => this%jtarget%jm_getShippingCost_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getTaxes_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    jresult => this%jtarget%jm_getTaxes_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getTotal_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    class(Money), pointer :: jresult
    jresult => this%jtarget%jm_getTotal_0()
  end function

  recursive function OrderHistory_jas_OrderHistoryInterface_jm_getPaymentMethod_0(this) result(jresult)
    class(OrderHistory_jas_OrderHistoryInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getPaymentMethod_0()
  end function

  recursive function OrderHistory_jnew_1(j_basketInterface) result(this)
    class(BasketInterface), target, optional :: j_basketInterface
    class(OrderHistory), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistory'
    this%f_userName = ''
    this%f_shipDate = ''
    this%f_orderDate = ''
    this%f_transDate = ''
    this%f_cancelDate = ''
    this%f_status = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
  end function

  recursive function OrderHistory_jnew_2(j_basketInterface, j_orderHistory) result(this)
    class(BasketInterface), target, optional :: j_basketInterface
    class(OrderHistory), target, optional :: j_orderHistory
    class(OrderHistory), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistory'
    this%f_userName = ''
    this%f_shipDate = ''
    this%f_orderDate = ''
    this%f_transDate = ''
    this%f_cancelDate = ''
    this%f_status = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        this%f_userName = j_orderHistory%jm_getUserName_0()
        this%f_shippingAddress => j_orderHistory%jm_getShippingAddress_0()
        this%f_billingAddress => j_orderHistory%jm_getBillingAddress_0()
        this%f_payment => j_orderHistory%jm_getPaymentInfo_0()
        this%f_shipDate = j_orderHistory%jm_getShipDate_0()
        this%f_orderDate = j_orderHistory%jm_getOrderDate_0()
        this%f_transDate = j_orderHistory%jm_getTransDate_0()
        this%f_cancelDate = j_orderHistory%jm_getCancelDate_0()
        this%f_status = j_orderHistory%jm_getStatus_0()
        this%f_subTotal => j_orderHistory%jm_getSubTotal_0()
        this%f_shippingCost => j_orderHistory%jm_getShippingCost_0()
        this%f_taxes => j_orderHistory%jm_getTaxes_0()
        this%f_total => j_orderHistory%jm_getTotal_0()
        call this%Order%jm_setUserComments_1(j_orderHistory%jm_getUserComments_0())
        call this%Order%jm_setUserCancelComments_1(j_orderHistory%jm_getUserCancelComments_0())
        call this%Order%jm_setStoreComments_1(j_orderHistory%jm_getStoreComments_0())
        call this%Order%jm_setStoreCancelComments_1(j_orderHistory%jm_getStoreCancelComments_0())
  end function

  recursive function OrderHistory_jnew_2b(j_basketInterface, j_orderHistoryHashMap) result(this)
    class(BasketInterface), target, optional :: j_basketInterface
    class(HashMap), target, optional :: j_orderHistoryHashMap
    class(OrderHistory), pointer :: this
    class(StoreFrontData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistory'
    this%f_userName = ''
    this%f_shipDate = ''
    this%f_orderDate = ''
    this%f_transDate = ''
    this%f_cancelDate = ''
    this%f_status = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        jtemp1 => StoreFrontData_jm_getInstance_0()
        jtemp2 => EntryData_jm_getInstance_0()
        continue ! super()
        this%f_shippingAddress => StreetAddress_jnew_6(JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_NAME())), JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_STREET())), JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_CITY())), JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_STATE())), JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_CODE())), JR_toString(j_orderHistoryHashMap%jm_get_1(ShippingAddressData_jstatic_COUNTRY())))
        this%f_billingAddress => StreetAddress_jnew_6(JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_NAME())), JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_STREET())), JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_CITY())), JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_STATE())), JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_CODE())), JR_toString(j_orderHistoryHashMap%jm_get_1(BillingAddressData_jstatic_COUNTRY())))
        this%f_payment => Payment_jnew_1(j_orderHistoryHashMap)
        this%f_userName = JR_toString(j_orderHistoryHashMap%jm_get_1(UserData_jstatic_USERNAME()))
        this%f_orderDate = JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_ORDERDATE()))
        this%f_shipDate = JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_SHIPPEDDATE()))
        this%f_transDate = JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_TRANSDATE()))
        this%f_cancelDate = JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_CANCELDATE()))
        this%f_status = JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_STATUS()))
        this%f_subTotal => Money_jnew_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_SUBTOTAL())))
        this%f_total => Money_jnew_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_TOTAL())))
        this%f_shippingCost => Money_jnew_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_SHIPPINGCOST())))
        this%f_taxes => Money_jnew_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderHistoryData_jstatic_TAX())))
        call this%Order%jm_setUserComments_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderData_jstatic_CUSTOMERCOMMENT())))
        call this%Order%jm_setUserCancelComments_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderData_jstatic_CUSTOMERCANCELCOMMENT())))
        call this%Order%jm_setStoreComments_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderData_jstatic_STORECOMMENT())))
        call this%Order%jm_setStoreCancelComments_1(JR_toString(j_orderHistoryHashMap%jm_get_1(OrderData_jstatic_STORECANCELCOMMENT())))
  end function

  recursive subroutine OrderHistory_jm_setUserName_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userName = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setDefaultShippingAddress_1(this, j_shippingAddress)
    class(OrderHistory), target :: this
    class(StreetAddress), target, optional :: j_shippingAddress
        this%f_shippingAddress => j_shippingAddress
  end subroutine

  recursive subroutine OrderHistory_jm_setBillingAddress_1(this, j_billingAddress)
    class(OrderHistory), target :: this
    class(StreetAddress), target, optional :: j_billingAddress
        this%f_billingAddress => j_billingAddress
  end subroutine

  recursive subroutine OrderHistory_jm_setPaymentInfo_1(this, j_payment)
    class(OrderHistory), target :: this
    class(Payment), target, optional :: j_payment
        this%f_payment => j_payment
  end subroutine

  recursive subroutine OrderHistory_jm_setShipDate_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_shipDate = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setOrderDate_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_orderDate = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setTransDate_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_transDate = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setCancelDate_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_cancelDate = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setStatus_1(this, j_value)
    class(OrderHistory), target :: this
    character(len=*), intent(in) :: j_value
        this%f_status = j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setSubTotal_1(this, j_value)
    class(OrderHistory), target :: this
    class(Money), target, optional :: j_value
        this%f_subTotal => j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setShippingCost_1(this, j_value)
    class(OrderHistory), target :: this
    class(Money), target, optional :: j_value
        this%f_shippingCost => j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setTaxes_1(this, j_value)
    class(OrderHistory), target :: this
    class(Money), target, optional :: j_value
        this%f_taxes => j_value
  end subroutine

  recursive subroutine OrderHistory_jm_setTotal_1(this, j_value)
    class(OrderHistory), target :: this
    class(Money), target, optional :: j_value
        this%f_total => j_value
  end subroutine

  recursive function OrderHistory_jm_getUserName_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function OrderHistory_jm_getShippingAddress_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(StreetAddress), pointer :: jresult
        jresult => this%f_shippingAddress
        return
  end function

  recursive function OrderHistory_jm_getBillingAddress_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(StreetAddress), pointer :: jresult
        jresult => this%f_billingAddress
        return
  end function

  recursive function OrderHistory_jm_getPaymentInfo_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(Payment), pointer :: jresult
        jresult => this%f_payment
        return
  end function

  recursive function OrderHistory_jm_getShipDate_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_shipDate
        return
  end function

  recursive function OrderHistory_jm_getOrderDate_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_orderDate
        return
  end function

  recursive function OrderHistory_jm_getTransDate_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_transDate
        return
  end function

  recursive function OrderHistory_jm_getCancelDate_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_cancelDate
        return
  end function

  recursive function OrderHistory_jm_getStatus_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_status
        return
  end function

  recursive function OrderHistory_jm_getSubTotal_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_subTotal
        return
  end function

  recursive function OrderHistory_jm_getShippingCost_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_shippingCost
        return
  end function

  recursive function OrderHistory_jm_getTaxes_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_taxes
        return
  end function

  recursive function OrderHistory_jm_getTotal_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_total
        return
  end function

  recursive function OrderHistory_jm_toHashMap_0(this) result(jresult)
    class(OrderHistory), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp3
    class(Date), pointer :: jtemp4
    integer(8) :: jtemp5
    class(Date), pointer :: jtemp6
    integer(8) :: jtemp7
    class(Date), pointer :: jtemp8
    integer(8) :: jtemp9
    class(Date), pointer :: jtemp10
    integer(8) :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp3%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_ORDERDATE(), this%f_orderDate)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPEDDATE(), this%f_shipDate)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_TRANSDATE(), this%f_transDate)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_CANCELDATE(), this%f_cancelDate)
        jtemp5 = this%f_orderDate
        jtemp4 => Date_jnew_1(jtemp5%jm_longValue_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_ORDERDATEFORMATTED(), jtemp4%jm_toString_0())
        jtemp7 = this%f_shipDate
        jtemp6 => Date_jnew_1(jtemp7%jm_longValue_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPEDDATEFORMATTED(), jtemp6%jm_toString_0())
        jtemp9 = this%f_transDate
        jtemp8 => Date_jnew_1(jtemp9%jm_longValue_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_TRANSDATEFORMATTED(), jtemp8%jm_toString_0())
        jtemp11 = this%f_cancelDate
        jtemp10 => Date_jnew_1(jtemp11%jm_longValue_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_CANCELDATEFORMATTED(), jtemp10%jm_toString_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_STATUS(), this%f_status)
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_SUBTOTAL(), this%f_subTotal%jm_toString_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_TOTAL(), this%f_total%jm_toString_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPINGCOST(), this%f_shippingCost%jm_toString_0())
        jdiscardRef => j_hashMap%jm_put_2(OrderHistoryData_jstatic_TAX(), this%f_taxes%jm_toString_0())
        jresult => j_hashMap
        return
  end function

  recursive function OrderHistory_jm_toXmlNode_1(this, j_document) result(jresult)
    class(OrderHistory), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keySet
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(Node), pointer :: j_node
    class(Node), pointer :: j_billingAddressNode
    class(Node), pointer :: j_shippingAddressNode
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(StringUtil), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%jm_toHashMap_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_keyArray = j_keySet%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_node => j_document%jm_createElement_1(OrderHistoryData_jstatic_ORDERHISTORY())
        call j_node%jm_appendChild_1(this%Order%jm_toXmlNode_1(j_document))
        j_billingAddressNode => j_document%jm_createElement_1(BillingAddressData_jstatic_BILLINGADDRESS())
        call j_billingAddressNode%jm_appendChild_1(this%f_billingAddress%jm_toXmlNode_1(j_document))
        j_shippingAddressNode => j_document%jm_createElement_1(ShippingAddressData_jstatic_SHIPPINGADDRESS())
        call j_shippingAddressNode%jm_appendChild_1(this%f_shippingAddress%jm_toXmlNode_1(j_document))
        call j_node%jm_appendChild_1(j_billingAddressNode)
        call j_node%jm_appendChild_1(j_shippingAddressNode)
        call j_node%jm_appendChild_1(this%f_payment%jm_toXmlNode_1(j_document))
        j_i = 0
        do while ((j_i < j_size))
            j_name = JR_toString(j_keyArray((j_i) + 1)%v)
            j_value = JR_toString(j_hashMap%jm_get_1(j_name))
            jtemp12 => StringUtil_jm_getInstance_0()
            j_value = jtemp12%jm_getNonNull_1(j_value)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function

  recursive function OrderHistory_jm_getPaymentMethod_0(this) result(jresult)
    class(OrderHistory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%Order%jm_getPaymentMethod_0()
        return
  end function
end module OrderHistory_m

