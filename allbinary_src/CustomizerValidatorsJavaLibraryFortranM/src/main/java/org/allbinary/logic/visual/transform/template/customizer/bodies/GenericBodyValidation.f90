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
! package org.allbinary.logic.visual.transform.template.customizer.bodies
module GenericBodyValidation_m
  use JR_m
  use HashMap_m
  use DomData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use LogUtil_m
  use AbSqlData_m
  use Validation_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use BodyData_m
  implicit none

  type, extends(Validation) :: GenericBodyValidation
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_body
  contains
    procedure :: jm_getFormData_1 => GenericBodyValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => GenericBodyValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => GenericBodyValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => GenericBodyValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => GenericBodyValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => GenericBodyValidation_jm_toXmlNode_1
  end type

  ! GenericBodyValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: GenericBodyValidation_jas_DomNodeInterface
    class(GenericBodyValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => GenericBodyValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function GenericBodyValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericBodyValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericBodyValidation)
      jresult => object
    class is (GenericBodyValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericBodyValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(GenericBodyValidation), target :: object
    class(GenericBodyValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericBodyValidation'
    jresult%jtarget => object
  end function

  recursive function GenericBodyValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericBodyValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function GenericBodyValidation_jnew_0() result(this)
    class(GenericBodyValidation), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GenericBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp1 => StringUtil_jm_getInstance_0()
        this%f_body = jtemp1%f_EMPTY_STRING
  end function

  recursive function GenericBodyValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(GenericBodyValidation), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_aBodyNode
    class(Node), pointer :: j_aBodyValueNode
    integer(4) :: j_index
    class(BodyData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'GenericBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp2 => BodyData_jm_getInstance_0()
        j_nodeList => j_document%jm_getElementsByTagName_1(jtemp2%f_NAME)
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_aBodyNode => j_nodeList%jm_item_1(j_index)
            j_aBodyValueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_aBodyNode%jm_getChildNodes_0())
            this%f_body = DomNodeHelper_jm_getTextNodeValue_1(j_aBodyValueNode)
            j_index = j_index + 1
        end do
  end function

  recursive function GenericBodyValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(GenericBodyValidation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine GenericBodyValidation_jm_getFormData_1(this, j_hashMap)
    class(GenericBodyValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(BodyData), pointer :: jtemp3
        jtemp3 => BodyData_jm_getInstance_0()
        this%f_body = JR_toString(j_hashMap%jm_get_1(jtemp3%f_NAME))
  end subroutine

  recursive function GenericBodyValidation_jm_isValid_0(this) result(jresult)
    class(GenericBodyValidation), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(StringValidationUtil), pointer :: jtemp5
    class(BodyData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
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
            j_isValid = .true.
            associate (jstatic_N70736 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70736%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp6 => BodyData_jm_getInstance_0()
            jtemp5 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp5%jm_isValidNotRequired_3(this%f_body, jtemp6%f_MIN, AbSqlData_jstatic_MAXBLOB()))) then
                j_isValid = .false.
            end if
            associate (jstatic_N70992 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70992%jm_contains_1(jtemp7%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('BodyValidation: ' // JR_toString(j_isValid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function GenericBodyValidation_jm_validationInfo_0(this) result(jresult)
    class(GenericBodyValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BodyData), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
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
            block
                jdiscardRef => j_stringBuffer%jm_append_1('Error: Data submitted is < ')
                jtemp9 => BodyData_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp9%f_MIN)
                jdiscardRef => j_stringBuffer%jm_append_1(' or > ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXBLOB())
            end block
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function GenericBodyValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(GenericBodyValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GenericBodyValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(GenericBodyValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GenericBodyValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericBodyValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BodyData), pointer :: jtemp11
        jtemp11 => BodyData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp11%f_NAME, this%f_body)
        jresult => j_node
        return
  end function
end module GenericBodyValidation_m

function GenericBodyValidation_jnew_0_jext() result(this)
  use GenericBodyValidation_m, only: JObject, GenericBodyValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericBodyValidation_jnew_0()
end function

