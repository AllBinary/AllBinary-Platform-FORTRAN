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
! package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
module CssStyleValidation_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeInterface_m
  use LogUtil_m
  use Validation_m
  use ValidationInterface_m
  use StringMaker_m
  use StyleData_m
  use StylesData_m
  use StylesValidationFactory_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use Boolean_m
  implicit none

  type, extends(Validation) :: CssStyleValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_cssStyleElementVector => null()
  contains
    procedure :: jm_isValid_0 => CssStyleValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => CssStyleValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => CssStyleValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => CssStyleValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => CssStyleValidation_jm_toXmlNode_1
  end type

  ! CssStyleValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: CssStyleValidation_jas_DomNodeInterface
    class(CssStyleValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => CssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function CssStyleValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssStyleValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssStyleValidation)
      jresult => object
    class is (CssStyleValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function CssStyleValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(CssStyleValidation), target :: object
    class(CssStyleValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CssStyleValidation'
    jresult%jtarget => object
  end function

  recursive function CssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssStyleValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function CssStyleValidation_jnew_0() result(this)
    class(CssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'CssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_cssStyleElementVector => BasicArrayListD_jnew_0()
  end function

  recursive function CssStyleValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(CssStyleValidation), pointer :: this
    class(StylesValidationFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'CssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp1 => StylesValidationFactory_jm_getInstance_0()
        this%f_cssStyleElementVector => jtemp1%jm_getInstance_1(j_document)
  end function

  recursive function CssStyleValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(CssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'CssStyleValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_cssStyleElementVector => StylesValidationFactory_jm_getInstance_1(j_hashMap)
  end function

  recursive function CssStyleValidation_jm_isValid_0(this) result(jresult)
    class(CssStyleValidation), target :: this
    logical :: jresult
    logical :: j_isValid
    integer(4) :: j_size
    class(ValidationInterface), pointer :: j_styleValidationInterface
    integer(4) :: j_i
    class(LogConfigTypeFactory), pointer :: jtemp2
    logical :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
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
            j_isValid = .true.
            associate (jstatic_N70765 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70765%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_size = this%f_cssStyleElementVector%jm_size_0()
            j_i = 0
            do while ((j_i < j_size))
                j_styleValidationInterface => ValidationInterface_jcast(this%f_cssStyleElementVector%jm_get_1(j_i))
                jtemp3 = j_styleValidationInterface%jm_isValid_0()
                if ((.not. jtemp3)) then
                    j_isValid = .false.
                end if
                j_i = j_i + 1
            end do
            associate (jstatic_N71152 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71152%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('End: ' // JR_toString(j_isValid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function CssStyleValidation_jm_validationInfo_0(this) result(jresult)
    class(CssStyleValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function CssStyleValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(CssStyleValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CssStyleValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(CssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CssStyleValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_styleNode
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_styleDomNodeInterface
    integer(4) :: j_i
    class(StylesData), pointer :: jtemp7
    class(StyleData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StylesData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp7%f_NAME)
        jtemp8 => StyleData_jm_getInstance_0()
        j_styleNode => j_document%jm_createElement_1(jtemp8%f_NAME)
        call j_node%jm_appendChild_1(j_styleNode)
        j_size = this%f_cssStyleElementVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_styleDomNodeInterface => DomNodeInterface_jcast(this%f_cssStyleElementVector%jm_get_1(j_i))
            call j_styleNode%jm_appendChild_1(j_styleDomNodeInterface%jm_toXmlNode_1(j_document))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module CssStyleValidation_m

function CssStyleValidation_jnew_0_jext() result(this)
  use CssStyleValidation_m, only: JObject, CssStyleValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CssStyleValidation_jnew_0()
end function

