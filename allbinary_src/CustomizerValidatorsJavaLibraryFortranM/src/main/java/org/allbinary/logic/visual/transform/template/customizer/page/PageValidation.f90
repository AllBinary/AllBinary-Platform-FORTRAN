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
! package org.allbinary.logic.visual.transform.template.customizer.page
module PageValidation_m
  use JR_m
  use HashMap_m
  use PageData_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use TitleData_m
  use TitleValidation_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: PageValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(TitleValidation), pointer :: f_title => null()
  contains
    procedure :: jm_getFormData_1 => PageValidation_jm_getFormData_1
    procedure :: jm_isValid_0 => PageValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => PageValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => PageValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => PageValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => PageValidation_jm_toXmlNode_1
  end type

  ! PageValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: PageValidation_jas_DomNodeInterface
    class(PageValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => PageValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function PageValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PageValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PageValidation)
      jresult => object
    class is (PageValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function PageValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(PageValidation), target :: object
    class(PageValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PageValidation'
    jresult%jtarget => object
  end function

  recursive function PageValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PageValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function PageValidation_jnew_0() result(this)
    class(PageValidation), pointer :: this
    allocate(this)
    this%jclass = 'PageValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_title => TitleValidation_jnew_0()
  end function

  recursive function PageValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(PageValidation), pointer :: this
    class(Node), pointer :: j_node
    class(TitleData), pointer :: jtemp1
    class(PageData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'PageValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp2 => PageData_jm_getInstance_0()
        jtemp1 => TitleData_jm_getInstance_0()
        j_node => DomSearchHelper_jm_getNode_2(jtemp1%f_NAME, j_document%jm_getElementsByTagName_1(jtemp2%f_NAME))
        this%f_title => TitleValidation_jnew_1(j_node)
  end function

  recursive function PageValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageValidation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PageValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine PageValidation_jm_getFormData_1(this, j_hashMap)
    class(PageValidation), target :: this
    class(HashMap), target, optional :: j_hashMap
        this%f_title => TitleValidation_jnew_1(j_hashMap)
  end subroutine

  recursive function PageValidation_jm_isValid_0(this) result(jresult)
    class(PageValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp3
    logical :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            associate (jstatic_N70077 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70077%jm_contains_1(jtemp3%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('PageValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp4 = this%f_title%jm_isValid_0()
            if ((.not. jtemp4)) then
                j_valid = .false.
            end if
            associate (jstatic_N70267 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70267%jm_contains_1(jtemp5%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('PageValidation: ' // JR_toString(j_valid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function PageValidation_jm_validationInfo_0(this) result(jresult)
    class(PageValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    logical :: jtemp7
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
            j_stringBuffer => StringMaker_jnew_0()
            jtemp7 = this%f_title%jm_isValid_0()
            if ((.not. jtemp7)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_title%jm_validationInfo_0())
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function PageValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(PageValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function PageValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(PageValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function PageValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PageValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(PageData), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => PageData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp9%f_NAME)
        call j_node%jm_appendChild_1(this%f_title%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module PageValidation_m

function PageValidation_jnew_0_jext() result(this)
  use PageValidation_m, only: JObject, PageValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PageValidation_jnew_0()
end function

