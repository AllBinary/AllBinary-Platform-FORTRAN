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
! package org.allbinary.business.user.commerce.money.payment.types
module PaymentTypeUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use PaymentGatewaysData_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringValidationUtil_m
  use TransformInfoObjectConfigData_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentType_m
  use String_m
  use BasicPaymentType_m
  implicit none

  type, extends(JObject) :: PaymentTypeUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_PAYMENTGATEWAYFILEPATHSTRING
    character(len=:), allocatable :: f_SHIPPINGMETHODSFILENAME
    character(len=:), allocatable :: f_defaultName
    class(BasicArrayList), pointer :: f_paymentTypeVector => null()
  contains
    procedure :: jm_add_1 => PaymentTypeUtil_jm_add_1
    procedure :: jm_get_1 => PaymentTypeUtil_jm_get_1
    procedure :: jm_initDefault_1 => PaymentTypeUtil_jm_initDefault_1
    procedure :: jm_getDefault_1 => PaymentTypeUtil_jm_getDefault_1
    procedure :: jm_isContain_1 => PaymentTypeUtil_jm_isContain_1
    procedure :: jm_difference_1 => PaymentTypeUtil_jm_difference_1
  end type

  class(PaymentTypeUtil), pointer, save :: PaymentTypeUtil_jcell_instance => null()
  logical, save :: PaymentTypeUtil_jset_instance = .false.

