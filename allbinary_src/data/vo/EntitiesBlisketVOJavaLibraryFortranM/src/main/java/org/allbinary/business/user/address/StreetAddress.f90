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
! package org.allbinary.business.user.address
module StreetAddress_m
  use JR_m
  use HashMap_m
  use Set_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use StreetAddressData_m
  use String_m
  implicit none

  type, extends(JObject) :: StreetAddress
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_street
    character(len=:), allocatable :: f_city
    character(len=:), allocatable :: f_state
    character(len=:), allocatable :: f_code
    character(len=:), allocatable :: f_country
    logical :: f_isDefault = .false.
  contains
    procedure :: jm_log_0 => StreetAddress_jm_log_0
    procedure :: jm_setId_1 => StreetAddress_jm_setId_1
    procedure :: jm_setName_1 => StreetAddress_jm_setName_1
    procedure :: jm_setStreet_1 => StreetAddress_jm_setStreet_1
    procedure :: jm_setCity_1 => StreetAddress_jm_setCity_1
    procedure :: jm_setState_1 => StreetAddress_jm_setState_1
    procedure :: jm_setCode_1 => StreetAddress_jm_setCode_1
    procedure :: jm_setCountry_1 => StreetAddress_jm_setCountry_1
    procedure :: jm_getName_0 => StreetAddress_jm_getName_0
    procedure :: jm_getStreet_0 => StreetAddress_jm_getStreet_0
    procedure :: jm_getCity_0 => StreetAddress_jm_getCity_0
    procedure :: jm_getState_0 => StreetAddress_jm_getState_0
    procedure :: jm_getCode_0 => StreetAddress_jm_getCode_0
    procedure :: jm_getCountry_0 => StreetAddress_jm_getCountry_0
    procedure :: jm_getId_0 => StreetAddress_jm_getId_0
    procedure :: jm_isDefault_0 => StreetAddress_jm_isDefault_0
    procedure :: jm_isEmpty_0 => StreetAddress_jm_isEmpty_0
    procedure :: jm_isValid_0 => StreetAddress_jm_isValid_0
    procedure :: jm_validationInfo_0 => StreetAddress_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => StreetAddress_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => StreetAddress_jm_toValidationInfoNode_1
    procedure :: jm_toHashMap_0 => StreetAddress_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => StreetAddress_jm_toXmlNode_1
  end type


