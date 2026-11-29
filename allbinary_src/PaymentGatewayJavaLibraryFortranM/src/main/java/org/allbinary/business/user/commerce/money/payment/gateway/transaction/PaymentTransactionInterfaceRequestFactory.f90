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
! package org.allbinary.business.user.commerce.money.payment.gateway.transaction
module PaymentTransactionInterfaceRequestFactory_m
  use JR_m
  use HashMap_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use StreetAddress_m
  use Basket_m
  use OrderHistory_m
  use OrderInterface_m
  use Money_m
  use Payment_m
  use PaymentData_m
  use PaymentGatewayData_m
  use TenderTypeFactory_m
  use TransactionTypeFactory_m
  use OrderIdGenerator_m
  use OrderHistoryEntityFactory_m
  use OrderHistoryEntityInterface_m
  use WeblisketSession_m
  use LogUtil_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentTransactionInterfaceFactory_m
  use PaymentTransactionInterface_m
  implicit none

  type, extends(JObject) :: PaymentTransactionInterfaceRequestFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getInstance_1 => PaymentTransactionInterfaceRequestFactory_jm_getInstance_1
    procedure :: jm_generateFromTestData_1 => PaymentTransactionInterfaceRequestFactory_jm_generateF_91a3e106
  end type

  class(PaymentTransactionInterfaceRequestFactory), pointer, save :: PaymentTransactionInterfaceRequestFactory_jcell_instance => null()
  logical, save :: PaymentTransactionInterfaceRequestFactory_jset_instance = .false.

