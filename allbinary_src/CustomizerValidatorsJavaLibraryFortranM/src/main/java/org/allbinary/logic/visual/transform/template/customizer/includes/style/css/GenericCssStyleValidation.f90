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
! package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
module GenericCssStyleValidation_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use StringUtil_m
  use StylesData_m
  use BodyData_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: GenericCssStyleValidation
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getFormData_1 => GenericCssStyleValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => GenericCssStyleValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => GenericCssStyleValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => GenericCssStyleValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => GenericCssStyleValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => GenericCssStyleValidation_jm_toXmlNode_1
  end type

  ! GenericCssStyleValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: GenericCssStyleValidation_jas_DomNodeInterface
    class(GenericCssStyleValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => GenericCssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function GenericCssStyleValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericCssStyleValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericCssStyleValidation)
      jresult => object
    class is (GenericCssStyleValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericCssStyleValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(GenericCssStyleValidation), target :: object
    class(GenericCssStyleValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericCssStyleValidation'
    jresult%jtarget => object
  end function

  recursive function GenericCssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericCssStyleValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function GenericCssStyleValidation_jnew_0() result(this)
    class(GenericCssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'GenericCssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function GenericCssStyleValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(GenericCssStyleValidation), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(StylesData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GenericCssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        jtemp1 => StylesData_jm_getInstance_0()
        j_nodeList => j_document%jm_getElementsByTagName_1(jtemp1%f_NAME)
  end function

  recursive function GenericCssStyleValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(GenericCssStyleValidation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericCssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine GenericCssStyleValidation_jm_getFormData_1(this, j_hashMap)
    class(GenericCssStyleValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
    continue
  end subroutine

  recursive function GenericCssStyleValidation_jm_isValid_0(this) result(jresult)
    class(GenericCssStyleValidation), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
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
            j_isValid = .true.
            associate (jstatic_N69926 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69926%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            associate (jstatic_N70055 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70055%jm_contains_1(jtemp3%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('End: ' // JR_toString(j_isValid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function GenericCssStyleValidation_jm_validationInfo_0(this) result(jresult)
    class(GenericCssStyleValidation), target :: this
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

  recursive function GenericCssStyleValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(GenericCssStyleValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GenericCssStyleValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(GenericCssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GenericCssStyleValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericCssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BodyData), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
        jtemp6 => BodyData_jm_getInstance_0()
        jtemp7 => StringUtil_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp6%f_NAME, jtemp7%f_EMPTY_STRING)
        jresult => j_node
        return
  end function
end module GenericCssStyleValidation_m

function GenericCssStyleValidation_jnew_0_jext() result(this)
  use GenericCssStyleValidation_m, only: JObject, GenericCssStyleValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericCssStyleValidation_jnew_0()
end function