contains

  function StreetAddress_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StreetAddress), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StreetAddress)
      jresult => object
    end select
  end function

  recursive function StreetAddress_jnew_0() result(this)
    class(StreetAddress), pointer :: this
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        continue
  end function

  recursive function StreetAddress_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(StreetAddress), pointer :: this
    class(Node), pointer :: j_nameNode
    class(Node), pointer :: j_streetNode
    class(Node), pointer :: j_cityNode
    class(Node), pointer :: j_stateNode
    class(Node), pointer :: j_codeNode
    class(Node), pointer :: j_countryNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        j_nameNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        this%f_name = DomNodeHelper_jm_getTextNodeValue_1(j_nameNode)
        j_streetNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_STREET(), j_node%jm_getChildNodes_0())
        this%f_street = DomNodeHelper_jm_getTextNodeValue_1(j_streetNode)
        j_cityNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_CITY(), j_node%jm_getChildNodes_0())
        this%f_city = DomNodeHelper_jm_getTextNodeValue_1(j_cityNode)
        j_stateNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_STATE(), j_node%jm_getChildNodes_0())
        this%f_state = DomNodeHelper_jm_getTextNodeValue_1(j_stateNode)
        j_codeNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_CODE(), j_node%jm_getChildNodes_0())
        this%f_code = DomNodeHelper_jm_getTextNodeValue_1(j_codeNode)
        j_countryNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_COUNTRY(), j_node%jm_getChildNodes_0())
        this%f_country = DomNodeHelper_jm_getTextNodeValue_1(j_countryNode)
        call this%jm_log_0()
  end function

  recursive function StreetAddress_jnew_1b(j_streetAddress) result(this)
    class(StreetAddress), target, optional :: j_streetAddress
    class(StreetAddress), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        this%f_id = j_streetAddress%jm_getId_0()
        this%f_name = j_streetAddress%jm_getName_0()
        this%f_street = j_streetAddress%jm_getStreet_0()
        this%f_city = j_streetAddress%jm_getCity_0()
        this%f_state = j_streetAddress%jm_getState_0()
        this%f_code = j_streetAddress%jm_getCode_0()
        this%f_country = j_streetAddress%jm_getCountry_0()
        this%f_isDefault = j_streetAddress%jm_isDefault_0()
        call this%jm_log_0()
  end function

  recursive function StreetAddress_jnew_1c(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(StreetAddress), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        call this%jm_setId_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_ID()))
        call this%jm_setName_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_NAME()))
        call this%jm_setStreet_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_STREET()))
        call this%jm_setCity_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_CITY()))
        call this%jm_setState_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_STATE()))
        call this%jm_setCode_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_CODE()))
        call this%jm_setCountry_1(j_request%jm_getParameter_1(StreetAddressData_jstatic_COUNTRY()))
        call this%jm_log_0()
  end function

  recursive function StreetAddress_jnew_6(j_name, j_street, j_city, j_state, j_code, j_country) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_street
    character(len=*), intent(in) :: j_city
    character(len=*), intent(in) :: j_state
    character(len=*), intent(in) :: j_code
    character(len=*), intent(in) :: j_country
    class(StreetAddress), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        this%f_name = j_name
        this%f_street = j_street
        this%f_city = j_city
        this%f_state = j_state
        this%f_code = j_code
        this%f_country = j_country
        call this%jm_log_0()
  end function

  recursive function StreetAddress_jnew_1d(j_address) result(this)
    class(HashMap), target, optional :: j_address
    class(StreetAddress), pointer :: this
    character(len=:), allocatable :: j_def
    logical :: jsc_N73578
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StreetAddress'
    this%f_id = ''
    this%f_name = ''
    this%f_street = ''
    this%f_city = ''
    this%f_state = ''
    this%f_code = ''
    this%f_country = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_isDefault = .false.
        this%f_id = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_ID()))
        this%f_name = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_NAME()))
        this%f_street = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_STREET()))
        this%f_city = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_CITY()))
        this%f_state = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_STATE()))
        this%f_code = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_CODE()))
        this%f_country = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_COUNTRY()))
        j_def = JR_toString(j_address%jm_get_1(StreetAddressData_jstatic_DEFAULT()))
        jsc_N73578 = .true.
        if (jsc_N73578) then
            jsc_N73578 = (JR_compareTo(j_def, StreetAddressData_jstatic_DEFAULT()) == 0)
        end if
        if (jsc_N73578) then
            this%f_isDefault = .true.
        else
            this%f_isDefault = .false.
        end if
        call this%jm_log_0()
  end function

  recursive subroutine StreetAddress_jm_log_0(this)
    class(StreetAddress), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73780 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73780%jm_contains_1(jtemp1%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3((JR_unescape('Created Address: \n') // JR_toString(this%jm_toHashMap_0())), this, 'log')
        end if
        end associate
  end subroutine

  recursive subroutine StreetAddress_jm_setId_1(this, j_id)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_id
        this%f_id = j_id
  end subroutine

  recursive subroutine StreetAddress_jm_setName_1(this, j_name)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive subroutine StreetAddress_jm_setStreet_1(this, j_value)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_value
        this%f_street = j_value
  end subroutine

  recursive subroutine StreetAddress_jm_setCity_1(this, j_value)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_value
        this%f_city = j_value
  end subroutine

  recursive subroutine StreetAddress_jm_setState_1(this, j_value)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_value
        this%f_state = j_value
  end subroutine

  recursive subroutine StreetAddress_jm_setCode_1(this, j_value)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_value
        this%f_code = j_value
  end subroutine

  recursive subroutine StreetAddress_jm_setCountry_1(this, j_value)
    class(StreetAddress), target :: this
    character(len=*), intent(in) :: j_value
        this%f_country = j_value
  end subroutine

  recursive function StreetAddress_jm_getName_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function StreetAddress_jm_getStreet_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_street
        return
  end function

  recursive function StreetAddress_jm_getCity_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_city
        return
  end function

  recursive function StreetAddress_jm_getState_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_state
        return
  end function

  recursive function StreetAddress_jm_getCode_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_code
        return
  end function

  recursive function StreetAddress_jm_getCountry_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_country
        return
  end function

  recursive function StreetAddress_jm_getId_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_id
        return
  end function

  recursive function StreetAddress_jm_isDefault_0(this) result(jresult)
    class(StreetAddress), target :: this
    logical :: jresult
        jresult = this%f_isDefault
        return
  end function

  recursive function StreetAddress_jm_isEmpty_0(this) result(jresult)
    class(StreetAddress), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_EMPTY_STRING
    class(StringUtil), pointer :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    logical :: jsc_N74849
    logical :: jsc_N74853
    logical :: jsc_N74857
    logical :: jsc_N74861
    logical :: jsc_N74865
    logical :: jsc_N74869
    logical :: jsc_N74873
    logical :: jsc_N74877
    logical :: jsc_N74881
    logical :: jsc_N74885
    logical :: jsc_N74889
        jtemp2 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp2%f_EMPTY_STRING
        jsc_N74889 = .false.
        if (jsc_N74889) then
            jtemp3 = this%jm_getName_0()
            jsc_N74889 = (JR_compareTo(jtemp3, j_EMPTY_STRING) == 0)
        end if
        jsc_N74885 = jsc_N74889
        if (jsc_N74885) then
            jsc_N74885 = (.not. associated(this%jm_getStreet_0()))
        end if
        jsc_N74881 = jsc_N74885
        if (jsc_N74881) then
            jtemp4 = this%jm_getStreet_0()
            jsc_N74881 = (JR_compareTo(jtemp4, j_EMPTY_STRING) == 0)
        end if
        jsc_N74877 = jsc_N74881
        if (jsc_N74877) then
            jsc_N74877 = (.not. associated(this%jm_getCity_0()))
        end if
        jsc_N74873 = jsc_N74877
        if (jsc_N74873) then
            jtemp5 = this%jm_getCity_0()
            jsc_N74873 = (JR_compareTo(jtemp5, j_EMPTY_STRING) == 0)
        end if
        jsc_N74869 = jsc_N74873
        if (jsc_N74869) then
            jsc_N74869 = (.not. associated(this%jm_getState_0()))
        end if
        jsc_N74865 = jsc_N74869
        if (jsc_N74865) then
            jtemp6 = this%jm_getState_0()
            jsc_N74865 = (JR_compareTo(jtemp6, j_EMPTY_STRING) == 0)
        end if
        jsc_N74861 = jsc_N74865
        if (jsc_N74861) then
            jsc_N74861 = (.not. associated(this%jm_getCode_0()))
        end if
        jsc_N74857 = jsc_N74861
        if (jsc_N74857) then
            jtemp7 = this%jm_getCode_0()
            jsc_N74857 = (JR_compareTo(jtemp7, j_EMPTY_STRING) == 0)
        end if
        jsc_N74853 = jsc_N74857
        if (jsc_N74853) then
            jsc_N74853 = (.not. associated(this%jm_getCountry_0()))
        end if
        jsc_N74849 = jsc_N74853
        if (jsc_N74849) then
            jtemp8 = this%jm_getCountry_0()
            jsc_N74849 = (JR_compareTo(jtemp8, j_EMPTY_STRING) == 0)
        end if
        if (jsc_N74849) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function StreetAddress_jm_isValid_0(this) result(jresult)
    class(StreetAddress), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_EMPTY_STRING
    class(StringUtil), pointer :: jtemp9
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    character(len=:), allocatable :: jtemp12
    character(len=:), allocatable :: jtemp13
    character(len=:), allocatable :: jtemp14
    character(len=:), allocatable :: jtemp15
    logical :: jsc_N75391
    logical :: jsc_N75395
    logical :: jsc_N75399
    logical :: jsc_N75403
    logical :: jsc_N75407
    logical :: jsc_N75411
    logical :: jsc_N75415
    logical :: jsc_N75419
    logical :: jsc_N75423
    logical :: jsc_N75427
    logical :: jsc_N75431
        jtemp9 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp9%f_EMPTY_STRING
        jsc_N75431 = .false.
        if (.not. jsc_N75431) then
            jtemp10 = this%jm_getName_0()
            jsc_N75431 = (JR_compareTo(jtemp10, j_EMPTY_STRING) == 0)
        end if
        jsc_N75427 = jsc_N75431
        if (.not. jsc_N75427) then
            jsc_N75427 = (.not. associated(this%jm_getStreet_0()))
        end if
        jsc_N75423 = jsc_N75427
        if (.not. jsc_N75423) then
            jtemp11 = this%jm_getStreet_0()
            jsc_N75423 = (JR_compareTo(jtemp11, j_EMPTY_STRING) == 0)
        end if
        jsc_N75419 = jsc_N75423
        if (.not. jsc_N75419) then
            jsc_N75419 = (.not. associated(this%jm_getCity_0()))
        end if
        jsc_N75415 = jsc_N75419
        if (.not. jsc_N75415) then
            jtemp12 = this%jm_getCity_0()
            jsc_N75415 = (JR_compareTo(jtemp12, j_EMPTY_STRING) == 0)
        end if
        jsc_N75411 = jsc_N75415
        if (.not. jsc_N75411) then
            jsc_N75411 = (.not. associated(this%jm_getState_0()))
        end if
        jsc_N75407 = jsc_N75411
        if (.not. jsc_N75407) then
            jtemp13 = this%jm_getState_0()
            jsc_N75407 = (JR_compareTo(jtemp13, j_EMPTY_STRING) == 0)
        end if
        jsc_N75403 = jsc_N75407
        if (.not. jsc_N75403) then
            jsc_N75403 = (.not. associated(this%jm_getCode_0()))
        end if
        jsc_N75399 = jsc_N75403
        if (.not. jsc_N75399) then
            jtemp14 = this%jm_getCode_0()
            jsc_N75399 = (JR_compareTo(jtemp14, j_EMPTY_STRING) == 0)
        end if
        jsc_N75395 = jsc_N75399
        if (.not. jsc_N75395) then
            jsc_N75395 = (.not. associated(this%jm_getCountry_0()))
        end if
        jsc_N75391 = jsc_N75395
        if (.not. jsc_N75391) then
            jtemp15 = this%jm_getCountry_0()
            jsc_N75391 = (JR_compareTo(jtemp15, j_EMPTY_STRING) == 0)
        end if
        if (jsc_N75391) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function StreetAddress_jm_validationInfo_0(this) result(jresult)
    class(StreetAddress), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Address Failed To Validate - All fields must contain data.<br></br>')
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getName_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid name')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getStreet_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid street')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getCity_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid city')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getState_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid state')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getCode_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid zipcode')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%jm_getCountry_0(), StreetAddressData_jstatic_MIN(), StreetAddressData_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid country')
            jdiscardRef => j_stringBuffer%jm_append_1('<br></br>')
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function StreetAddress_jm_toValidationInfoDoc_0(this) result(jresult)
    class(StreetAddress), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StreetAddress_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(StreetAddress), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_node => j_document%jm_createElement_1(StreetAddressData_jstatic_FORM())
            call j_node%jm_appendChild_1(this%jm_toXmlNode_1(j_document))
            jresult => j_node
            return
  end function

  recursive function StreetAddress_jm_toHashMap_0(this) result(jresult)
    class(StreetAddress), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp17%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_ID(), this%f_id)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_NAME(), this%f_name)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_STREET(), this%f_street)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_CITY(), this%f_city)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_STATE(), this%f_state)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_CODE(), this%f_code)
        jdiscardRef => j_hashMap%jm_put_2(StreetAddressData_jstatic_COUNTRY(), this%f_country)
        jresult => j_hashMap
        return
  end function

  recursive function StreetAddress_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StreetAddress), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keySet
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(Node), pointer :: j_node
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_hashMap => this%jm_toHashMap_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_keyArray = j_keySet%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_node => j_document%jm_createElement_1(StreetAddressData_jstatic_ADDRESS())
        j_i = 0
        do while ((j_i < j_size))
            j_name = JR_toString(j_keyArray((j_i) + 1)%v)
            j_value = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(j_name)))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module StreetAddress_m

