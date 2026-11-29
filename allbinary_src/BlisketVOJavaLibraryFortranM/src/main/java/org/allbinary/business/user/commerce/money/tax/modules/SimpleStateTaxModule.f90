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
! package org.allbinary.business.user.commerce.money.tax.modules
module SimpleStateTaxModule_m
  use JR_m
  use StoreFrontInterface_m
  use StreetAddress_m
  use StreetAddressData_m
  use TaxData_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbPath_m
  use StringMaker_m
  use StringValidationUtil_m
  use TransformInfoObjectConfigData_m
  use CommonPhoneStrings_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Float_m
  use Boolean_m
  use TaxModuleInterface_m
  use Float_m
  use String_m
  implicit none

  type, extends(TaxModuleInterface) :: SimpleStateTaxModule
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(StreetAddress), pointer :: f_streetAddress => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    character(len=:), allocatable :: f_ALL
    character(len=:), allocatable :: f_STATETAXPATH
    character(len=:), allocatable :: f_STATETAXFILE
    class(Document), pointer :: f_document => null()
  contains
    procedure :: jm_getTaxRate_2 => SimpleStateTaxModule_jm_getTaxRate_2
    procedure :: jm_isValid_2 => SimpleStateTaxModule_jm_isValid_2
  end type


contains

  function SimpleStateTaxModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimpleStateTaxModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimpleStateTaxModule)
      jresult => object
    end select
  end function

  recursive function SimpleStateTaxModule_jnew_0() result(this)
    class(SimpleStateTaxModule), pointer :: this
    class(CommonPhoneStrings), pointer :: jtemp1
    allocate(this)
    this%jclass = 'SimpleStateTaxModule'
    this%f_ALL = ''
    this%f_STATETAXPATH = ''
    this%f_STATETAXFILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    jtemp1 => CommonPhoneStrings_jm_getInstance_0()
    this%f_ALL = jtemp1%f_STAR
    this%f_STATETAXPATH = '/generic/taxes/'
    this%f_STATETAXFILE = 'stateTaxation.xml'
    
        continue
  end function

  recursive function SimpleStateTaxModule_jm_getTaxRate_2(this, j_streetAddress, j_storeFrontInterface) result(jresult)
    class(SimpleStateTaxModule), target :: this
    class(StreetAddress), target, optional :: j_streetAddress
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    real(4) :: jresult
    class(AbPath), pointer :: j_fileAbPath
    character(len=:), allocatable :: j_data
    character(len=:), allocatable :: j_state
    character(len=:), allocatable :: j_country
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_taxNodeChildren
    class(Node), pointer :: j_streetAddressNode
    class(StreetAddress), pointer :: j_taxableStreetAddress
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(Node), pointer :: j_rateNode
    character(len=:), allocatable :: j_taxRate
    real(4) :: j_taxRateFloat
    integer(4) :: j_index
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp2
    class(CryptFileReader), pointer :: jtemp3
    class(TransformInfoObjectConfigData), pointer :: jtemp4
    class(TransformInfoObjectConfigData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    real(4) :: jtemp7
    logical :: jsc_N73200
    logical :: jsc_N73204
    logical :: jsc_N73334
    logical :: jsc_N73338
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_streetAddress => j_streetAddress
        this%f_storeFrontInterface => j_storeFrontInterface
        jtemp2 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        j_fileAbPath => AbPath_jnew_2((((URLGLOBALS_jm_getMainPath_0() // jtemp2%f_XSLPATH) // this%f_storeFrontInterface%jm_getName_0()) // this%f_STATETAXPATH), this%f_STATETAXFILE)
        jtemp4 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp5 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp3 => CryptFileReader_jnew_2(jtemp4%f_UNCRYPTED_EXTENSION, jtemp5%f_ENCRYPTED_EXTENSION)
        j_data = jtemp3%jm_get_1(j_fileAbPath)
        this%f_document => DomDocumentHelper_jm_create_1(j_data)
        associate (jstatic_N72615 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72615%jm_contains_1(jtemp6%f_TAX)) then
            call this%f_logUtil%jm_putF_3(('Tax Doc: ' // XmlDocumentHelper_jm_toString_1(this%f_document)), this, 'getTaxRate')
        end if
        end associate
        j_state = this%f_streetAddress%jm_getState_0()
        j_country = this%f_streetAddress%jm_getCountry_0()
        j_state = JR_toUpperCase(j_state)
        j_nodeList => this%f_document%jm_getElementsByTagName_1(TaxData_jstatic_NAME())
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_node => j_nodeList%jm_item_1(j_index)
            j_taxNodeChildren => j_node%jm_getChildNodes_0()
            j_streetAddressNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_NAME(), j_taxNodeChildren)
            j_taxableStreetAddress => StreetAddress_jnew_1(j_streetAddressNode)
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N73204 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_country))
            if (jsc_N73204) then
                jsc_N73204 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_taxableStreetAddress%jm_getCountry_0()))
            end if
            jsc_N73200 = jsc_N73204
            if (jsc_N73200) then
                jsc_N73200 = (JR_compareTo(j_country, j_taxableStreetAddress%jm_getCountry_0()) == 0)
            end if
            if (jsc_N73200) then
                jsc_N73338 = .true.
                if (jsc_N73338) then
                    jsc_N73338 = .true.
                end if
                jsc_N73334 = jsc_N73338
                if (jsc_N73334) then
                    jsc_N73334 = (JR_compareTo(j_state, j_taxableStreetAddress%jm_getState_0()) == 0)
                end if
                if (jsc_N73334) then
                    j_rateNode => DomSearchHelper_jm_getNode_2(TaxData_jstatic_RATE(), j_taxNodeChildren)
                    j_taxRate = DomNodeHelper_jm_getTextNodeValue_1(j_rateNode)
                    jtemp7 = j_taxRate
                    j_taxRateFloat = (real(jtemp7%jm_floatValue_0(), 8) * .01d0)
                    jresult = j_taxRateFloat
                    return
                end if
            end if
            j_index = j_index + 1
        end do
        jresult = 0
        return
  end function

  recursive function SimpleStateTaxModule_jm_isValid_2(this, j_streetAddress, j_storeFrontInterface) result(jresult)
    class(SimpleStateTaxModule), target :: this
    class(StreetAddress), target, optional :: j_streetAddress
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    logical :: jresult
    class(AbPath), pointer :: j_fileAbPath
    character(len=:), allocatable :: j_data
    character(len=:), allocatable :: j_country
    class(Node), pointer :: j_rootNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_taxNodeChildren
    class(Node), pointer :: j_streetAddressNode
    class(StringMaker), pointer :: j_stringBuffer
    class(StreetAddress), pointer :: j_taxableStreetAddress
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_state
    integer(4) :: j_index
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp8
    class(CryptFileReader), pointer :: jtemp9
    class(TransformInfoObjectConfigData), pointer :: jtemp10
    class(TransformInfoObjectConfigData), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(TransformInfoObjectConfigData), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    character(len=:), allocatable :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    logical :: jsc_N75203
    logical :: jsc_N75207
    logical :: jsc_N75363
    logical :: jsc_N75367
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_streetAddress => j_streetAddress
            this%f_storeFrontInterface => j_storeFrontInterface
            jtemp8 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            j_fileAbPath => AbPath_jnew_2((((URLGLOBALS_jm_getMainPath_0() // jtemp8%f_XSLPATH) // this%f_storeFrontInterface%jm_getName_0()) // this%f_STATETAXPATH), this%f_STATETAXFILE)
            jtemp10 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp11 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp9 => CryptFileReader_jnew_2(jtemp10%f_UNCRYPTED_EXTENSION, jtemp11%f_ENCRYPTED_EXTENSION)
            j_data = jtemp9%jm_get_1(j_fileAbPath)
            this%f_document => DomDocumentHelper_jm_create_1(j_data)
            associate (jstatic_N74204 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74204%jm_contains_1(jtemp12%f_TAX)) then
                call this%f_logUtil%jm_putF_3(('Tax Doc: ' // XmlDocumentHelper_jm_toString_1(this%f_document)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_country = this%f_streetAddress%jm_getCountry_0()
            jtemp14 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp13 => this%f_document%jm_getElementsByTagName_1(jtemp14%f_NAME)
            j_rootNode => jtemp13%jm_item_1(0)
            j_nodeList => this%f_document%jm_getElementsByTagName_1(TaxData_jstatic_NAME())
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_node => j_nodeList%jm_item_1(j_index)
                j_taxNodeChildren => j_node%jm_getChildNodes_0()
                j_streetAddressNode => DomSearchHelper_jm_getNode_2(StreetAddressData_jstatic_NAME(), j_taxNodeChildren)
                associate (jstatic_N74739 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74739%jm_contains_1(jtemp15%f_TAX)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('StreetAddress Node: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_streetAddressNode%jm_getNodeName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' Value: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_streetAddressNode%jm_getNodeValue_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' Number Of Children: ')
                    jtemp16 => j_streetAddressNode%jm_getChildNodes_0()
                    jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp16%jm_getLength_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                j_taxableStreetAddress => StreetAddress_jnew_1(j_streetAddressNode)
                j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
                jsc_N75207 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_country))
                if (jsc_N75207) then
                    jsc_N75207 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_taxableStreetAddress%jm_getCountry_0()))
                end if
                jsc_N75203 = jsc_N75207
                if (jsc_N75203) then
                    jtemp17 = j_taxableStreetAddress%jm_getCountry_0()
                    jsc_N75203 = (JR_compareTo(jtemp17, this%f_ALL) == 0)
                end if
                if (jsc_N75203) then
                    jresult = .true.
                    return
                end if
                jsc_N75367 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_country))
                if (jsc_N75367) then
                    jsc_N75367 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_taxableStreetAddress%jm_getCountry_0()))
                end if
                jsc_N75363 = jsc_N75367
                if (jsc_N75363) then
                    jsc_N75363 = (JR_compareTo(j_country, j_taxableStreetAddress%jm_getCountry_0()) == 0)
                end if
                if (jsc_N75363) then
                    j_state = this%f_streetAddress%jm_getState_0()
                    if (.true.) then
                        jresult = .true.
                        return
                    end if
                end if
                j_index = j_index + 1
            end do
            jresult = .false.
            return
  end function
end module SimpleStateTaxModule_m

