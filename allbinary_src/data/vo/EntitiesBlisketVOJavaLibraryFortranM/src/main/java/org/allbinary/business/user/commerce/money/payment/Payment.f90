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
! package org.allbinary.business.user.commerce.money.payment
module Payment_m
  use JR_m
  use HashMap_m
  use EntryData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StdUtil_m
  use SuperCrypt_m
  use StringUtil_m
  use Document_m
  use Node_m
  use CreditCardType_m
  use Integer_m
  use Boolean_m
  use PaymentInterface_m
  use PaymentData_m
  use Integer_m
  implicit none

  type, extends(PaymentInterface) :: Payment
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_expiration
    character(len=:), allocatable :: f_encryption
    character(len=:), allocatable :: f_number
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_tenderType
    character(len=:), allocatable :: f_transactionType
    character(len=:), allocatable :: f_aba
    character(len=:), allocatable :: f_account
    character(len=:), allocatable :: f_accountType
    character(len=:), allocatable :: f_authorizationCode
    character(len=:), allocatable :: f_checkNumber
    character(len=:), allocatable :: f_checkType
    character(len=:), allocatable :: f_driversLicense
    character(len=:), allocatable :: f_magneticInkCheckReader
    logical :: f_isDefault = .false.
  contains
    procedure :: jm_isValid_0 => Payment_jm_isValid_0
    procedure :: jm_setTenderType_1 => Payment_jm_setTenderType_1
    procedure :: jm_setTransactionType_1 => Payment_jm_setTransactionType_1
    procedure :: jm_setAuthorizationCode_1 => Payment_jm_setAuthorizationCode_1
    procedure :: jm_setCheckType_1 => Payment_jm_setCheckType_1
    procedure :: jm_setCheckNumber_1 => Payment_jm_setCheckNumber_1
    procedure :: jm_setDriversLicense_1 => Payment_jm_setDriversLicense_1
    procedure :: jm_setMagneticInkCheckReader_1 => Payment_jm_setMagneticInkCheckReader_1
    procedure :: jm_setAba_1 => Payment_jm_setAba_1
    procedure :: jm_setAccountType_1 => Payment_jm_setAccountType_1
    procedure :: jm_setName_1 => Payment_jm_setName_1
    procedure :: jm_setType_1 => Payment_jm_setType_1
    procedure :: jm_setExpiration_1 => Payment_jm_setExpiration_1
    procedure :: jm_setNumber_1 => Payment_jm_setNumber_1
    procedure :: jm_getId_0 => Payment_jm_getId_0
    procedure :: jm_getName_0 => Payment_jm_getName_0
    procedure :: jm_getType_0 => Payment_jm_getType_0
    procedure :: jm_getExpiration_0 => Payment_jm_getExpiration_0
    procedure :: jm_getEncryption_0 => Payment_jm_getEncryption_0
    procedure :: jm_getNumber_0 => Payment_jm_getNumber_0
    procedure :: jm_getTenderType_0 => Payment_jm_getTenderType_0
    procedure :: jm_getTransactionType_0 => Payment_jm_getTransactionType_0
    procedure :: jm_getAba_0 => Payment_jm_getAba_0
    procedure :: jm_getAccount_0 => Payment_jm_getAccount_0
    procedure :: jm_getAccountType_0 => Payment_jm_getAccountType_0
    procedure :: jm_getAuthorizationCode_0 => Payment_jm_getAuthorizationCode_0
    procedure :: jm_getCheckNumber_0 => Payment_jm_getCheckNumber_0
    procedure :: jm_getCheckType_0 => Payment_jm_getCheckType_0
    procedure :: jm_getDriversLicense_0 => Payment_jm_getDriversLicense_0
    procedure :: jm_getMagneticInkCheckReader_0 => Payment_jm_getMagneticInkCheckReader_0
    procedure :: jm_getLastFour_0 => Payment_jm_getLastFour_0
    procedure :: jm_isDefault_0 => Payment_jm_isDefault_0
    procedure :: jm_toHashMap_0 => Payment_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => Payment_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => Payment_jm_toXmlDoc_0
    procedure :: jm_view_0 => Payment_jm_view_0
    procedure :: jm_toValidationInfoDoc_0 => Payment_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => Payment_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => Payment_jm_validationInfo_0
  end type

  ! Payment used as a DomNodeInterface
  type, extends(DomNodeInterface) :: Payment_jas_DomNodeInterface
    class(Payment), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => Payment_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function Payment_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Payment), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Payment)
      jresult => object
    class is (Payment_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function Payment_jas_DomNodeInterface_jnew(object) result(jresult)
    class(Payment), target :: object
    class(Payment_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Payment'
    jresult%jtarget => object
  end function

  recursive function Payment_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(Payment_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function Payment_jnew_1(j_payment) result(this)
    class(HashMap), target, optional :: j_payment
    class(Payment), pointer :: this
    character(len=:), allocatable :: j_def
    class(EntryData), pointer :: jtemp1
    class(SuperCrypt), pointer :: jtemp2
    integer(4) :: jtemp3
    class(EntryData), pointer :: jtemp4
    class(EntryData), pointer :: jtemp5
    logical :: jsc_N70206
    allocate(this)
    this%jclass = 'Payment'
    this%f_name = ''
    this%f_expiration = ''
    this%f_encryption = ''
    this%f_number = ''
    this%f_id = ''
    this%f_type = ''
    this%f_tenderType = ''
    this%f_transactionType = ''
    this%f_aba = ''
    this%f_account = ''
    this%f_accountType = ''
    this%f_authorizationCode = ''
    this%f_checkNumber = ''
    this%f_checkType = ''
    this%f_driversLicense = ''
    this%f_magneticInkCheckReader = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        this%f_name = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_NAME()))
        this%f_type = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_TYPE()))
        this%f_expiration = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_EXPIRATION()))
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_encryption = JR_toString(j_payment%jm_get_1(jtemp1%f_ENCRYPTION))
        jtemp3 = this%f_encryption
        jtemp2 => SuperCrypt_jnew_1(jtemp3%jm_intValue_0())
        this%f_number = JR_toString(jtemp2%jm_decrypt_1(JR_toString(j_payment%jm_get_1(PaymentData_jstatic_NUMBER()))))
        this%f_id = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_ID()))
        jtemp4 => EntryData_jm_getInstance_0()
        j_def = JR_toString(j_payment%jm_get_1(jtemp4%f_DEFAULT))
        jsc_N70206 = .true.
        if (jsc_N70206) then
            jtemp5 => EntryData_jm_getInstance_0()
            jsc_N70206 = (JR_compareTo(j_def, jtemp5%f_DEFAULT) == 0)
        end if
        if (jsc_N70206) then
            this%f_isDefault = .true.
        else
            this%f_isDefault = .false.
        end if
        this%f_tenderType = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_TENDERTYPE()))
        this%f_transactionType = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_TRANSACTIONTYPE()))
        this%f_aba = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_ABA()))
        this%f_account = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_ACCOUNT()))
        this%f_accountType = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_ACCOUNTTYPE()))
        this%f_authorizationCode = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_AUTHORIZATIONCODE()))
        this%f_checkNumber = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_CHECKNUMBER()))
        this%f_checkType = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_CHECKTYPE()))
        this%f_driversLicense = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_DRIVERSLICENSE()))
        this%f_magneticInkCheckReader = JR_toString(j_payment%jm_get_1(PaymentData_jstatic_MAGNETICINKCHECKREADER()))
  end function

  recursive function Payment_jnew_1b(j_request) result(this)
    class(ServletRequest), target, optional :: j_request
    class(Payment), pointer :: this
    allocate(this)
    this%jclass = 'Payment'
    this%f_name = ''
    this%f_expiration = ''
    this%f_encryption = ''
    this%f_number = ''
    this%f_id = ''
    this%f_type = ''
    this%f_tenderType = ''
    this%f_transactionType = ''
    this%f_aba = ''
    this%f_account = ''
    this%f_accountType = ''
    this%f_authorizationCode = ''
    this%f_checkNumber = ''
    this%f_checkType = ''
    this%f_driversLicense = ''
    this%f_magneticInkCheckReader = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        this%f_name = j_request%jm_getParameter_1(PaymentData_jstatic_NAME())
        this%f_type = j_request%jm_getParameter_1(PaymentData_jstatic_TYPE())
        this%f_expiration = j_request%jm_getParameter_1(PaymentData_jstatic_EXPIRATION())
        this%f_number = j_request%jm_getParameter_1(PaymentData_jstatic_NUMBER())
        this%f_tenderType = j_request%jm_getParameter_1(PaymentData_jstatic_TENDERTYPE())
        this%f_transactionType = j_request%jm_getParameter_1(PaymentData_jstatic_TRANSACTIONTYPE())
        this%f_aba = j_request%jm_getParameter_1(PaymentData_jstatic_ABA())
        this%f_account = j_request%jm_getParameter_1(PaymentData_jstatic_ACCOUNT())
        this%f_accountType = j_request%jm_getParameter_1(PaymentData_jstatic_ACCOUNTTYPE())
        this%f_authorizationCode = j_request%jm_getParameter_1(PaymentData_jstatic_AUTHORIZATIONCODE())
        this%f_checkNumber = j_request%jm_getParameter_1(PaymentData_jstatic_CHECKNUMBER())
        this%f_checkType = j_request%jm_getParameter_1(PaymentData_jstatic_CHECKTYPE())
        this%f_driversLicense = j_request%jm_getParameter_1(PaymentData_jstatic_DRIVERSLICENSE())
        this%f_magneticInkCheckReader = j_request%jm_getParameter_1(PaymentData_jstatic_MAGNETICINKCHECKREADER())
  end function

  recursive function Payment_jnew_0() result(this)
    class(Payment), pointer :: this
    allocate(this)
    this%jclass = 'Payment'
    this%f_name = ''
    this%f_expiration = ''
    this%f_encryption = ''
    this%f_number = ''
    this%f_id = ''
    this%f_type = ''
    this%f_tenderType = ''
    this%f_transactionType = ''
    this%f_aba = ''
    this%f_account = ''
    this%f_accountType = ''
    this%f_authorizationCode = ''
    this%f_checkNumber = ''
    this%f_checkType = ''
    this%f_driversLicense = ''
    this%f_magneticInkCheckReader = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        continue
  end function

  recursive function Payment_jm_isValid_0(this) result(jresult)
    class(Payment), target :: this
    logical :: jresult
    class(StringUtil), pointer :: j_stringUtil
    logical :: j_aFalse
    logical :: jsc_N71980
    logical :: jsc_N72074
    logical :: jsc_N72168
    logical :: jsc_N72262
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_aFalse = .false.
        jsc_N71980 = .false.
        if (.not. jsc_N71980) then
            jsc_N71980 = (JR_compareTo(this%f_name, j_stringUtil%f_EMPTY_STRING) == 0)
        end if
        if (jsc_N71980) then
            jresult = j_aFalse
            return
        end if
        jsc_N72074 = .false.
        if (.not. jsc_N72074) then
            jsc_N72074 = (JR_compareTo(this%f_type, j_stringUtil%f_EMPTY_STRING) == 0)
        end if
        if (jsc_N72074) then
            jresult = j_aFalse
            return
        end if
        jsc_N72168 = .false.
        if (.not. jsc_N72168) then
            jsc_N72168 = (JR_compareTo(this%f_expiration, j_stringUtil%f_EMPTY_STRING) == 0)
        end if
        if (jsc_N72168) then
            jresult = j_aFalse
            return
        end if
        jsc_N72262 = .false.
        if (.not. jsc_N72262) then
            jsc_N72262 = (JR_compareTo(this%f_number, j_stringUtil%f_EMPTY_STRING) == 0)
        end if
        if (jsc_N72262) then
            jresult = j_aFalse
            return
        end if
        if ((len(this%f_number) > CreditCardType_jstatic_MAXLEN())) then
            jresult = j_aFalse
            return
        end if
        jresult = .true.
        return
  end function

  recursive subroutine Payment_jm_setTenderType_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_tenderType = j_value
  end subroutine

  recursive subroutine Payment_jm_setTransactionType_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_transactionType = j_value
  end subroutine

  recursive subroutine Payment_jm_setAuthorizationCode_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_authorizationCode = j_value
  end subroutine

  recursive subroutine Payment_jm_setCheckType_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_checkType = j_value
  end subroutine

  recursive subroutine Payment_jm_setCheckNumber_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_checkNumber = j_value
  end subroutine

  recursive subroutine Payment_jm_setDriversLicense_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_driversLicense = j_value
  end subroutine

  recursive subroutine Payment_jm_setMagneticInkCheckReader_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_magneticInkCheckReader = j_value
  end subroutine

  recursive subroutine Payment_jm_setAba_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_aba = j_value
  end subroutine

  recursive subroutine Payment_jm_setAccountType_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_accountType = j_value
  end subroutine

  recursive subroutine Payment_jm_setName_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine Payment_jm_setType_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_type = j_value
  end subroutine

  recursive subroutine Payment_jm_setExpiration_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_expiration = j_value
  end subroutine

  recursive subroutine Payment_jm_setNumber_1(this, j_value)
    class(Payment), target :: this
    character(len=*), intent(in) :: j_value
        this%f_number = j_value
  end subroutine

  recursive function Payment_jm_getId_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_id
        return
  end function

  recursive function Payment_jm_getName_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function Payment_jm_getType_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_type
        return
  end function

  recursive function Payment_jm_getExpiration_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_expiration
        return
  end function

  recursive function Payment_jm_getEncryption_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_encryption
        return
  end function

  recursive function Payment_jm_getNumber_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_number
        return
  end function

  recursive function Payment_jm_getTenderType_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_tenderType
        return
  end function

  recursive function Payment_jm_getTransactionType_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_transactionType
        return
  end function

  recursive function Payment_jm_getAba_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_aba
        return
  end function

  recursive function Payment_jm_getAccount_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_account
        return
  end function

  recursive function Payment_jm_getAccountType_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_accountType
        return
  end function

  recursive function Payment_jm_getAuthorizationCode_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_authorizationCode
        return
  end function

  recursive function Payment_jm_getCheckNumber_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_checkNumber
        return
  end function

  recursive function Payment_jm_getCheckType_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_checkType
        return
  end function

  recursive function Payment_jm_getDriversLicense_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_driversLicense
        return
  end function

  recursive function Payment_jm_getMagneticInkCheckReader_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_magneticInkCheckReader
        return
  end function

  recursive function Payment_jm_getLastFour_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
    logical :: jsc_N74146
        jsc_N74146 = (len(this%f_number) > PaymentData_jstatic_MIN())
        if (jsc_N74146) then
            jsc_N74146 = (len(this%f_number) <= PaymentData_jstatic_MAX())
        end if
        if (jsc_N74146) then
            jresult = JR_substring(this%f_number, (len(this%f_number) - 4))
            return
        else
            jresult = 'Invalid #'
            return
        end if
  end function

  recursive function Payment_jm_isDefault_0(this) result(jresult)
    class(Payment), target :: this
    logical :: jresult
        jresult = this%f_isDefault
        return
  end function

  recursive function Payment_jm_toHashMap_0(this) result(jresult)
    class(Payment), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(EntryData), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(EntryData), pointer :: jtemp9
    class(EntryData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_NAME(), this%f_name)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_TYPE(), this%f_type)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_EXPIRATION(), this%f_expiration)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_NUMBER(), this%jm_getLastFour_0())
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_TENDERTYPE(), this%f_tenderType)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_TRANSACTIONTYPE(), this%f_transactionType)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_ABA(), this%f_aba)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_ACCOUNT(), this%f_account)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_ACCOUNTTYPE(), this%f_accountType)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_AUTHORIZATIONCODE(), this%f_authorizationCode)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_CHECKNUMBER(), this%f_checkNumber)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_DRIVERSLICENSE(), this%f_driversLicense)
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_MAGNETICINKCHECKREADER(), this%f_magneticInkCheckReader)
        if (this%f_isDefault) then
            jtemp9 => EntryData_jm_getInstance_0()
            jtemp10 => EntryData_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp9%f_DEFAULT, jtemp10%f_DEFAULT)
        else
            jtemp7 => EntryData_jm_getInstance_0()
            jtemp8 => StringUtil_jm_getInstance_0()
            jdiscardRef => j_hashMap%jm_put_2(jtemp7%f_DEFAULT, jtemp8%f_EMPTY_STRING)
        end if
        jresult => j_hashMap
        return
  end function

  recursive function Payment_jm_toXmlNode_1(this, j_document) result(jresult)
    class(Payment), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
        j_hashMap => this%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, PaymentData_jstatic_PAYMENT(), j_hashMap)
        jresult => j_node
        return
  end function

  recursive function Payment_jm_toXmlDoc_0(this) result(jresult)
    class(Payment), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function Payment_jm_view_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function Payment_jm_toValidationInfoDoc_0(this) result(jresult)
    class(Payment), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function Payment_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(Payment), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function Payment_jm_validationInfo_0(this) result(jresult)
    class(Payment), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module Payment_m

