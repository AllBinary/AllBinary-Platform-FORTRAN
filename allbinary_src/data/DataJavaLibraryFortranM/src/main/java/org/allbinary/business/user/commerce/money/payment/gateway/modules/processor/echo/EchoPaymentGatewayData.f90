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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
module EchoPaymentGatewayData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EchoPaymentGatewayData
  end type

  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_TRANSACTION_TYPE
  logical, save :: EchoPaymentGatewayData_jset_TRANSACTION_TYPE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_MERCHANT_ECHO_ID
  logical, save :: EchoPaymentGatewayData_jset_MERCHANT_ECHO_ID = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORDER_TYPE
  logical, save :: EchoPaymentGatewayData_jset_ORDER_TYPE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_MERCHANT_PIN
  logical, save :: EchoPaymentGatewayData_jset_MERCHANT_PIN = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ISP_ECHO_ID
  logical, save :: EchoPaymentGatewayData_jset_ISP_ECHO_ID = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ISP_PIN
  logical, save :: EchoPaymentGatewayData_jset_ISP_PIN = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_IP_ADDRESS
  logical, save :: EchoPaymentGatewayData_jset_BILLING_IP_ADDRESS = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_MERCHANT_EMAIL
  logical, save :: EchoPaymentGatewayData_jset_MERCHANT_EMAIL = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_AUTHORIZATION
  logical, save :: EchoPaymentGatewayData_jset_AUTHORIZATION = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_PREFIX
  logical, save :: EchoPaymentGatewayData_jset_BILLING_PREFIX = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_NAME
  logical, save :: EchoPaymentGatewayData_jset_BILLING_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_FIRST_NAME
  logical, save :: EchoPaymentGatewayData_jset_BILLING_FIRST_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_LAST_NAME
  logical, save :: EchoPaymentGatewayData_jset_BILLING_LAST_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_COMPANY_NAME
  logical, save :: EchoPaymentGatewayData_jset_BILLING_COMPANY_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_ADDRESS1
  logical, save :: EchoPaymentGatewayData_jset_BILLING_ADDRESS1 = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_ADDRESS2
  logical, save :: EchoPaymentGatewayData_jset_BILLING_ADDRESS2 = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_CITY
  logical, save :: EchoPaymentGatewayData_jset_BILLING_CITY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_STATE
  logical, save :: EchoPaymentGatewayData_jset_BILLING_STATE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_ZIP
  logical, save :: EchoPaymentGatewayData_jset_BILLING_ZIP = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_COUNTRY
  logical, save :: EchoPaymentGatewayData_jset_BILLING_COUNTRY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_PHONE
  logical, save :: EchoPaymentGatewayData_jset_BILLING_PHONE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_FAX
  logical, save :: EchoPaymentGatewayData_jset_BILLING_FAX = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_BILLING_EMAIL
  logical, save :: EchoPaymentGatewayData_jset_BILLING_EMAIL = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_CC_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_CC_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_CCEXP_MONTH
  logical, save :: EchoPaymentGatewayData_jset_CCEXP_MONTH = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_CCEXP_YEAR
  logical, save :: EchoPaymentGatewayData_jset_CCEXP_YEAR = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_CNP_RECURRING
  logical, save :: EchoPaymentGatewayData_jset_CNP_RECURRING = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_cnp_security
  logical, save :: EchoPaymentGatewayData_jset_cnp_security = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_COUNTER
  logical, save :: EchoPaymentGatewayData_jset_COUNTER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_DEBUG
  logical, save :: EchoPaymentGatewayData_jset_DEBUG = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ACCOUNT
  logical, save :: EchoPaymentGatewayData_jset_EC_ACCOUNT = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ACCOUNT_TYPE
  logical, save :: EchoPaymentGatewayData_jset_EC_ACCOUNT_TYPE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ADDRESS1
  logical, save :: EchoPaymentGatewayData_jset_EC_ADDRESS1 = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ADDRESS2
  logical, save :: EchoPaymentGatewayData_jset_EC_ADDRESS2 = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_BANK_NAME
  logical, save :: EchoPaymentGatewayData_jset_EC_BANK_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_CITY
  logical, save :: EchoPaymentGatewayData_jset_EC_CITY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_EMAIL
  logical, save :: EchoPaymentGatewayData_jset_EC_EMAIL = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_FIRST_NAME
  logical, save :: EchoPaymentGatewayData_jset_EC_FIRST_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_COUNTRY
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_COUNTRY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_EXP_MM
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_EXP_MM = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_EXP_DD
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_EXP_DD = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_EXP_YY
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_EXP_YY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_STATE
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_STATE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ID_TYPE
  logical, save :: EchoPaymentGatewayData_jset_EC_ID_TYPE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_LAST_NAME
  logical, save :: EchoPaymentGatewayData_jset_EC_LAST_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_BUSINESS_NAME
  logical, save :: EchoPaymentGatewayData_jset_EC_BUSINESS_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_LICENSE_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_EC_LICENSE_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_LICENSE_STATE
  logical, save :: EchoPaymentGatewayData_jset_EC_LICENSE_STATE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_MERCHANT_REF
  logical, save :: EchoPaymentGatewayData_jset_EC_MERCHANT_REF = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_NBDS_CODE
  logical, save :: EchoPaymentGatewayData_jset_EC_NBDS_CODE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_OTHER_NAME
  logical, save :: EchoPaymentGatewayData_jset_EC_OTHER_NAME = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_PAYEE
  logical, save :: EchoPaymentGatewayData_jset_EC_PAYEE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_PAYMENT_TYPE
  logical, save :: EchoPaymentGatewayData_jset_EC_PAYMENT_TYPE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_RT
  logical, save :: EchoPaymentGatewayData_jset_EC_RT = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_SERIAL_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_EC_SERIAL_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_STATE
  logical, save :: EchoPaymentGatewayData_jset_EC_STATE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_TRANSACTION_DT
  logical, save :: EchoPaymentGatewayData_jset_EC_TRANSACTION_DT = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_EC_ZIP
  logical, save :: EchoPaymentGatewayData_jset_EC_ZIP = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_GRAND_TOTAL
  logical, save :: EchoPaymentGatewayData_jset_GRAND_TOTAL = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_MERCHANT_TRACE_NBR
  logical, save :: EchoPaymentGatewayData_jset_MERCHANT_TRACE_NBR = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORDER_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_ORDER_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORIGINAL_AMOUNT
  logical, save :: EchoPaymentGatewayData_jset_ORIGINAL_AMOUNT = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_MM
  logical, save :: EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_MM = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_DD
  logical, save :: EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_DD = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_YYYY
  logical, save :: EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_YYYY = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_ORIGINAL_REFERENCE
  logical, save :: EchoPaymentGatewayData_jset_ORIGINAL_REFERENCE = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_PRODUCT_DESCRIPTION
  logical, save :: EchoPaymentGatewayData_jset_PRODUCT_DESCRIPTION = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_PURCHASE_ORDER_NUMBER
  logical, save :: EchoPaymentGatewayData_jset_PURCHASE_ORDER_NUMBER = .false.
  character(len=:), allocatable, save :: EchoPaymentGatewayData_jcell_SALES_TAX
  logical, save :: EchoPaymentGatewayData_jset_SALES_TAX = .false.

