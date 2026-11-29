!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! III
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.logic.visual.transform.template.customizer.includes.meta
module MetaValidation_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use HtmlMetaAttributeData_m
  use HtmlMetaAttributeDataFactory_m
  use HtmlMetaData_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: MetaValidation
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_label
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_httpEquiv
    character(len=:), allocatable :: f_content
  contains
    procedure :: jm_isValid_0 => MetaValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => MetaValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => MetaValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => MetaValidation_jm_toValidationInfoNode_1
    procedure :: jm_toHashMap_0 => MetaValidation_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => MetaValidation_jm_toXmlNode_1
  end type

  ! MetaValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: MetaValidation_jas_DomNodeInterface
    class(MetaValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => MetaValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function MetaValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MetaValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MetaValidation)
      jresult => object
    class is (MetaValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function MetaValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(MetaValidation), target :: object
    class(MetaValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MetaValidation'
    jresult%jtarget => object
  end function

  recursive function MetaValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetaValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function MetaValidation_jnew_4(j_htmlMetaAttributeData, j_label, j_attributeValue, j_contentValue) result(this)
    class(HtmlMetaAttributeData), target, optional :: j_htmlMetaAttributeData
    character(len=*), intent(in) :: j_label
    character(len=*), intent(in) :: j_attributeValue
    character(len=*), intent(in) :: j_contentValue
    class(MetaValidation), pointer :: this
    class(HtmlMetaAttributeDataFactory), pointer :: jtemp1
    class(HtmlMetaAttributeDataFactory), pointer :: jtemp2
    allocate(this)
    this%jclass = 'MetaValidation'
    this%f_label = ''
    this%f_name = ''
    this%f_httpEquiv = ''
    this%f_content = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        this%f_label = j_label
        jtemp1 => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        if (j_htmlMetaAttributeData%jm_equals_1(jtemp1%f_HTTP_EQUIV)) then
            this%f_httpEquiv = j_attributeValue
        else
            jtemp2 => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        if (j_htmlMetaAttributeData%jm_equals_1(jtemp2%f_NAME)) then
            this%f_name = j_attributeValue
        end if
        end if
        this%f_content = j_contentValue
  end function

  recursive function MetaValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(MetaValidation), pointer :: this
    class(CommonStrings), pointer :: jtemp3
    allocate(this)
    this%jclass = 'MetaValidation'
    this%f_label = ''
    this%f_name = ''
    this%f_httpEquiv = ''
    this%f_content = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        jtemp3 => CommonStrings_jm_getInstance_0()
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function MetaValidation_jm_isValid_0(this) result(jresult)
    class(MetaValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            jresult = j_valid
            return
  end function

  recursive function MetaValidation_jm_validationInfo_0(this) result(jresult)
    class(MetaValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function MetaValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(MetaValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function MetaValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(MetaValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function MetaValidation_jm_toHashMap_0(this) result(jresult)
    class(MetaValidation), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(HtmlMetaAttributeDataFactory), pointer :: j_htmlMetaAttributeDataFactory
    class(StdUtil), pointer :: jtemp6
    class(HtmlMetaData), pointer :: jtemp7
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
        j_htmlMetaAttributeDataFactory => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        jtemp7 => HtmlMetaData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(jtemp7%f_LABEL), this%f_label)
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(j_htmlMetaAttributeDataFactory%f_NAME), this%f_name)
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(j_htmlMetaAttributeDataFactory%f_HTTP_EQUIV), this%f_httpEquiv)
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(j_htmlMetaAttributeDataFactory%f_CONTENT), this%f_content)
        jresult => j_hashMap
        return
  end function

  recursive function MetaValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetaValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(HtmlMetaData), pointer :: jtemp8
        jtemp8 => HtmlMetaData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, JR_toString(jtemp8%f_NAME), this%jm_toHashMap_0())
        jresult => j_node
        return
  end function
end module MetaValidation_m

