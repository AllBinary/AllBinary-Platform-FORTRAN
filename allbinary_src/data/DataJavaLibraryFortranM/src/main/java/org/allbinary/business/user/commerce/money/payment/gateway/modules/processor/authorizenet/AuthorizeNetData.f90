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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
module AuthorizeNetData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AuthorizeNetData
  end type

  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_LOGIN
  logical, save :: AuthorizeNetData_jset_X_LOGIN = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TRAN_KEY
  logical, save :: AuthorizeNetData_jset_X_TRAN_KEY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_VERSION
  logical, save :: AuthorizeNetData_jset_X_VERSION = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TEST_REQUEST
  logical, save :: AuthorizeNetData_jset_X_TEST_REQUEST = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_RELAY_RESPONSE
  logical, save :: AuthorizeNetData_jset_X_RELAY_RESPONSE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_DUPLICATE_WINDOW
  logical, save :: AuthorizeNetData_jset_X_DUPLICATE_WINDOW = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_FIRST_NAME
  logical, save :: AuthorizeNetData_jset_X_FIRST_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_LAST_NAME
  logical, save :: AuthorizeNetData_jset_X_LAST_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_COMPANY
  logical, save :: AuthorizeNetData_jset_X_COMPANY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_ADDRESS
  logical, save :: AuthorizeNetData_jset_X_ADDRESS = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CITY
  logical, save :: AuthorizeNetData_jset_X_CITY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_STATE
  logical, save :: AuthorizeNetData_jset_X_STATE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_ZIP
  logical, save :: AuthorizeNetData_jset_X_ZIP = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_COUNTRY
  logical, save :: AuthorizeNetData_jset_X_COUNTRY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_PHONE
  logical, save :: AuthorizeNetData_jset_X_PHONE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_FAX
  logical, save :: AuthorizeNetData_jset_X_FAX = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CUST_ID
  logical, save :: AuthorizeNetData_jset_X_CUST_ID = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CUSTOMER_IP
  logical, save :: AuthorizeNetData_jset_X_CUSTOMER_IP = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CUSTOMER_TAX_ID
  logical, save :: AuthorizeNetData_jset_X_CUSTOMER_TAX_ID = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_EMAIL_CUSTOMER
  logical, save :: AuthorizeNetData_jset_X_EMAIL_CUSTOMER = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_EMAIL
  logical, save :: AuthorizeNetData_jset_X_EMAIL = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_EMAIL_MERCHANT
  logical, save :: AuthorizeNetData_jset_X_EMAIL_MERCHANT = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_INVOICE_NUM
  logical, save :: AuthorizeNetData_jset_X_INVOICE_NUM = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_DESCRIPTION
  logical, save :: AuthorizeNetData_jset_X_DESCRIPTION = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_FIRST_NAME
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_FIRST_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_LAST_NAME
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_LAST_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_COMPANY
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_COMPANY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_ADDRESS
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_ADDRESS = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_CITY
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_CITY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_STATE
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_STATE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_ZIP
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_ZIP = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_SHIP_TO_COUNTRY
  logical, save :: AuthorizeNetData_jset_X_SHIP_TO_COUNTRY = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_AMOUNT
  logical, save :: AuthorizeNetData_jset_X_AMOUNT = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CURRENCY_CODE
  logical, save :: AuthorizeNetData_jset_X_CURRENCY_CODE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_METHOD
  logical, save :: AuthorizeNetData_jset_X_METHOD = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TYPE
  logical, save :: AuthorizeNetData_jset_X_TYPE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_RECURRING_BILLING
  logical, save :: AuthorizeNetData_jset_X_RECURRING_BILLING = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_BANK_ABA_CODE
  logical, save :: AuthorizeNetData_jset_X_BANK_ABA_CODE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_BANK_ACCT_NUM
  logical, save :: AuthorizeNetData_jset_X_BANK_ACCT_NUM = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_BANK_ACCT_TYPE
  logical, save :: AuthorizeNetData_jset_X_BANK_ACCT_TYPE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_BANK_NAME
  logical, save :: AuthorizeNetData_jset_X_BANK_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_BANK_ACCT_NAME
  logical, save :: AuthorizeNetData_jset_X_BANK_ACCT_NAME = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_ECHECK_TYPE
  logical, save :: AuthorizeNetData_jset_X_ECHECK_TYPE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CARD_NUM
  logical, save :: AuthorizeNetData_jset_X_CARD_NUM = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_EXP_DATE
  logical, save :: AuthorizeNetData_jset_X_EXP_DATE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_CARD_CODE
  logical, save :: AuthorizeNetData_jset_X_CARD_CODE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TRANS_ID
  logical, save :: AuthorizeNetData_jset_X_TRANS_ID = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_AUTH_CODE
  logical, save :: AuthorizeNetData_jset_X_AUTH_CODE = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_PO_NUM
  logical, save :: AuthorizeNetData_jset_X_PO_NUM = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TAX
  logical, save :: AuthorizeNetData_jset_X_TAX = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_TAX_EXEMPT
  logical, save :: AuthorizeNetData_jset_X_TAX_EXEMPT = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_FREIGHT
  logical, save :: AuthorizeNetData_jset_X_FREIGHT = .false.
  character(len=:), allocatable, save :: AuthorizeNetData_jcell_X_DUTY
  logical, save :: AuthorizeNetData_jset_X_DUTY = .false.

