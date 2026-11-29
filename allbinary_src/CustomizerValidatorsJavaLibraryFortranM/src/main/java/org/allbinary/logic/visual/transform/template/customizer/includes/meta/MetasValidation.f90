!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! II
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.logic.visual.transform.template.customizer.includes.meta
module MetasValidation_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use DomNodeInterface_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use HtmlMetaAttributeDataFactory_m
  use HtmlMetaAttributeValuesData_m
  use HtmlMetasData_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use MetaValidation_m
  implicit none

  type, extends(Validation) :: MetasValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(BasicArrayList), pointer :: f_metaValidationVector => null()
  contains
    procedure :: jm_isValid_0 => MetasValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => MetasValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => MetasValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => MetasValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => MetasValidation_jm_toXmlNode_1
  end type

  ! MetasValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: MetasValidation_jas_DomNodeInterface
    class(MetasValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => MetasValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function MetasValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MetasValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MetasValidation)
      jresult => object
    class is (MetasValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function MetasValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(MetasValidation), target :: object
    class(MetasValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MetasValidation'
    jresult%jtarget => object
  end function

  recursive function MetasValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetasValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function MetasValidation_jnew_1(j_storeName) result(this)
    character(len=*), intent(in) :: j_storeName
    class(MetasValidation), pointer :: this
    character(len=:), allocatable :: j_contentValue
    class(MetaValidation), pointer :: j_keywordsMetaValidation
    class(MetaValidation), pointer :: j_abstractMetaValidation
    class(MetaValidation), pointer :: j_descriptionMetaValidation
    class(HtmlMetaAttributeDataFactory), pointer :: jtemp1
    class(HtmlMetaAttributeValuesData), pointer :: jtemp2
    class(HtmlMetaAttributeDataFactory), pointer :: jtemp3
    class(HtmlMetaAttributeValuesData), pointer :: jtemp4
    class(HtmlMetaAttributeDataFactory), pointer :: jtemp5
    class(HtmlMetaAttributeValuesData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MetasValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        this%f_metaValidationVector => BasicArrayListD_jnew_0()
        j_contentValue = (this%f_storeFrontInterface%jm_getName_0() // ' E-Commerce Site')
        jtemp1 => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        jtemp2 => HtmlMetaAttributeValuesData_jm_getInstance_0()
        j_keywordsMetaValidation => MetaValidation_jnew_4(jtemp1%f_NAME, 'Keywords', jtemp2%f_KEYWORDS, j_contentValue)
        jtemp3 => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        jtemp4 => HtmlMetaAttributeValuesData_jm_getInstance_0()
        j_abstractMetaValidation => MetaValidation_jnew_4(jtemp3%f_NAME, 'Abstract', jtemp4%f_ABSTRACT, j_contentValue)
        jtemp5 => HtmlMetaAttributeDataFactory_jm_getInstance_0()
        jtemp6 => HtmlMetaAttributeValuesData_jm_getInstance_0()
        j_descriptionMetaValidation => MetaValidation_jnew_4(jtemp5%f_NAME, 'Description', jtemp6%f_DESCRIPTION, j_contentValue)
        jdiscardBoolean = this%f_metaValidationVector%jm_add_1(j_keywordsMetaValidation)
        jdiscardBoolean = this%f_metaValidationVector%jm_add_1(j_abstractMetaValidation)
        jdiscardBoolean = this%f_metaValidationVector%jm_add_1(j_descriptionMetaValidation)
  end function

  recursive function MetasValidation_jnew_1b(j_document) result(this)
    class(Document), target, optional :: j_document
    class(MetasValidation), pointer :: this
    class(CommonStrings), pointer :: jtemp7
    allocate(this)
    this%jclass = 'MetasValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        jtemp7 => CommonStrings_jm_getInstance_0()
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function MetasValidation_jm_isValid_0(this) result(jresult)
    class(MetasValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp8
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

  recursive function MetasValidation_jm_validationInfo_0(this) result(jresult)
    class(MetasValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp9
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

  recursive function MetasValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(MetasValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function MetasValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(MetasValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function MetasValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetasValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    type(JRef), allocatable :: j_metaArray(:)
    integer(4) :: j_size
    class(MetaValidation), pointer :: j_metaValidation
    integer(4) :: j_i
    class(HtmlMetasData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => HtmlMetasData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp10%f_NAME)
        j_metaArray = this%f_metaValidationVector%jm_toArrayType_1(JR_newRefArray(this%f_metaValidationVector%jm_size_0()))
        j_size = size(j_metaArray, 1)
        j_i = 0
        do while ((j_i < j_size))
            j_metaValidation => MetaValidation_jcast(j_metaArray((j_i) + 1)%v)
            call j_node%jm_appendChild_1(j_metaValidation%jm_toXmlNode_1(j_document))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module MetasValidation_m

function MetasValidation_jnew_1_jext(p1) result(this)
  use MetasValidation_m, only: JObject, MetasValidation_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => MetasValidation_jnew_1(p1)
end function