contains

  function EchoPaymentGatewayData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EchoPaymentGatewayData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EchoPaymentGatewayData)
      jresult => object
    end select
  end function

  function EchoPaymentGatewayData_jstatic_TRANSACTION_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_TRANSACTION_TYPE) then
      EchoPaymentGatewayData_jset_TRANSACTION_TYPE = .true.
      EchoPaymentGatewayData_jcell_TRANSACTION_TYPE = 'transaction_type'
    end if
    jresult = EchoPaymentGatewayData_jcell_TRANSACTION_TYPE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_TRANSACTION_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_TRANSACTION_TYPE = .true.
    EchoPaymentGatewayData_jcell_TRANSACTION_TYPE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_MERCHANT_ECHO_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_MERCHANT_ECHO_ID) then
      EchoPaymentGatewayData_jset_MERCHANT_ECHO_ID = .true.
      EchoPaymentGatewayData_jcell_MERCHANT_ECHO_ID = 'merchant_echo_id'
    end if
    jresult = EchoPaymentGatewayData_jcell_MERCHANT_ECHO_ID
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_MERCHANT_ECHO_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_MERCHANT_ECHO_ID = .true.
    EchoPaymentGatewayData_jcell_MERCHANT_ECHO_ID = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORDER_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORDER_TYPE) then
      EchoPaymentGatewayData_jset_ORDER_TYPE = .true.
      EchoPaymentGatewayData_jcell_ORDER_TYPE = 'order_type'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORDER_TYPE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORDER_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORDER_TYPE = .true.
    EchoPaymentGatewayData_jcell_ORDER_TYPE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_MERCHANT_PIN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_MERCHANT_PIN) then
      EchoPaymentGatewayData_jset_MERCHANT_PIN = .true.
      EchoPaymentGatewayData_jcell_MERCHANT_PIN = 'merchant_pin'
    end if
    jresult = EchoPaymentGatewayData_jcell_MERCHANT_PIN
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_MERCHANT_PIN(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_MERCHANT_PIN = .true.
    EchoPaymentGatewayData_jcell_MERCHANT_PIN = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ISP_ECHO_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ISP_ECHO_ID) then
      EchoPaymentGatewayData_jset_ISP_ECHO_ID = .true.
      EchoPaymentGatewayData_jcell_ISP_ECHO_ID = 'isp_echo_id'
    end if
    jresult = EchoPaymentGatewayData_jcell_ISP_ECHO_ID
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ISP_ECHO_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ISP_ECHO_ID = .true.
    EchoPaymentGatewayData_jcell_ISP_ECHO_ID = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ISP_PIN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ISP_PIN) then
      EchoPaymentGatewayData_jset_ISP_PIN = .true.
      EchoPaymentGatewayData_jcell_ISP_PIN = 'isp_pin'
    end if
    jresult = EchoPaymentGatewayData_jcell_ISP_PIN
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ISP_PIN(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ISP_PIN = .true.
    EchoPaymentGatewayData_jcell_ISP_PIN = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_IP_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_IP_ADDRESS) then
      EchoPaymentGatewayData_jset_BILLING_IP_ADDRESS = .true.
      EchoPaymentGatewayData_jcell_BILLING_IP_ADDRESS = 'billing_ip_address'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_IP_ADDRESS
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_IP_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_IP_ADDRESS = .true.
    EchoPaymentGatewayData_jcell_BILLING_IP_ADDRESS = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_MERCHANT_EMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_MERCHANT_EMAIL) then
      EchoPaymentGatewayData_jset_MERCHANT_EMAIL = .true.
      EchoPaymentGatewayData_jcell_MERCHANT_EMAIL = 'merchant_email'
    end if
    jresult = EchoPaymentGatewayData_jcell_MERCHANT_EMAIL
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_MERCHANT_EMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_MERCHANT_EMAIL = .true.
    EchoPaymentGatewayData_jcell_MERCHANT_EMAIL = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_AUTHORIZATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_AUTHORIZATION) then
      EchoPaymentGatewayData_jset_AUTHORIZATION = .true.
      EchoPaymentGatewayData_jcell_AUTHORIZATION = 'authorization'
    end if
    jresult = EchoPaymentGatewayData_jcell_AUTHORIZATION
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_AUTHORIZATION(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_AUTHORIZATION = .true.
    EchoPaymentGatewayData_jcell_AUTHORIZATION = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_PREFIX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_PREFIX) then
      EchoPaymentGatewayData_jset_BILLING_PREFIX = .true.
      EchoPaymentGatewayData_jcell_BILLING_PREFIX = 'billing_prefix'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_PREFIX
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_PREFIX(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_PREFIX = .true.
    EchoPaymentGatewayData_jcell_BILLING_PREFIX = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_NAME) then
      EchoPaymentGatewayData_jset_BILLING_NAME = .true.
      EchoPaymentGatewayData_jcell_BILLING_NAME = 'billing_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_NAME = .true.
    EchoPaymentGatewayData_jcell_BILLING_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_FIRST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_FIRST_NAME) then
      EchoPaymentGatewayData_jset_BILLING_FIRST_NAME = .true.
      EchoPaymentGatewayData_jcell_BILLING_FIRST_NAME = 'billing_first_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_FIRST_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_FIRST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_FIRST_NAME = .true.
    EchoPaymentGatewayData_jcell_BILLING_FIRST_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_LAST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_LAST_NAME) then
      EchoPaymentGatewayData_jset_BILLING_LAST_NAME = .true.
      EchoPaymentGatewayData_jcell_BILLING_LAST_NAME = 'billing_last_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_LAST_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_LAST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_LAST_NAME = .true.
    EchoPaymentGatewayData_jcell_BILLING_LAST_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_COMPANY_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_COMPANY_NAME) then
      EchoPaymentGatewayData_jset_BILLING_COMPANY_NAME = .true.
      EchoPaymentGatewayData_jcell_BILLING_COMPANY_NAME = 'billing_company_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_COMPANY_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_COMPANY_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_COMPANY_NAME = .true.
    EchoPaymentGatewayData_jcell_BILLING_COMPANY_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_ADDRESS1() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_ADDRESS1) then
      EchoPaymentGatewayData_jset_BILLING_ADDRESS1 = .true.
      EchoPaymentGatewayData_jcell_BILLING_ADDRESS1 = 'billing_address1'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_ADDRESS1
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_ADDRESS1(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_ADDRESS1 = .true.
    EchoPaymentGatewayData_jcell_BILLING_ADDRESS1 = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_ADDRESS2() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_ADDRESS2) then
      EchoPaymentGatewayData_jset_BILLING_ADDRESS2 = .true.
      EchoPaymentGatewayData_jcell_BILLING_ADDRESS2 = 'billing_address2'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_ADDRESS2
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_ADDRESS2(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_ADDRESS2 = .true.
    EchoPaymentGatewayData_jcell_BILLING_ADDRESS2 = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_CITY) then
      EchoPaymentGatewayData_jset_BILLING_CITY = .true.
      EchoPaymentGatewayData_jcell_BILLING_CITY = 'billing_city'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_CITY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_CITY = .true.
    EchoPaymentGatewayData_jcell_BILLING_CITY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_STATE) then
      EchoPaymentGatewayData_jset_BILLING_STATE = .true.
      EchoPaymentGatewayData_jcell_BILLING_STATE = 'billing_state'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_STATE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_STATE = .true.
    EchoPaymentGatewayData_jcell_BILLING_STATE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_ZIP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_ZIP) then
      EchoPaymentGatewayData_jset_BILLING_ZIP = .true.
      EchoPaymentGatewayData_jcell_BILLING_ZIP = 'billing_zip'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_ZIP
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_ZIP(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_ZIP = .true.
    EchoPaymentGatewayData_jcell_BILLING_ZIP = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_COUNTRY) then
      EchoPaymentGatewayData_jset_BILLING_COUNTRY = .true.
      EchoPaymentGatewayData_jcell_BILLING_COUNTRY = 'billing_country'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_COUNTRY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_COUNTRY = .true.
    EchoPaymentGatewayData_jcell_BILLING_COUNTRY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_PHONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_PHONE) then
      EchoPaymentGatewayData_jset_BILLING_PHONE = .true.
      EchoPaymentGatewayData_jcell_BILLING_PHONE = 'billing_phone'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_PHONE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_PHONE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_PHONE = .true.
    EchoPaymentGatewayData_jcell_BILLING_PHONE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_FAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_FAX) then
      EchoPaymentGatewayData_jset_BILLING_FAX = .true.
      EchoPaymentGatewayData_jcell_BILLING_FAX = 'billing_fax'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_FAX
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_FAX(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_FAX = .true.
    EchoPaymentGatewayData_jcell_BILLING_FAX = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_BILLING_EMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_BILLING_EMAIL) then
      EchoPaymentGatewayData_jset_BILLING_EMAIL = .true.
      EchoPaymentGatewayData_jcell_BILLING_EMAIL = 'billing_email'
    end if
    jresult = EchoPaymentGatewayData_jcell_BILLING_EMAIL
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_BILLING_EMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_BILLING_EMAIL = .true.
    EchoPaymentGatewayData_jcell_BILLING_EMAIL = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_CC_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_CC_NUMBER) then
      EchoPaymentGatewayData_jset_CC_NUMBER = .true.
      EchoPaymentGatewayData_jcell_CC_NUMBER = 'cc_number'
    end if
    jresult = EchoPaymentGatewayData_jcell_CC_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_CC_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_CC_NUMBER = .true.
    EchoPaymentGatewayData_jcell_CC_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_CCEXP_MONTH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_CCEXP_MONTH) then
      EchoPaymentGatewayData_jset_CCEXP_MONTH = .true.
      EchoPaymentGatewayData_jcell_CCEXP_MONTH = 'ccexp_month'
    end if
    jresult = EchoPaymentGatewayData_jcell_CCEXP_MONTH
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_CCEXP_MONTH(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_CCEXP_MONTH = .true.
    EchoPaymentGatewayData_jcell_CCEXP_MONTH = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_CCEXP_YEAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_CCEXP_YEAR) then
      EchoPaymentGatewayData_jset_CCEXP_YEAR = .true.
      EchoPaymentGatewayData_jcell_CCEXP_YEAR = 'ccexp_year'
    end if
    jresult = EchoPaymentGatewayData_jcell_CCEXP_YEAR
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_CCEXP_YEAR(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_CCEXP_YEAR = .true.
    EchoPaymentGatewayData_jcell_CCEXP_YEAR = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_CNP_RECURRING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_CNP_RECURRING) then
      EchoPaymentGatewayData_jset_CNP_RECURRING = .true.
      EchoPaymentGatewayData_jcell_CNP_RECURRING = 'cnp_recurring'
    end if
    jresult = EchoPaymentGatewayData_jcell_CNP_RECURRING
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_CNP_RECURRING(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_CNP_RECURRING = .true.
    EchoPaymentGatewayData_jcell_CNP_RECURRING = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_cnp_security() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_cnp_security) then
      EchoPaymentGatewayData_jset_cnp_security = .true.
      EchoPaymentGatewayData_jcell_cnp_security = 'cnp_security'
    end if
    jresult = EchoPaymentGatewayData_jcell_cnp_security
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_cnp_security(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_cnp_security = .true.
    EchoPaymentGatewayData_jcell_cnp_security = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_COUNTER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_COUNTER) then
      EchoPaymentGatewayData_jset_COUNTER = .true.
      EchoPaymentGatewayData_jcell_COUNTER = 'counter'
    end if
    jresult = EchoPaymentGatewayData_jcell_COUNTER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_COUNTER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_COUNTER = .true.
    EchoPaymentGatewayData_jcell_COUNTER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_DEBUG() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_DEBUG) then
      EchoPaymentGatewayData_jset_DEBUG = .true.
      EchoPaymentGatewayData_jcell_DEBUG = 'debug'
    end if
    jresult = EchoPaymentGatewayData_jcell_DEBUG
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_DEBUG(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_DEBUG = .true.
    EchoPaymentGatewayData_jcell_DEBUG = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ACCOUNT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ACCOUNT) then
      EchoPaymentGatewayData_jset_EC_ACCOUNT = .true.
      EchoPaymentGatewayData_jcell_EC_ACCOUNT = 'ec_account'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ACCOUNT
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ACCOUNT(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ACCOUNT = .true.
    EchoPaymentGatewayData_jcell_EC_ACCOUNT = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ACCOUNT_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ACCOUNT_TYPE) then
      EchoPaymentGatewayData_jset_EC_ACCOUNT_TYPE = .true.
      EchoPaymentGatewayData_jcell_EC_ACCOUNT_TYPE = 'ec_account_type'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ACCOUNT_TYPE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ACCOUNT_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ACCOUNT_TYPE = .true.
    EchoPaymentGatewayData_jcell_EC_ACCOUNT_TYPE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ADDRESS1() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ADDRESS1) then
      EchoPaymentGatewayData_jset_EC_ADDRESS1 = .true.
      EchoPaymentGatewayData_jcell_EC_ADDRESS1 = 'ec_address1'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ADDRESS1
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ADDRESS1(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ADDRESS1 = .true.
    EchoPaymentGatewayData_jcell_EC_ADDRESS1 = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ADDRESS2() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ADDRESS2) then
      EchoPaymentGatewayData_jset_EC_ADDRESS2 = .true.
      EchoPaymentGatewayData_jcell_EC_ADDRESS2 = 'ec_address2'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ADDRESS2
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ADDRESS2(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ADDRESS2 = .true.
    EchoPaymentGatewayData_jcell_EC_ADDRESS2 = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_BANK_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_BANK_NAME) then
      EchoPaymentGatewayData_jset_EC_BANK_NAME = .true.
      EchoPaymentGatewayData_jcell_EC_BANK_NAME = 'ec_bank_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_BANK_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_BANK_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_BANK_NAME = .true.
    EchoPaymentGatewayData_jcell_EC_BANK_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_CITY) then
      EchoPaymentGatewayData_jset_EC_CITY = .true.
      EchoPaymentGatewayData_jcell_EC_CITY = 'ec_city'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_CITY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_CITY = .true.
    EchoPaymentGatewayData_jcell_EC_CITY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_EMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_EMAIL) then
      EchoPaymentGatewayData_jset_EC_EMAIL = .true.
      EchoPaymentGatewayData_jcell_EC_EMAIL = 'ec_email'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_EMAIL
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_EMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_EMAIL = .true.
    EchoPaymentGatewayData_jcell_EC_EMAIL = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_FIRST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_FIRST_NAME) then
      EchoPaymentGatewayData_jset_EC_FIRST_NAME = .true.
      EchoPaymentGatewayData_jcell_EC_FIRST_NAME = 'ec_first_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_FIRST_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_FIRST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_FIRST_NAME = .true.
    EchoPaymentGatewayData_jcell_EC_FIRST_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_COUNTRY) then
      EchoPaymentGatewayData_jset_EC_ID_COUNTRY = .true.
      EchoPaymentGatewayData_jcell_EC_ID_COUNTRY = 'ec_id_country'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_COUNTRY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_COUNTRY = .true.
    EchoPaymentGatewayData_jcell_EC_ID_COUNTRY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_EXP_MM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_EXP_MM) then
      EchoPaymentGatewayData_jset_EC_ID_EXP_MM = .true.
      EchoPaymentGatewayData_jcell_EC_ID_EXP_MM = 'ec_id_exp_mm'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_EXP_MM
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_EXP_MM(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_EXP_MM = .true.
    EchoPaymentGatewayData_jcell_EC_ID_EXP_MM = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_EXP_DD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_EXP_DD) then
      EchoPaymentGatewayData_jset_EC_ID_EXP_DD = .true.
      EchoPaymentGatewayData_jcell_EC_ID_EXP_DD = 'ec_id_exp_dd'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_EXP_DD
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_EXP_DD(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_EXP_DD = .true.
    EchoPaymentGatewayData_jcell_EC_ID_EXP_DD = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_EXP_YY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_EXP_YY) then
      EchoPaymentGatewayData_jset_EC_ID_EXP_YY = .true.
      EchoPaymentGatewayData_jcell_EC_ID_EXP_YY = 'ec_id_exp_yy'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_EXP_YY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_EXP_YY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_EXP_YY = .true.
    EchoPaymentGatewayData_jcell_EC_ID_EXP_YY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_NUMBER) then
      EchoPaymentGatewayData_jset_EC_ID_NUMBER = .true.
      EchoPaymentGatewayData_jcell_EC_ID_NUMBER = 'ec_id_number'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_NUMBER = .true.
    EchoPaymentGatewayData_jcell_EC_ID_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_STATE) then
      EchoPaymentGatewayData_jset_EC_ID_STATE = .true.
      EchoPaymentGatewayData_jcell_EC_ID_STATE = 'ec_id_state'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_STATE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_STATE = .true.
    EchoPaymentGatewayData_jcell_EC_ID_STATE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ID_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ID_TYPE) then
      EchoPaymentGatewayData_jset_EC_ID_TYPE = .true.
      EchoPaymentGatewayData_jcell_EC_ID_TYPE = 'ec_id_type'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ID_TYPE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ID_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ID_TYPE = .true.
    EchoPaymentGatewayData_jcell_EC_ID_TYPE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_LAST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_LAST_NAME) then
      EchoPaymentGatewayData_jset_EC_LAST_NAME = .true.
      EchoPaymentGatewayData_jcell_EC_LAST_NAME = 'ec_last_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_LAST_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_LAST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_LAST_NAME = .true.
    EchoPaymentGatewayData_jcell_EC_LAST_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_BUSINESS_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_BUSINESS_NAME) then
      EchoPaymentGatewayData_jset_EC_BUSINESS_NAME = .true.
      EchoPaymentGatewayData_jcell_EC_BUSINESS_NAME = 'ec_BUSINESS_NAME'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_BUSINESS_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_BUSINESS_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_BUSINESS_NAME = .true.
    EchoPaymentGatewayData_jcell_EC_BUSINESS_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_LICENSE_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_LICENSE_NUMBER) then
      EchoPaymentGatewayData_jset_EC_LICENSE_NUMBER = .true.
      EchoPaymentGatewayData_jcell_EC_LICENSE_NUMBER = 'ec_LICENSE_NUMBER'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_LICENSE_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_LICENSE_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_LICENSE_NUMBER = .true.
    EchoPaymentGatewayData_jcell_EC_LICENSE_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_LICENSE_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_LICENSE_STATE) then
      EchoPaymentGatewayData_jset_EC_LICENSE_STATE = .true.
      EchoPaymentGatewayData_jcell_EC_LICENSE_STATE = 'ec_LICENSE_STATE'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_LICENSE_STATE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_LICENSE_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_LICENSE_STATE = .true.
    EchoPaymentGatewayData_jcell_EC_LICENSE_STATE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_MERCHANT_REF() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_MERCHANT_REF) then
      EchoPaymentGatewayData_jset_EC_MERCHANT_REF = .true.
      EchoPaymentGatewayData_jcell_EC_MERCHANT_REF = 'ec_MERCHANT_REF'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_MERCHANT_REF
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_MERCHANT_REF(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_MERCHANT_REF = .true.
    EchoPaymentGatewayData_jcell_EC_MERCHANT_REF = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_NBDS_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_NBDS_CODE) then
      EchoPaymentGatewayData_jset_EC_NBDS_CODE = .true.
      EchoPaymentGatewayData_jcell_EC_NBDS_CODE = 'ec_NBDS_CODE'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_NBDS_CODE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_NBDS_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_NBDS_CODE = .true.
    EchoPaymentGatewayData_jcell_EC_NBDS_CODE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_OTHER_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_OTHER_NAME) then
      EchoPaymentGatewayData_jset_EC_OTHER_NAME = .true.
      EchoPaymentGatewayData_jcell_EC_OTHER_NAME = 'ec_other_name'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_OTHER_NAME
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_OTHER_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_OTHER_NAME = .true.
    EchoPaymentGatewayData_jcell_EC_OTHER_NAME = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_PAYEE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_PAYEE) then
      EchoPaymentGatewayData_jset_EC_PAYEE = .true.
      EchoPaymentGatewayData_jcell_EC_PAYEE = 'ec_payee'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_PAYEE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_PAYEE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_PAYEE = .true.
    EchoPaymentGatewayData_jcell_EC_PAYEE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_PAYMENT_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_PAYMENT_TYPE) then
      EchoPaymentGatewayData_jset_EC_PAYMENT_TYPE = .true.
      EchoPaymentGatewayData_jcell_EC_PAYMENT_TYPE = 'ec_payment_type'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_PAYMENT_TYPE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_PAYMENT_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_PAYMENT_TYPE = .true.
    EchoPaymentGatewayData_jcell_EC_PAYMENT_TYPE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_RT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_RT) then
      EchoPaymentGatewayData_jset_EC_RT = .true.
      EchoPaymentGatewayData_jcell_EC_RT = 'ec_rt'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_RT
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_RT(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_RT = .true.
    EchoPaymentGatewayData_jcell_EC_RT = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_SERIAL_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_SERIAL_NUMBER) then
      EchoPaymentGatewayData_jset_EC_SERIAL_NUMBER = .true.
      EchoPaymentGatewayData_jcell_EC_SERIAL_NUMBER = 'ec_serial_number'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_SERIAL_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_SERIAL_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_SERIAL_NUMBER = .true.
    EchoPaymentGatewayData_jcell_EC_SERIAL_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_STATE) then
      EchoPaymentGatewayData_jset_EC_STATE = .true.
      EchoPaymentGatewayData_jcell_EC_STATE = 'ec_state'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_STATE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_STATE = .true.
    EchoPaymentGatewayData_jcell_EC_STATE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_TRANSACTION_DT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_TRANSACTION_DT) then
      EchoPaymentGatewayData_jset_EC_TRANSACTION_DT = .true.
      EchoPaymentGatewayData_jcell_EC_TRANSACTION_DT = 'ec_transaction_dt'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_TRANSACTION_DT
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_TRANSACTION_DT(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_TRANSACTION_DT = .true.
    EchoPaymentGatewayData_jcell_EC_TRANSACTION_DT = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_EC_ZIP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_EC_ZIP) then
      EchoPaymentGatewayData_jset_EC_ZIP = .true.
      EchoPaymentGatewayData_jcell_EC_ZIP = 'ec_zip'
    end if
    jresult = EchoPaymentGatewayData_jcell_EC_ZIP
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_EC_ZIP(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_EC_ZIP = .true.
    EchoPaymentGatewayData_jcell_EC_ZIP = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_GRAND_TOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_GRAND_TOTAL) then
      EchoPaymentGatewayData_jset_GRAND_TOTAL = .true.
      EchoPaymentGatewayData_jcell_GRAND_TOTAL = 'grand_total'
    end if
    jresult = EchoPaymentGatewayData_jcell_GRAND_TOTAL
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_GRAND_TOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_GRAND_TOTAL = .true.
    EchoPaymentGatewayData_jcell_GRAND_TOTAL = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_MERCHANT_TRACE_NBR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_MERCHANT_TRACE_NBR) then
      EchoPaymentGatewayData_jset_MERCHANT_TRACE_NBR = .true.
      EchoPaymentGatewayData_jcell_MERCHANT_TRACE_NBR = 'merchant_trace_nbr'
    end if
    jresult = EchoPaymentGatewayData_jcell_MERCHANT_TRACE_NBR
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_MERCHANT_TRACE_NBR(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_MERCHANT_TRACE_NBR = .true.
    EchoPaymentGatewayData_jcell_MERCHANT_TRACE_NBR = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORDER_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORDER_NUMBER) then
      EchoPaymentGatewayData_jset_ORDER_NUMBER = .true.
      EchoPaymentGatewayData_jcell_ORDER_NUMBER = 'order_number'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORDER_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORDER_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORDER_NUMBER = .true.
    EchoPaymentGatewayData_jcell_ORDER_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORIGINAL_AMOUNT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORIGINAL_AMOUNT) then
      EchoPaymentGatewayData_jset_ORIGINAL_AMOUNT = .true.
      EchoPaymentGatewayData_jcell_ORIGINAL_AMOUNT = 'original_amount'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORIGINAL_AMOUNT
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORIGINAL_AMOUNT(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORIGINAL_AMOUNT = .true.
    EchoPaymentGatewayData_jcell_ORIGINAL_AMOUNT = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORIGINAL_TRANDATE_MM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_MM) then
      EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_MM = .true.
      EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_MM = 'original_trandate_mm'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_MM
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORIGINAL_TRANDATE_MM(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_MM = .true.
    EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_MM = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORIGINAL_TRANDATE_DD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_DD) then
      EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_DD = .true.
      EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_DD = 'original_trandate_dd'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_DD
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORIGINAL_TRANDATE_DD(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_DD = .true.
    EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_DD = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORIGINAL_TRANDATE_YYYY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_YYYY) then
      EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_YYYY = .true.
      EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_YYYY = 'original_trandate_yyyy'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_YYYY
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORIGINAL_TRANDATE_YYYY(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORIGINAL_TRANDATE_YYYY = .true.
    EchoPaymentGatewayData_jcell_ORIGINAL_TRANDATE_YYYY = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_ORIGINAL_REFERENCE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_ORIGINAL_REFERENCE) then
      EchoPaymentGatewayData_jset_ORIGINAL_REFERENCE = .true.
      EchoPaymentGatewayData_jcell_ORIGINAL_REFERENCE = 'original_reference'
    end if
    jresult = EchoPaymentGatewayData_jcell_ORIGINAL_REFERENCE
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_ORIGINAL_REFERENCE(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_ORIGINAL_REFERENCE = .true.
    EchoPaymentGatewayData_jcell_ORIGINAL_REFERENCE = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_PRODUCT_DESCRIPTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_PRODUCT_DESCRIPTION) then
      EchoPaymentGatewayData_jset_PRODUCT_DESCRIPTION = .true.
      EchoPaymentGatewayData_jcell_PRODUCT_DESCRIPTION = 'product_description'
    end if
    jresult = EchoPaymentGatewayData_jcell_PRODUCT_DESCRIPTION
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_PRODUCT_DESCRIPTION(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_PRODUCT_DESCRIPTION = .true.
    EchoPaymentGatewayData_jcell_PRODUCT_DESCRIPTION = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_PURCHASE_ORDER_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_PURCHASE_ORDER_NUMBER) then
      EchoPaymentGatewayData_jset_PURCHASE_ORDER_NUMBER = .true.
      EchoPaymentGatewayData_jcell_PURCHASE_ORDER_NUMBER = 'purchase_order_number'
    end if
    jresult = EchoPaymentGatewayData_jcell_PURCHASE_ORDER_NUMBER
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_PURCHASE_ORDER_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_PURCHASE_ORDER_NUMBER = .true.
    EchoPaymentGatewayData_jcell_PURCHASE_ORDER_NUMBER = jvalue
  end subroutine

  function EchoPaymentGatewayData_jstatic_SALES_TAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EchoPaymentGatewayData_jset_SALES_TAX) then
      EchoPaymentGatewayData_jset_SALES_TAX = .true.
      EchoPaymentGatewayData_jcell_SALES_TAX = 'sales_tax'
    end if
    jresult = EchoPaymentGatewayData_jcell_SALES_TAX
  end function

  subroutine EchoPaymentGatewayData_jsetstatic_SALES_TAX(jvalue)
    character(len=*), intent(in) :: jvalue
    EchoPaymentGatewayData_jset_SALES_TAX = .true.
    EchoPaymentGatewayData_jcell_SALES_TAX = jvalue
  end subroutine

  recursive function EchoPaymentGatewayData_jnew_0() result(this)
    class(EchoPaymentGatewayData), pointer :: this
    allocate(this)
    this%jclass = 'EchoPaymentGatewayData'
        continue
  end function
end module EchoPaymentGatewayData_m