contains

  function AuthorizeNetData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthorizeNetData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthorizeNetData)
      jresult => object
    end select
  end function

  function AuthorizeNetData_jstatic_X_LOGIN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_LOGIN) then
      AuthorizeNetData_jset_X_LOGIN = .true.
      AuthorizeNetData_jcell_X_LOGIN = 'x_login'
    end if
    jresult = AuthorizeNetData_jcell_X_LOGIN
  end function

  subroutine AuthorizeNetData_jsetstatic_X_LOGIN(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_LOGIN = .true.
    AuthorizeNetData_jcell_X_LOGIN = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TRAN_KEY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TRAN_KEY) then
      AuthorizeNetData_jset_X_TRAN_KEY = .true.
      AuthorizeNetData_jcell_X_TRAN_KEY = 'x_tran_key'
    end if
    jresult = AuthorizeNetData_jcell_X_TRAN_KEY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TRAN_KEY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TRAN_KEY = .true.
    AuthorizeNetData_jcell_X_TRAN_KEY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_VERSION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_VERSION) then
      AuthorizeNetData_jset_X_VERSION = .true.
      AuthorizeNetData_jcell_X_VERSION = 'x_version'
    end if
    jresult = AuthorizeNetData_jcell_X_VERSION
  end function

  subroutine AuthorizeNetData_jsetstatic_X_VERSION(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_VERSION = .true.
    AuthorizeNetData_jcell_X_VERSION = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TEST_REQUEST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TEST_REQUEST) then
      AuthorizeNetData_jset_X_TEST_REQUEST = .true.
      AuthorizeNetData_jcell_X_TEST_REQUEST = 'x_test_request'
    end if
    jresult = AuthorizeNetData_jcell_X_TEST_REQUEST
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TEST_REQUEST(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TEST_REQUEST = .true.
    AuthorizeNetData_jcell_X_TEST_REQUEST = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_RELAY_RESPONSE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_RELAY_RESPONSE) then
      AuthorizeNetData_jset_X_RELAY_RESPONSE = .true.
      AuthorizeNetData_jcell_X_RELAY_RESPONSE = 'x_relay_response'
    end if
    jresult = AuthorizeNetData_jcell_X_RELAY_RESPONSE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_RELAY_RESPONSE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_RELAY_RESPONSE = .true.
    AuthorizeNetData_jcell_X_RELAY_RESPONSE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_DUPLICATE_WINDOW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_DUPLICATE_WINDOW) then
      AuthorizeNetData_jset_X_DUPLICATE_WINDOW = .true.
      AuthorizeNetData_jcell_X_DUPLICATE_WINDOW = 'x_duplicate_window'
    end if
    jresult = AuthorizeNetData_jcell_X_DUPLICATE_WINDOW
  end function

  subroutine AuthorizeNetData_jsetstatic_X_DUPLICATE_WINDOW(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_DUPLICATE_WINDOW = .true.
    AuthorizeNetData_jcell_X_DUPLICATE_WINDOW = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_FIRST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_FIRST_NAME) then
      AuthorizeNetData_jset_X_FIRST_NAME = .true.
      AuthorizeNetData_jcell_X_FIRST_NAME = 'x_first_name'
    end if
    jresult = AuthorizeNetData_jcell_X_FIRST_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_FIRST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_FIRST_NAME = .true.
    AuthorizeNetData_jcell_X_FIRST_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_LAST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_LAST_NAME) then
      AuthorizeNetData_jset_X_LAST_NAME = .true.
      AuthorizeNetData_jcell_X_LAST_NAME = 'x_last_name'
    end if
    jresult = AuthorizeNetData_jcell_X_LAST_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_LAST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_LAST_NAME = .true.
    AuthorizeNetData_jcell_X_LAST_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_COMPANY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_COMPANY) then
      AuthorizeNetData_jset_X_COMPANY = .true.
      AuthorizeNetData_jcell_X_COMPANY = 'x_company'
    end if
    jresult = AuthorizeNetData_jcell_X_COMPANY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_COMPANY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_COMPANY = .true.
    AuthorizeNetData_jcell_X_COMPANY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_ADDRESS) then
      AuthorizeNetData_jset_X_ADDRESS = .true.
      AuthorizeNetData_jcell_X_ADDRESS = 'x_address'
    end if
    jresult = AuthorizeNetData_jcell_X_ADDRESS
  end function

  subroutine AuthorizeNetData_jsetstatic_X_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_ADDRESS = .true.
    AuthorizeNetData_jcell_X_ADDRESS = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CITY) then
      AuthorizeNetData_jset_X_CITY = .true.
      AuthorizeNetData_jcell_X_CITY = 'x_city'
    end if
    jresult = AuthorizeNetData_jcell_X_CITY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CITY = .true.
    AuthorizeNetData_jcell_X_CITY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_STATE) then
      AuthorizeNetData_jset_X_STATE = .true.
      AuthorizeNetData_jcell_X_STATE = 'x_state'
    end if
    jresult = AuthorizeNetData_jcell_X_STATE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_STATE = .true.
    AuthorizeNetData_jcell_X_STATE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_ZIP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_ZIP) then
      AuthorizeNetData_jset_X_ZIP = .true.
      AuthorizeNetData_jcell_X_ZIP = 'x_zip'
    end if
    jresult = AuthorizeNetData_jcell_X_ZIP
  end function

  subroutine AuthorizeNetData_jsetstatic_X_ZIP(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_ZIP = .true.
    AuthorizeNetData_jcell_X_ZIP = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_COUNTRY) then
      AuthorizeNetData_jset_X_COUNTRY = .true.
      AuthorizeNetData_jcell_X_COUNTRY = 'x_country'
    end if
    jresult = AuthorizeNetData_jcell_X_COUNTRY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_COUNTRY = .true.
    AuthorizeNetData_jcell_X_COUNTRY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_PHONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_PHONE) then
      AuthorizeNetData_jset_X_PHONE = .true.
      AuthorizeNetData_jcell_X_PHONE = 'x_phone'
    end if
    jresult = AuthorizeNetData_jcell_X_PHONE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_PHONE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_PHONE = .true.
    AuthorizeNetData_jcell_X_PHONE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_FAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_FAX) then
      AuthorizeNetData_jset_X_FAX = .true.
      AuthorizeNetData_jcell_X_FAX = 'x_fax'
    end if
    jresult = AuthorizeNetData_jcell_X_FAX
  end function

  subroutine AuthorizeNetData_jsetstatic_X_FAX(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_FAX = .true.
    AuthorizeNetData_jcell_X_FAX = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CUST_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CUST_ID) then
      AuthorizeNetData_jset_X_CUST_ID = .true.
      AuthorizeNetData_jcell_X_CUST_ID = 'x_cust_id'
    end if
    jresult = AuthorizeNetData_jcell_X_CUST_ID
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CUST_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CUST_ID = .true.
    AuthorizeNetData_jcell_X_CUST_ID = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CUSTOMER_IP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CUSTOMER_IP) then
      AuthorizeNetData_jset_X_CUSTOMER_IP = .true.
      AuthorizeNetData_jcell_X_CUSTOMER_IP = 'x_customer_ip'
    end if
    jresult = AuthorizeNetData_jcell_X_CUSTOMER_IP
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CUSTOMER_IP(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CUSTOMER_IP = .true.
    AuthorizeNetData_jcell_X_CUSTOMER_IP = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CUSTOMER_TAX_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CUSTOMER_TAX_ID) then
      AuthorizeNetData_jset_X_CUSTOMER_TAX_ID = .true.
      AuthorizeNetData_jcell_X_CUSTOMER_TAX_ID = 'x_customer_tax_id'
    end if
    jresult = AuthorizeNetData_jcell_X_CUSTOMER_TAX_ID
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CUSTOMER_TAX_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CUSTOMER_TAX_ID = .true.
    AuthorizeNetData_jcell_X_CUSTOMER_TAX_ID = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_EMAIL_CUSTOMER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_EMAIL_CUSTOMER) then
      AuthorizeNetData_jset_X_EMAIL_CUSTOMER = .true.
      AuthorizeNetData_jcell_X_EMAIL_CUSTOMER = 'x_email_customer'
    end if
    jresult = AuthorizeNetData_jcell_X_EMAIL_CUSTOMER
  end function

  subroutine AuthorizeNetData_jsetstatic_X_EMAIL_CUSTOMER(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_EMAIL_CUSTOMER = .true.
    AuthorizeNetData_jcell_X_EMAIL_CUSTOMER = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_EMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_EMAIL) then
      AuthorizeNetData_jset_X_EMAIL = .true.
      AuthorizeNetData_jcell_X_EMAIL = 'x_email'
    end if
    jresult = AuthorizeNetData_jcell_X_EMAIL
  end function

  subroutine AuthorizeNetData_jsetstatic_X_EMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_EMAIL = .true.
    AuthorizeNetData_jcell_X_EMAIL = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_EMAIL_MERCHANT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_EMAIL_MERCHANT) then
      AuthorizeNetData_jset_X_EMAIL_MERCHANT = .true.
      AuthorizeNetData_jcell_X_EMAIL_MERCHANT = 'x_email_merchant'
    end if
    jresult = AuthorizeNetData_jcell_X_EMAIL_MERCHANT
  end function

  subroutine AuthorizeNetData_jsetstatic_X_EMAIL_MERCHANT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_EMAIL_MERCHANT = .true.
    AuthorizeNetData_jcell_X_EMAIL_MERCHANT = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_INVOICE_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_INVOICE_NUM) then
      AuthorizeNetData_jset_X_INVOICE_NUM = .true.
      AuthorizeNetData_jcell_X_INVOICE_NUM = 'x_invoice_num'
    end if
    jresult = AuthorizeNetData_jcell_X_INVOICE_NUM
  end function

  subroutine AuthorizeNetData_jsetstatic_X_INVOICE_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_INVOICE_NUM = .true.
    AuthorizeNetData_jcell_X_INVOICE_NUM = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_DESCRIPTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_DESCRIPTION) then
      AuthorizeNetData_jset_X_DESCRIPTION = .true.
      AuthorizeNetData_jcell_X_DESCRIPTION = 'x_description'
    end if
    jresult = AuthorizeNetData_jcell_X_DESCRIPTION
  end function

  subroutine AuthorizeNetData_jsetstatic_X_DESCRIPTION(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_DESCRIPTION = .true.
    AuthorizeNetData_jcell_X_DESCRIPTION = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_FIRST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_FIRST_NAME) then
      AuthorizeNetData_jset_X_SHIP_TO_FIRST_NAME = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_FIRST_NAME = 'x_ship_to_first_name'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_FIRST_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_FIRST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_FIRST_NAME = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_FIRST_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_LAST_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_LAST_NAME) then
      AuthorizeNetData_jset_X_SHIP_TO_LAST_NAME = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_LAST_NAME = 'x_ship_to_last_name'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_LAST_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_LAST_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_LAST_NAME = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_LAST_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_COMPANY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_COMPANY) then
      AuthorizeNetData_jset_X_SHIP_TO_COMPANY = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_COMPANY = 'x_ship_to_company'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_COMPANY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_COMPANY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_COMPANY = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_COMPANY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_ADDRESS) then
      AuthorizeNetData_jset_X_SHIP_TO_ADDRESS = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_ADDRESS = 'x_ship_to_address'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_ADDRESS
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_ADDRESS = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_ADDRESS = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_CITY) then
      AuthorizeNetData_jset_X_SHIP_TO_CITY = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_CITY = 'x_ship_to_city'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_CITY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_CITY = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_CITY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_STATE) then
      AuthorizeNetData_jset_X_SHIP_TO_STATE = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_STATE = 'x_ship_to_state'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_STATE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_STATE = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_STATE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_ZIP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_ZIP) then
      AuthorizeNetData_jset_X_SHIP_TO_ZIP = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_ZIP = 'x_ship_to_zip'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_ZIP
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_ZIP(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_ZIP = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_ZIP = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_SHIP_TO_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_SHIP_TO_COUNTRY) then
      AuthorizeNetData_jset_X_SHIP_TO_COUNTRY = .true.
      AuthorizeNetData_jcell_X_SHIP_TO_COUNTRY = 'x_ship_to_country'
    end if
    jresult = AuthorizeNetData_jcell_X_SHIP_TO_COUNTRY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_SHIP_TO_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_SHIP_TO_COUNTRY = .true.
    AuthorizeNetData_jcell_X_SHIP_TO_COUNTRY = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_AMOUNT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_AMOUNT) then
      AuthorizeNetData_jset_X_AMOUNT = .true.
      AuthorizeNetData_jcell_X_AMOUNT = 'x_amount'
    end if
    jresult = AuthorizeNetData_jcell_X_AMOUNT
  end function

  subroutine AuthorizeNetData_jsetstatic_X_AMOUNT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_AMOUNT = .true.
    AuthorizeNetData_jcell_X_AMOUNT = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CURRENCY_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CURRENCY_CODE) then
      AuthorizeNetData_jset_X_CURRENCY_CODE = .true.
      AuthorizeNetData_jcell_X_CURRENCY_CODE = 'x_currency_code'
    end if
    jresult = AuthorizeNetData_jcell_X_CURRENCY_CODE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CURRENCY_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CURRENCY_CODE = .true.
    AuthorizeNetData_jcell_X_CURRENCY_CODE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_METHOD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_METHOD) then
      AuthorizeNetData_jset_X_METHOD = .true.
      AuthorizeNetData_jcell_X_METHOD = 'x_method'
    end if
    jresult = AuthorizeNetData_jcell_X_METHOD
  end function

  subroutine AuthorizeNetData_jsetstatic_X_METHOD(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_METHOD = .true.
    AuthorizeNetData_jcell_X_METHOD = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TYPE) then
      AuthorizeNetData_jset_X_TYPE = .true.
      AuthorizeNetData_jcell_X_TYPE = 'x_type'
    end if
    jresult = AuthorizeNetData_jcell_X_TYPE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TYPE = .true.
    AuthorizeNetData_jcell_X_TYPE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_RECURRING_BILLING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_RECURRING_BILLING) then
      AuthorizeNetData_jset_X_RECURRING_BILLING = .true.
      AuthorizeNetData_jcell_X_RECURRING_BILLING = 'x_recurring_billing'
    end if
    jresult = AuthorizeNetData_jcell_X_RECURRING_BILLING
  end function

  subroutine AuthorizeNetData_jsetstatic_X_RECURRING_BILLING(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_RECURRING_BILLING = .true.
    AuthorizeNetData_jcell_X_RECURRING_BILLING = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_BANK_ABA_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_BANK_ABA_CODE) then
      AuthorizeNetData_jset_X_BANK_ABA_CODE = .true.
      AuthorizeNetData_jcell_X_BANK_ABA_CODE = 'x_bank_aba_code'
    end if
    jresult = AuthorizeNetData_jcell_X_BANK_ABA_CODE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_BANK_ABA_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_BANK_ABA_CODE = .true.
    AuthorizeNetData_jcell_X_BANK_ABA_CODE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_BANK_ACCT_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_BANK_ACCT_NUM) then
      AuthorizeNetData_jset_X_BANK_ACCT_NUM = .true.
      AuthorizeNetData_jcell_X_BANK_ACCT_NUM = 'x_bank_acct_num'
    end if
    jresult = AuthorizeNetData_jcell_X_BANK_ACCT_NUM
  end function

  subroutine AuthorizeNetData_jsetstatic_X_BANK_ACCT_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_BANK_ACCT_NUM = .true.
    AuthorizeNetData_jcell_X_BANK_ACCT_NUM = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_BANK_ACCT_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_BANK_ACCT_TYPE) then
      AuthorizeNetData_jset_X_BANK_ACCT_TYPE = .true.
      AuthorizeNetData_jcell_X_BANK_ACCT_TYPE = 'x_bank_acct_type'
    end if
    jresult = AuthorizeNetData_jcell_X_BANK_ACCT_TYPE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_BANK_ACCT_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_BANK_ACCT_TYPE = .true.
    AuthorizeNetData_jcell_X_BANK_ACCT_TYPE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_BANK_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_BANK_NAME) then
      AuthorizeNetData_jset_X_BANK_NAME = .true.
      AuthorizeNetData_jcell_X_BANK_NAME = 'x_bank_name'
    end if
    jresult = AuthorizeNetData_jcell_X_BANK_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_BANK_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_BANK_NAME = .true.
    AuthorizeNetData_jcell_X_BANK_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_BANK_ACCT_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_BANK_ACCT_NAME) then
      AuthorizeNetData_jset_X_BANK_ACCT_NAME = .true.
      AuthorizeNetData_jcell_X_BANK_ACCT_NAME = 'x_bank_acct_name'
    end if
    jresult = AuthorizeNetData_jcell_X_BANK_ACCT_NAME
  end function

  subroutine AuthorizeNetData_jsetstatic_X_BANK_ACCT_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_BANK_ACCT_NAME = .true.
    AuthorizeNetData_jcell_X_BANK_ACCT_NAME = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_ECHECK_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_ECHECK_TYPE) then
      AuthorizeNetData_jset_X_ECHECK_TYPE = .true.
      AuthorizeNetData_jcell_X_ECHECK_TYPE = 'x_echeck_type'
    end if
    jresult = AuthorizeNetData_jcell_X_ECHECK_TYPE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_ECHECK_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_ECHECK_TYPE = .true.
    AuthorizeNetData_jcell_X_ECHECK_TYPE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CARD_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CARD_NUM) then
      AuthorizeNetData_jset_X_CARD_NUM = .true.
      AuthorizeNetData_jcell_X_CARD_NUM = 'x_card_num'
    end if
    jresult = AuthorizeNetData_jcell_X_CARD_NUM
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CARD_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CARD_NUM = .true.
    AuthorizeNetData_jcell_X_CARD_NUM = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_EXP_DATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_EXP_DATE) then
      AuthorizeNetData_jset_X_EXP_DATE = .true.
      AuthorizeNetData_jcell_X_EXP_DATE = 'x_exp_date'
    end if
    jresult = AuthorizeNetData_jcell_X_EXP_DATE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_EXP_DATE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_EXP_DATE = .true.
    AuthorizeNetData_jcell_X_EXP_DATE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_CARD_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_CARD_CODE) then
      AuthorizeNetData_jset_X_CARD_CODE = .true.
      AuthorizeNetData_jcell_X_CARD_CODE = 'x_card_code'
    end if
    jresult = AuthorizeNetData_jcell_X_CARD_CODE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_CARD_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_CARD_CODE = .true.
    AuthorizeNetData_jcell_X_CARD_CODE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TRANS_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TRANS_ID) then
      AuthorizeNetData_jset_X_TRANS_ID = .true.
      AuthorizeNetData_jcell_X_TRANS_ID = 'x_trans_id'
    end if
    jresult = AuthorizeNetData_jcell_X_TRANS_ID
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TRANS_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TRANS_ID = .true.
    AuthorizeNetData_jcell_X_TRANS_ID = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_AUTH_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_AUTH_CODE) then
      AuthorizeNetData_jset_X_AUTH_CODE = .true.
      AuthorizeNetData_jcell_X_AUTH_CODE = 'x_auth_code'
    end if
    jresult = AuthorizeNetData_jcell_X_AUTH_CODE
  end function

  subroutine AuthorizeNetData_jsetstatic_X_AUTH_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_AUTH_CODE = .true.
    AuthorizeNetData_jcell_X_AUTH_CODE = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_PO_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_PO_NUM) then
      AuthorizeNetData_jset_X_PO_NUM = .true.
      AuthorizeNetData_jcell_X_PO_NUM = 'x_po_num'
    end if
    jresult = AuthorizeNetData_jcell_X_PO_NUM
  end function

  subroutine AuthorizeNetData_jsetstatic_X_PO_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_PO_NUM = .true.
    AuthorizeNetData_jcell_X_PO_NUM = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TAX) then
      AuthorizeNetData_jset_X_TAX = .true.
      AuthorizeNetData_jcell_X_TAX = 'x_tax'
    end if
    jresult = AuthorizeNetData_jcell_X_TAX
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TAX(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TAX = .true.
    AuthorizeNetData_jcell_X_TAX = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_TAX_EXEMPT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_TAX_EXEMPT) then
      AuthorizeNetData_jset_X_TAX_EXEMPT = .true.
      AuthorizeNetData_jcell_X_TAX_EXEMPT = 'x_tax_exempt'
    end if
    jresult = AuthorizeNetData_jcell_X_TAX_EXEMPT
  end function

  subroutine AuthorizeNetData_jsetstatic_X_TAX_EXEMPT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_TAX_EXEMPT = .true.
    AuthorizeNetData_jcell_X_TAX_EXEMPT = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_FREIGHT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_FREIGHT) then
      AuthorizeNetData_jset_X_FREIGHT = .true.
      AuthorizeNetData_jcell_X_FREIGHT = 'x_freight'
    end if
    jresult = AuthorizeNetData_jcell_X_FREIGHT
  end function

  subroutine AuthorizeNetData_jsetstatic_X_FREIGHT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_FREIGHT = .true.
    AuthorizeNetData_jcell_X_FREIGHT = jvalue
  end subroutine

  function AuthorizeNetData_jstatic_X_DUTY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetData_jset_X_DUTY) then
      AuthorizeNetData_jset_X_DUTY = .true.
      AuthorizeNetData_jcell_X_DUTY = 'x_duty'
    end if
    jresult = AuthorizeNetData_jcell_X_DUTY
  end function

  subroutine AuthorizeNetData_jsetstatic_X_DUTY(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetData_jset_X_DUTY = .true.
    AuthorizeNetData_jcell_X_DUTY = jvalue
  end subroutine

  recursive function AuthorizeNetData_jnew_0() result(this)
    class(AuthorizeNetData), pointer :: this
    allocate(this)
    this%jclass = 'AuthorizeNetData'
        continue
  end function
end module AuthorizeNetData_m