contains

  function PaymentTypeUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTypeUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTypeUtil)
      jresult => object
    end select
  end function

  function PaymentTypeUtil_jstatic_instance() result(jresult)
    class(PaymentTypeUtil), pointer :: jresult
    if (.not. PaymentTypeUtil_jset_instance) then
      PaymentTypeUtil_jset_instance = .true.
      PaymentTypeUtil_jcell_instance => PaymentTypeUtil_jnew_0()
    end if
    jresult => PaymentTypeUtil_jcell_instance
  end function

  subroutine PaymentTypeUtil_jsetstatic_instance(jvalue)
    class(PaymentTypeUtil), target, optional :: jvalue
    PaymentTypeUtil_jset_instance = .true.
    if (present(jvalue)) then
      PaymentTypeUtil_jcell_instance => jvalue
    else
      PaymentTypeUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function PaymentTypeUtil_jnew_0() result(this)
    class(PaymentTypeUtil), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sep
    class(AbPathData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentTypeUtil'
    this%f_PAYMENTGATEWAYFILEPATHSTRING = ''
    this%f_SHIPPINGMETHODSFILENAME = ''
    this%f_defaultName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_SHIPPINGMETHODSFILENAME = 'paymentGatewayTypes.xml'
    this%f_defaultName = null()
    this%f_paymentTypeVector => BasicArrayListD_jnew_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => AbPathData_jm_getInstance_0()
        j_sep = jtemp1%f_SEPARATOR
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('generic')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('user')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('commerce')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('money')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('payment')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1('gateway')
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        this%f_PAYMENTGATEWAYFILEPATHSTRING = j_stringBuffer%jm_toString_0()
  end function

  recursive function PaymentTypeUtil_jm_getInstance_0() result(jresult)
    class(PaymentTypeUtil), pointer :: jresult
        jresult => PaymentTypeUtil_jstatic_instance()
        return
  end function

  recursive subroutine PaymentTypeUtil_jm_add_1(this, j_paymentType)
    class(PaymentTypeUtil), target :: this
    class(PaymentType), target, optional :: j_paymentType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_paymentTypeVector%jm_add_1(j_paymentType)
  end subroutine

  recursive function PaymentTypeUtil_jm_get_1(this, j_paymentTypeString) result(jresult)
    class(PaymentTypeUtil), target :: this
    character(len=*), intent(in) :: j_paymentTypeString
    class(PaymentType), pointer :: jresult
    integer(4) :: j_size
    class(PaymentType), pointer :: j_paymentType
    integer(4) :: j_i
    character(len=:), allocatable :: jtemp2
    class(BasicPaymentType), pointer :: jtemp3
        j_size = this%f_paymentTypeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_paymentType => PaymentType_jcast(this%f_paymentTypeVector%jm_get_1(j_i))
            jtemp3 => j_paymentType%jm_getBasicPaymentType_0()
            jtemp2 = jtemp3%jm_getName_0()
            if ((JR_compareTo(jtemp2, j_paymentTypeString) == 0)) then
                jresult => j_paymentType
                return
            end if
            j_i = j_i + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive subroutine PaymentTypeUtil_jm_initDefault_1(this, j_storeName)
    class(PaymentTypeUtil), target :: this
    character(len=*), intent(in) :: j_storeName
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_abPath
    character(len=:), allocatable :: j_data
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_node
    class(Node), pointer :: j_defaultPaymentGatewayNode
    character(len=:), allocatable :: j_defaultPaymentGatewayNodeValue
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(StringValidationUtil), pointer :: jtemp5
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp6
    class(AbPathData), pointer :: jtemp7
    class(CryptFileReader), pointer :: jtemp8
    class(TransformInfoObjectConfigData), pointer :: jtemp9
    class(TransformInfoObjectConfigData), pointer :: jtemp10
    class(EntryData), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(StringValidationUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73293 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73293%jm_contains_1(jtemp4%f_PAYMENT)) then
            call this%f_logUtil%jm_putF_3(('initDefault Payment: ' // this%f_defaultName), this, 'initDefault')
        end if
        end associate
        jtemp5 => StringValidationUtil_jm_getInstance_0()
        if (jtemp5%jm_isEmpty_1(this%f_defaultName)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
            jtemp6 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_XSLPATH)
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeName)
            jtemp7 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_SEPARATOR)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_PAYMENTGATEWAYFILEPATHSTRING)
            j_abPath => AbPath_jcast(AbPath_jnew_2(j_stringBuffer%jm_toString_0(), this%f_SHIPPINGMETHODSFILENAME))
            jtemp9 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp10 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp8 => CryptFileReader_jnew_2(jtemp9%f_UNCRYPTED_EXTENSION, jtemp10%f_ENCRYPTED_EXTENSION)
            j_data = jtemp8%jm_get_1(j_abPath)
            j_document => DomDocumentHelper_jm_create_1(j_data)
            j_nodeList => j_document%jm_getElementsByTagName_1(PaymentGatewaysData_jstatic_NAME())
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_node => j_nodeList%jm_item_1(j_index)
                jtemp11 => EntryData_jm_getInstance_0()
                j_defaultPaymentGatewayNode => DomSearchHelper_jm_getNode_2(jtemp11%f_DEFAULT, j_node%jm_getChildNodes_0())
                j_defaultPaymentGatewayNodeValue = DomNodeHelper_jm_getTextNodeValue_1(j_defaultPaymentGatewayNode)
                associate (jstatic_N74207 => LogConfigTypes_jstatic_LOGGING())
                jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74207%jm_contains_1(jtemp12%f_PAYMENT)) then
                    call this%f_logUtil%jm_putF_3(('DefaultPaymentGatewayNodeValue: ' // j_defaultPaymentGatewayNodeValue), this, 'initDefault')
                end if
                end associate
                jtemp13 => StringValidationUtil_jm_getInstance_0()
                if ((.not. jtemp13%jm_isEmpty_1(j_defaultPaymentGatewayNodeValue))) then
                    this%f_defaultName = j_defaultPaymentGatewayNodeValue
                end if
                j_index = j_index + 1
            end do
        end if
  end subroutine

  recursive function PaymentTypeUtil_jm_getDefault_1(this, j_storeName) result(jresult)
    class(PaymentTypeUtil), target :: this
    character(len=*), intent(in) :: j_storeName
    class(PaymentType), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(StringValidationUtil), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N74531 => LogConfigTypes_jstatic_LOGGING())
        jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74531%jm_contains_1(jtemp14%f_PAYMENT)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getDefault')
        end if
        end associate
        call this%jm_initDefault_1(j_storeName)
        jtemp15 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp15%jm_isEmpty_1(this%f_defaultName))) then
            jresult => this%jm_get_1(this%f_defaultName)
            return
        end if
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function PaymentTypeUtil_jm_isContain_1(this, j_paymentType) result(jresult)
    class(PaymentTypeUtil), target :: this
    class(PaymentType), target, optional :: j_paymentType
    logical :: jresult
        jresult = this%f_paymentTypeVector%jm_contains_1(j_paymentType)
        return
  end function

  recursive function PaymentTypeUtil_jm_difference_1(this, j_a_PaymentTypeVector) result(jresult)
    class(PaymentTypeUtil), target :: this
    class(BasicArrayList), target, optional :: j_a_PaymentTypeVector
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_diff
    integer(4) :: j_size
    class(PaymentType), pointer :: j_paymentType
    integer(4) :: j_i
        j_diff => BasicArrayListD_jnew_0()
        j_size = this%f_paymentTypeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_paymentType => PaymentType_jcast(this%f_paymentTypeVector%jm_get_1(j_i))
            if ((.not. j_a_PaymentTypeVector%jm_contains_1(j_paymentType))) then
                jdiscardBoolean = j_diff%jm_add_1(j_paymentType)
            end if
            j_i = j_i + 1
        end do
        jresult => j_diff
        return
  end function
end module PaymentTypeUtil_m

