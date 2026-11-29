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
! package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
module HeadingValidation_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use LogoData_m
  use LogoValidation_m
  use TitleData_m
  use TitleValidation_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use HeadingData_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: HeadingValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(TitleValidation), pointer :: f_title => null()
    class(LogoValidation), pointer :: f_logo => null()
  contains
    procedure :: jm_getFormData_1 => HeadingValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => HeadingValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => HeadingValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => HeadingValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => HeadingValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => HeadingValidation_jm_toXmlNode_1
  end type

  ! HeadingValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: HeadingValidation_jas_DomNodeInterface
    class(HeadingValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => HeadingValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function HeadingValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HeadingValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HeadingValidation)
      jresult => object
    class is (HeadingValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function HeadingValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(HeadingValidation), target :: object
    class(HeadingValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HeadingValidation'
    jresult%jtarget => object
  end function

  recursive function HeadingValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(HeadingValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function HeadingValidation_jnew_0() result(this)
    class(HeadingValidation), pointer :: this
    allocate(this)
    this%jclass = 'HeadingValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_title => TitleValidation_jnew_0()
        this%f_logo => LogoValidation_jnew_0()
  end function

  recursive function HeadingValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(HeadingValidation), pointer :: this
    class(NodeList), pointer :: j_headingNodeList
    class(Node), pointer :: j_titleNode
    class(Node), pointer :: j_logoNode
    class(TitleData), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(LogoData), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    allocate(this)
    this%jclass = 'HeadingValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        j_headingNodeList => j_document%jm_getElementsByTagName_1(HeadingData_jstatic_NAME())
        jtemp1 => TitleData_jm_getInstance_0()
        jtemp2 => j_headingNodeList%jm_item_1(0)
        j_titleNode => DomSearchHelper_jm_getNode_2(jtemp1%f_NAME, jtemp2%jm_getChildNodes_0())
        jtemp3 => LogoData_jm_getInstance_0()
        jtemp4 => j_headingNodeList%jm_item_1(0)
        j_logoNode => DomSearchHelper_jm_getNode_2(jtemp3%f_NAME, jtemp4%jm_getChildNodes_0())
        this%f_title => TitleValidation_jnew_1(j_titleNode)
        this%f_logo => LogoValidation_jnew_1(j_logoNode)
  end function

  recursive function HeadingValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(HeadingValidation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HeadingValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine HeadingValidation_jm_getFormData_1(this, j_hashMap)
    class(HeadingValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
        this%f_title => TitleValidation_jnew_1(j_hashMap)
        this%f_logo => LogoValidation_jnew_1(j_hashMap)
  end subroutine

  recursive function HeadingValidation_jm_isValid_0(this) result(jresult)
    class(HeadingValidation), target :: this
    logical :: jresult
    logical :: j_valid
    logical :: j_titleValid
    logical :: j_logoValid
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jtemp6
    logical :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    logical :: jsc_N71151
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
            j_titleValid = .true.
            j_logoValid = .true.
            associate (jstatic_N70847 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70847%jm_contains_1(jtemp5%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp6 = this%f_title%jm_isValid_0()
            if ((.not. jtemp6)) then
                j_titleValid = .false.
            end if
            jtemp7 = this%f_logo%jm_isValid_0()
            if ((.not. jtemp7)) then
                j_logoValid = .false.
            else
                call this%f_logo%jm_processLogoFile_0()
            end if
            jsc_N71151 = (.not. j_titleValid)
            if (jsc_N71151) then
                jsc_N71151 = (.not. j_logoValid)
            end if
            if (jsc_N71151) then
                j_valid = .false.
            end if
            associate (jstatic_N71249 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71249%jm_contains_1(jtemp8%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('HeadingValidation: ' // JR_toString(j_valid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function HeadingValidation_jm_validationInfo_0(this) result(jresult)
    class(HeadingValidation), target :: this
    character(len=:), allocatable :: jresult
    logical :: j_valid
    logical :: j_titleValid
    logical :: j_logoValid
    class(StringMaker), pointer :: j_stringBuffer
    logical :: jtemp10
    logical :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    logical :: jsc_N71915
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
            j_titleValid = .true.
            j_logoValid = .true.
            j_stringBuffer => StringMaker_jnew_0()
            jtemp10 = this%f_title%jm_isValid_0()
            if ((.not. jtemp10)) then
                j_titleValid = .false.
            end if
            jtemp11 = this%f_logo%jm_isValid_0()
            if ((.not. jtemp11)) then
                j_logoValid = .false.
            end if
            jsc_N71915 = (.not. j_titleValid)
            if (jsc_N71915) then
                jsc_N71915 = (.not. j_logoValid)
            end if
            if (jsc_N71915) then
                j_valid = .false.
            end if
            if ((.not. j_valid)) then
                jdiscardRef => j_stringBuffer%jm_append_1('Include a title and/or logo for the header.')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function HeadingValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(HeadingValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function HeadingValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(HeadingValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function HeadingValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(HeadingValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(HeadingData_jstatic_NAME())
        call j_node%jm_appendChild_1(this%f_logo%jm_toXmlNode_1(j_document))
        call j_node%jm_appendChild_1(this%f_title%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module HeadingValidation_m

function HeadingValidation_jnew_0_jext() result(this)
  use HeadingValidation_m, only: JObject, HeadingValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => HeadingValidation_jnew_0()
end function

