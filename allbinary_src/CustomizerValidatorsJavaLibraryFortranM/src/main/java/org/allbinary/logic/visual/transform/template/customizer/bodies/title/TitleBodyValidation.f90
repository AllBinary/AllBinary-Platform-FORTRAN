!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 leIIgal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.logic.visual.transform.template.customizer.bodies.title
module TitleBodyValidation_m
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
  use BodyData_m
  use TitleData_m
  use TitleNotRequiredValidation_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: TitleBodyValidation
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_body
    class(TitleNotRequiredValidation), pointer :: f_titleValidation => null()
  contains
    procedure :: jm_getFormData_1 => TitleBodyValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => TitleBodyValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => TitleBodyValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => TitleBodyValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => TitleBodyValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => TitleBodyValidation_jm_toXmlNode_1
  end type

  ! TitleBodyValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: TitleBodyValidation_jas_DomNodeInterface
    class(TitleBodyValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => TitleBodyValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function TitleBodyValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleBodyValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleBodyValidation)
      jresult => object
    class is (TitleBodyValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function TitleBodyValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(TitleBodyValidation), target :: object
    class(TitleBodyValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TitleBodyValidation'
    jresult%jtarget => object
  end function

  recursive function TitleBodyValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TitleBodyValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function TitleBodyValidation_jnew_0() result(this)
    class(TitleBodyValidation), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TitleBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N70374 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70374%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_body = j_stringUtil%f_EMPTY_STRING
        this%f_titleValidation => TitleNotRequiredValidation_jnew_0()
  end function

  recursive function TitleBodyValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(TitleBodyValidation), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_aBodyNode
    class(Node), pointer :: j_aBodyValueNode
    class(Node), pointer :: j_titleNode
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(BodyData), pointer :: jtemp3
    class(TitleData), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TitleBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N70643 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70643%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, 'Constructor(document)')
        end if
        end associate
        jtemp3 => BodyData_jm_getInstance_0()
        j_nodeList => j_document%jm_getElementsByTagName_1(jtemp3%f_NAME)
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_aBodyNode => j_nodeList%jm_item_1(j_index)
            j_aBodyValueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_aBodyNode%jm_getChildNodes_0())
            this%f_body = DomNodeHelper_jm_getTextNodeValue_1(j_aBodyValueNode)
            jtemp4 => TitleData_jm_getInstance_0()
            j_titleNode => DomSearchHelper_jm_getNode_2(jtemp4%f_NAME, j_aBodyNode%jm_getChildNodes_0())
            this%f_titleValidation => TitleNotRequiredValidation_jnew_1(j_titleNode)
            if ((j_index > 1)) then
                associate (jstatic_N71168 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71168%jm_contains_1(jtemp5%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('To Many Body Nodes', this, this%f_commonStrings%f_CONSTRUCTOR)
                end if
                end associate
            end if
            j_index = j_index + 1
        end do
  end function

  recursive function TitleBodyValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(TitleBodyValidation), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TitleBodyValidation'
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N71412 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71412%jm_contains_1(jtemp6%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'Constructor(hashmap)')
        end if
        end associate
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine TitleBodyValidation_jm_getFormData_1(this, j_hashMap)
    class(TitleBodyValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(BodyData), pointer :: jtemp7
        jtemp7 => BodyData_jm_getInstance_0()
        this%f_body = JR_toString(j_hashMap%jm_get_1(jtemp7%f_NAME))
        this%f_titleValidation => TitleNotRequiredValidation_jnew_1(j_hashMap)
  end subroutine

  recursive function TitleBodyValidation_jm_isValid_0(this) result(jresult)
    class(TitleBodyValidation), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(StringValidationUtil), pointer :: jtemp9
    class(BodyData), pointer :: jtemp10
    logical :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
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
            associate (jstatic_N71830 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71830%jm_contains_1(jtemp8%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('TitleBodyValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp10 => BodyData_jm_getInstance_0()
            jtemp9 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp9%jm_isValidNotRequired_3(this%f_body, jtemp10%f_MIN, AbSqlData_jstatic_MAXBLOB()))) then
                j_isValid = .false.
            end if
            jtemp11 = this%f_titleValidation%jm_isValid_0()
            if ((.not. jtemp11)) then
                j_isValid = .false.
            end if
            associate (jstatic_N72147 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72147%jm_contains_1(jtemp12%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TitleBodyValidation: ' // JR_toString(j_isValid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function TitleBodyValidation_jm_validationInfo_0(this) result(jresult)
    class(TitleBodyValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BodyData), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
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
                jtemp14 => BodyData_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp14%f_MIN)
                jdiscardRef => j_stringBuffer%jm_append_1(' or > ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(AbSqlData_jstatic_MAXBLOB())
            end block
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function TitleBodyValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(TitleBodyValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TitleBodyValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(TitleBodyValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TitleBodyValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TitleBodyValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(BodyData), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N72987 => LogConfigTypes_jstatic_LOGGING())
        jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72987%jm_contains_1(jtemp16%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Title Body: ' // this%f_body), this, 'toXmlNode(document)')
        end if
        end associate
        jtemp17 => BodyData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp17%f_NAME, this%f_body)
        call j_node%jm_appendChild_1(this%f_titleValidation%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module TitleBodyValidation_m

function TitleBodyValidation_jnew_0_jext() result(this)
  use TitleBodyValidation_m, only: JObject, TitleBodyValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TitleBodyValidation_jnew_0()
end function

