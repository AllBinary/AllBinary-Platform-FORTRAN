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
! package org.allbinary.business.user.commerce.money.payment.gateway
module PaymentGatewayPageData_m
  use JR_m
  use StringMaker_m
  use StringUtil_m
  implicit none

  type, extends(JObject) :: PaymentGatewayPageData
    character(len=:), allocatable :: f_MAKEPAYMENT
    character(len=:), allocatable :: f_CHECKOUT
    character(len=:), allocatable :: f_SHIPPING
    character(len=:), allocatable :: f_SHIPPINGADDRESS
    character(len=:), allocatable :: f_SHIPPINGADDRESSACTION
    character(len=:), allocatable :: f_BILLINGADDRESS
    character(len=:), allocatable :: f_PAYMENT
    character(len=:), allocatable :: f_AUTHORIZE
    character(len=:), allocatable :: f_FINISH
  end type

  character(len=:), allocatable, save :: PaymentGatewayPageData_jcell_EXTENSION
  logical, save :: PaymentGatewayPageData_jset_EXTENSION = .false.
  character(len=:), allocatable, save :: PaymentGatewayPageData_jcell_NAME
  logical, save :: PaymentGatewayPageData_jset_NAME = .false.
  character(len=:), allocatable, save :: PaymentGatewayPageData_jcell_FORWARDMAKEPAYMENT
  logical, save :: PaymentGatewayPageData_jset_FORWARDMAKEPAYMENT = .false.
  character(len=:), allocatable, save :: PaymentGatewayPageData_jcell_PAYMENTOPTIONS
  logical, save :: PaymentGatewayPageData_jset_PAYMENTOPTIONS = .false.
  character(len=:), allocatable, save :: PaymentGatewayPageData_jcell_STARTCHECKOUT
  logical, save :: PaymentGatewayPageData_jset_STARTCHECKOUT = .false.

contains

  function PaymentGatewayPageData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayPageData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayPageData)
      jresult => object
    end select
  end function

  function PaymentGatewayPageData_jstatic_EXTENSION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayPageData_jset_EXTENSION) then
      PaymentGatewayPageData_jset_EXTENSION = .true.
      PaymentGatewayPageData_jcell_EXTENSION = '.jsp'
    end if
    jresult = PaymentGatewayPageData_jcell_EXTENSION
  end function

  subroutine PaymentGatewayPageData_jsetstatic_EXTENSION(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayPageData_jset_EXTENSION = .true.
    PaymentGatewayPageData_jcell_EXTENSION = jvalue
  end subroutine

  function PaymentGatewayPageData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp1
    if (.not. PaymentGatewayPageData_jset_NAME) then
      PaymentGatewayPageData_jset_NAME = .true.
      jtemp1 => StringUtil_jm_getInstance_0()
    PaymentGatewayPageData_jcell_NAME = jtemp1%f_EMPTY_STRING
    end if
    jresult = PaymentGatewayPageData_jcell_NAME
  end function

  subroutine PaymentGatewayPageData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayPageData_jset_NAME = .true.
    PaymentGatewayPageData_jcell_NAME = jvalue
  end subroutine

  function PaymentGatewayPageData_jstatic_FORWARDMAKEPAYMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayPageData_jset_FORWARDMAKEPAYMENT) then
      PaymentGatewayPageData_jset_FORWARDMAKEPAYMENT = .true.
      PaymentGatewayPageData_jcell_FORWARDMAKEPAYMENT = 'MakePayment.jsp'
    end if
    jresult = PaymentGatewayPageData_jcell_FORWARDMAKEPAYMENT
  end function

  subroutine PaymentGatewayPageData_jsetstatic_FORWARDMAKEPAYMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayPageData_jset_FORWARDMAKEPAYMENT = .true.
    PaymentGatewayPageData_jcell_FORWARDMAKEPAYMENT = jvalue
  end subroutine

  function PaymentGatewayPageData_jstatic_PAYMENTOPTIONS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayPageData_jset_PAYMENTOPTIONS) then
      PaymentGatewayPageData_jset_PAYMENTOPTIONS = .true.
      PaymentGatewayPageData_jcell_PAYMENTOPTIONS = ('PaymentOptions' // PaymentGatewayPageData_jstatic_EXTENSION())
    end if
    jresult = PaymentGatewayPageData_jcell_PAYMENTOPTIONS
  end function

  subroutine PaymentGatewayPageData_jsetstatic_PAYMENTOPTIONS(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayPageData_jset_PAYMENTOPTIONS = .true.
    PaymentGatewayPageData_jcell_PAYMENTOPTIONS = jvalue
  end subroutine

  function PaymentGatewayPageData_jstatic_STARTCHECKOUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayPageData_jset_STARTCHECKOUT) then
      PaymentGatewayPageData_jset_STARTCHECKOUT = .true.
      PaymentGatewayPageData_jcell_STARTCHECKOUT = ('StartCheckout' // PaymentGatewayPageData_jstatic_EXTENSION())
    end if
    jresult = PaymentGatewayPageData_jcell_STARTCHECKOUT
  end function

  subroutine PaymentGatewayPageData_jsetstatic_STARTCHECKOUT(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayPageData_jset_STARTCHECKOUT = .true.
    PaymentGatewayPageData_jcell_STARTCHECKOUT = jvalue
  end subroutine

  recursive function PaymentGatewayPageData_jnew_2(j_location, j_paymentMethod) result(this)
    character(len=*), intent(in) :: j_location
    character(len=*), intent(in) :: j_paymentMethod
    class(PaymentGatewayPageData), pointer :: this
    character(len=:), allocatable :: j_paymentMethodString
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayPageData'
    this%f_MAKEPAYMENT = ''
    this%f_CHECKOUT = ''
    this%f_SHIPPING = ''
    this%f_SHIPPINGADDRESS = ''
    this%f_SHIPPINGADDRESSACTION = ''
    this%f_BILLINGADDRESS = ''
    this%f_PAYMENT = ''
    this%f_AUTHORIZE = ''
    this%f_FINISH = ''
    
    
    
    
    
    
    
    
    
        j_paymentMethodString = (PaymentGatewayPageData_jstatic_NAME() // j_paymentMethod)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_location)
        jdiscardRef => j_stringBuffer%jm_append_1('MakePayment')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_MAKEPAYMENT = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('Checkout')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_CHECKOUT = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('Shipping')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_SHIPPING = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('ShippingAddress')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_SHIPPINGADDRESS = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('ShippingAddressAction')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_SHIPPINGADDRESSACTION = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('BillingAddress')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_BILLINGADDRESS = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('Payment')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_PAYMENT = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('Authorize')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_AUTHORIZE = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_paymentMethodString)
        jdiscardRef => j_stringBuffer%jm_append_1('PaymentFinish')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentGatewayPageData_jstatic_EXTENSION())
        this%f_FINISH = j_stringBuffer%jm_toString_0()
  end function
end module PaymentGatewayPageData_m