contains

  function PaymentTransactionInterfaceRequestFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionInterfaceRequestFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionInterfaceRequestFactory)
      jresult => object
    end select
  end function

  function PaymentTransactionInterfaceRequestFactory_jstatic_instance() result(jresult)
    class(PaymentTransactionInterfaceRequestFactory), pointer :: jresult
    if (.not. PaymentTransactionInterfaceRequestFactory_jset_instance) then
      PaymentTransactionInterfaceRequestFactory_jset_instance = .true.
      PaymentTransactionInterfaceRequestFactory_jcell_instance => PaymentTransactionInterfaceRequestFactory_jnew_0()
    end if
    jresult => PaymentTransactionInterfaceRequestFactory_jcell_instance
  end function

  subroutine PaymentTransactionInterfaceRequestFactory_jsetstatic_instance(jvalue)
    class(PaymentTransactionInterfaceRequestFactory), target, optional :: jvalue
    PaymentTransactionInterfaceRequestFactory_jset_instance = .true.
    if (present(jvalue)) then
      PaymentTransactionInterfaceRequestFactory_jcell_instance => jvalue
    else
      PaymentTransactionInterfaceRequestFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PaymentTransactionInterfaceRequestFactory_jnew_0() result(this)
    class(PaymentTransactionInterfaceRequestFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionInterfaceRequestFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function PaymentTransactionInterfaceRequestFactory_jm_getInstance_0() result(jresult)
    class(PaymentTransactionInterfaceRequestFactory), pointer :: jresult
        jresult => PaymentTransactionInterfaceRequestFactory_jstatic_instance()
        return
  end function

  recursive function PaymentTransactionInterfaceRequestFactory_jm_getInstance_1(this, j_transformInfoInterface) result(jresult)
    class(PaymentTransactionInterfaceRequestFactory), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentTransactionInterface), pointer :: jresult
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(PageContext), pointer :: j_pageContext
    class(HttpServletRequest), pointer :: j_httpServletRequest
    character(len=:), allocatable :: j_command
    class(HashMap), pointer :: j_propertiesHashMap
    class(WeblisketSession), pointer :: j_weblisketSession
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(OrderInterface), pointer :: j_order
    character(len=:), allocatable :: j_orderId
    class(OrderHistoryEntityInterface), pointer :: j_orderHistoryEntityInterface
    class(OrderHistory), pointer :: j_orderReview
    class(Payment), pointer :: j_orderPaymentInfo
    class(PaymentTransactionInterface), pointer :: j_paymentTransactionInterface
    class(TransactionTypeFactory), pointer :: jtemp1
    class(TenderTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(PaymentTransactionInterfaceFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jsc_N76228
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
            j_pageContext => j_httpTransformInfoInterface%jm_getPageContext_0()
            j_httpServletRequest => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
            j_command = j_httpServletRequest%jm_getParameter_1(GLOBALS2_jstatic_ADMINCOMMAND())
            jsc_N76228 = .true.
            if (jsc_N76228) then
                jsc_N76228 = (JR_compareTo(j_command, GLOBALS2_jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0)
            end if
            if (jsc_N76228) then
                jresult => this%jm_generateFromTestData_1(j_transformInfoInterface)
                return
            else
                j_propertiesHashMap => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
                j_weblisketSession => WeblisketSession_jnew_2(j_propertiesHashMap, j_pageContext)
                j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_weblisketSession%jm_getStoreName_0())
                j_order => j_weblisketSession%jm_getOrder_0()
                j_orderId = j_order%jm_getId_0()
                j_orderHistoryEntityInterface => OrderHistoryEntityFactory_jm_getInstance_0()
                j_orderReview => j_orderHistoryEntityInterface%jm_getOrder_1(j_orderId)
                j_orderPaymentInfo => j_orderReview%jm_getPaymentInfo_0()
                jtemp1 => TransactionTypeFactory_jm_getInstance_0()
                call j_orderPaymentInfo%jm_setTransactionType_1(JR_toString(jtemp1%f_SALE))
                jtemp2 => TenderTypeFactory_jm_getInstance_0()
                call j_orderPaymentInfo%jm_setTenderType_1(JR_toString(jtemp2%f_CREDITCARD))
                call j_orderReview%jm_setPaymentInfo_1(j_orderPaymentInfo)
                associate (jstatic_N76838 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76838%jm_contains_1(jtemp3%f_PAYMENT)) then
                    call this%f_logUtil%jm_putF_3(j_orderReview%jm_getId_0(), this, 'getPaymentTransactionInterface()')
                end if
                end associate
                jtemp4 => PaymentTransactionInterfaceFactory_jm_getInstance_0()
                j_paymentTransactionInterface => jtemp4%jm_getInstance_1(j_orderReview)
                jresult => j_paymentTransactionInterface
                return
            end if
  end function

  recursive function PaymentTransactionInterfaceRequestFactory_jm_generateF_91a3e106(this, j_transformInfoInterface) result(jresult)
    class(PaymentTransactionInterfaceRequestFactory), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentTransactionInterface), pointer :: jresult
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(HashMap), pointer :: j_propertiesHashMap
    class(PageContext), pointer :: j_pageContext
    class(WeblisketSession), pointer :: j_weblisketSession
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(HttpServletRequest), pointer :: j_httpServletRequest
    character(len=:), allocatable :: j_gatewayName
    character(len=:), allocatable :: j_transactionType
    character(len=:), allocatable :: j_tenderType
    class(Payment), pointer :: j_payment
    class(OrderHistory), pointer :: j_orderReview
    character(len=:), allocatable :: j_orderId
    character(len=:), allocatable :: j_account
    character(len=:), allocatable :: j_expirationDate
    character(len=:), allocatable :: j_checkNumber
    character(len=:), allocatable :: j_driversLicense
    character(len=:), allocatable :: j_magneticInkCheckReader
    character(len=:), allocatable :: j_aba
    character(len=:), allocatable :: j_accountType
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_street
    character(len=:), allocatable :: j_city
    character(len=:), allocatable :: j_state
    character(len=:), allocatable :: j_zip
    class(StreetAddress), pointer :: j_streetAddress
    character(len=:), allocatable :: j_email
    character(len=:), allocatable :: j_amount
    class(PaymentTransactionInterface), pointer :: j_paymentTransactionInterface
    class(StringValidationUtil), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(OrderIdGenerator), pointer :: jtemp8
    class(PaymentTransactionInterfaceFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    logical :: jsc_N78192
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
            j_propertiesHashMap => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
            j_pageContext => j_httpTransformInfoInterface%jm_getPageContext_0()
            j_weblisketSession => WeblisketSession_jnew_2(j_propertiesHashMap, j_pageContext)
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_weblisketSession%jm_getStoreName_0())
            j_httpServletRequest => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
            j_gatewayName = j_weblisketSession%jm_getPaymentMethod_0()
            jtemp6 => StringValidationUtil_jm_getInstance_0()
            if (jtemp6%jm_isEmpty_1(j_gatewayName)) then
                associate (jstatic_N77739 => PaymentGatewayData_jstatic_NAME())
                j_gatewayName = j_httpServletRequest%jm_getParameter_1(JR_toString(jstatic_N77739))
                end associate
            end if
            j_transactionType = j_httpServletRequest%jm_getParameter_1(PaymentData_jstatic_TRANSACTIONTYPE())
            j_tenderType = j_httpServletRequest%jm_getParameter_1(PaymentData_jstatic_TENDERTYPE())
            j_payment => Payment_jnew_0()
            call j_payment%jm_setTransactionType_1(j_transactionType)
            call j_payment%jm_setTenderType_1(j_tenderType)
            j_orderReview => OrderHistory_jnew_1(Basket_jnew_0())
            call j_orderReview%jm_setStoreName_1(j_storeFrontInterface%jm_getName_0())
            call j_orderReview%jm_setPaymentMethod_1(j_gatewayName)
            call j_orderReview%jm_setUserName_1('testing')
            j_orderId = j_httpServletRequest%jm_getParameter_1('orderNumber')
            jsc_N78192 = .false.
            if (.not. jsc_N78192) then
                jtemp7 => StringUtil_jm_getInstance_0()
                jsc_N78192 = (JR_compareTo(j_orderId, jtemp7%f_EMPTY_STRING) == 0)
            end if
            if (jsc_N78192) then
                jtemp8 => OrderIdGenerator_jnew_0()
                j_orderId = jtemp8%jm_getNext_0()
                call j_orderReview%jm_setId_1(j_orderId)
                j_account = j_httpServletRequest%jm_getParameter_1('account')
                j_expirationDate = j_httpServletRequest%jm_getParameter_1('expirationDate')
                j_checkNumber = j_httpServletRequest%jm_getParameter_1('checkNumber')
                j_driversLicense = j_httpServletRequest%jm_getParameter_1('driversLicense')
                j_magneticInkCheckReader = j_httpServletRequest%jm_getParameter_1('magneticInkCheckReader')
                j_aba = j_httpServletRequest%jm_getParameter_1('aba')
                j_accountType = j_httpServletRequest%jm_getParameter_1('accountType')
                j_name = j_httpServletRequest%jm_getParameter_1('name')
                call j_payment%jm_setName_1(j_name)
                call j_payment%jm_setNumber_1(j_account)
                call j_payment%jm_setExpiration_1(j_expirationDate)
                call j_payment%jm_setCheckNumber_1(j_checkNumber)
                call j_payment%jm_setDriversLicense_1(j_driversLicense)
                call j_payment%jm_setMagneticInkCheckReader_1(j_magneticInkCheckReader)
                call j_payment%jm_setAba_1(j_aba)
                call j_payment%jm_setAccountType_1(j_accountType)
                j_street = j_httpServletRequest%jm_getParameter_1('street')
                j_city = j_httpServletRequest%jm_getParameter_1('city')
                j_state = j_httpServletRequest%jm_getParameter_1('state')
                j_zip = j_httpServletRequest%jm_getParameter_1('zip')
                j_streetAddress => StreetAddress_jnew_0()
                call j_streetAddress%jm_setName_1(j_name)
                call j_streetAddress%jm_setStreet_1(j_street)
                call j_streetAddress%jm_setCity_1(j_city)
                call j_streetAddress%jm_setState_1(j_state)
                call j_streetAddress%jm_setCode_1(j_zip)
                j_email = j_httpServletRequest%jm_getParameter_1('email')
                j_amount = j_httpServletRequest%jm_getParameter_1('amount')
                call j_orderReview%jm_setTotal_1(Money_jnew_1(j_amount))
                call j_orderReview%jm_setBillingAddress_1(j_streetAddress)
            else
                call j_orderReview%jm_setId_1(j_orderId)
            end if
            call j_orderReview%jm_setPaymentInfo_1(j_payment)
            jtemp9 => PaymentTransactionInterfaceFactory_jm_getInstance_0()
            j_paymentTransactionInterface => jtemp9%jm_getInstance_1(j_orderReview)
            jresult => j_paymentTransactionInterface
            return
  end function
end module PaymentTransactionInterfaceRequestFactory_m

