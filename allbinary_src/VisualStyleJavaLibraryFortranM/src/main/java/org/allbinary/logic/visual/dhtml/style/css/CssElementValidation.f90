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
! package org.allbinary.logic.visual.dhtml.style.css
module CssElementValidation_m
  use JR_m
  use LogUtil_m
  use ValidationInterface_m
  use StringMaker_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use CssElementView_m
  implicit none

  type, extends(CssElementView) :: CssElementValidation
  contains
    procedure :: jm_isValid_0 => CssElementValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => CssElementValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => CssElementValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => CssElementValidation_jm_toValidationInfoNode_1
  end type

  ! CssElementValidation used as a ValidationInterface
  type, extends(ValidationInterface) :: CssElementValidation_jas_ValidationInterface
    class(CssElementValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => CssElementValidation_jas_ValidationInterface_jm_isValid_0
    procedure :: jm_validationInfo_0 => CssElementValidation_jas_ValidationInterface_jm_valida_433c1125
    procedure :: jm_toValidationInfoDoc_0 => CssElementValidation_jas_ValidationInterface_jm_toVali_939df19a
    procedure :: jm_toValidationInfoNode_1 => CssElementValidation_jas_ValidationInterface_jm_toVali_f13148a3
  end type


contains

  function CssElementValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssElementValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssElementValidation)
      jresult => object
    class is (CssElementValidation_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function CssElementValidation_jas_ValidationInterface_jnew(object) result(jresult)
    class(CssElementValidation), target :: object
    class(CssElementValidation_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CssElementValidation'
    jresult%jtarget => object
  end function

  recursive function CssElementValidation_jas_ValidationInterface_jm_isValid_0(this) result(jresult)
    class(CssElementValidation_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function CssElementValidation_jas_ValidationInterface_jm_valida_433c1125(this) result(jresult)
    class(CssElementValidation_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function CssElementValidation_jas_ValidationInterface_jm_toVali_939df19a(this) result(jresult)
    class(CssElementValidation_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function CssElementValidation_jas_ValidationInterface_jm_toVali_f13148a3(this, j_document) result(jresult)
    class(CssElementValidation_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function CssElementValidation_jnew_0() result(this)
    class(CssElementValidation), pointer :: this
    allocate(this)
    this%jclass = 'CssElementValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CssElementValidation_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CssElementValidation), pointer :: this
    allocate(this)
    this%jclass = 'CssElementValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CssElementValidation_jm_isValid_0(this) result(jresult)
    class(CssElementValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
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
            associate (jstatic_N69309 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69309%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('CssElementValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            associate (jstatic_N69423 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69423%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('CssElementValidation: ' // JR_toString(j_valid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function CssElementValidation_jm_validationInfo_0(this) result(jresult)
    class(CssElementValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' Css Style is not valid.')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function CssElementValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(CssElementValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CssElementValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(CssElementValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module CssElementValidation_m

function CssElementValidation_jnew_0_jext() result(this)
  use CssElementValidation_m, only: JObject, CssElementValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CssElementValidation_jnew_0()
end function

