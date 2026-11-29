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
! package org.allbinary.logic.visual.dhtml.style.css.property.font
module FontFamilyValidation_m
  use JR_m
  use LogUtil_m
  use ValidationInterface_m
  use StringMaker_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use FontFamilyView_m
  implicit none

  type, extends(FontFamilyView) :: FontFamilyValidation
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_isValid_0 => FontFamilyValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => FontFamilyValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => FontFamilyValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => FontFamilyValidation_jm_toValidationInfoNode_1
  end type

  ! FontFamilyValidation used as a ValidationInterface
  type, extends(ValidationInterface) :: FontFamilyValidation_jas_ValidationInterface
    class(FontFamilyValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => FontFamilyValidation_jas_ValidationInterface_jm_isValid_0
    procedure :: jm_validationInfo_0 => FontFamilyValidation_jas_ValidationInterface_jm_valida_81a31abf
    procedure :: jm_toValidationInfoDoc_0 => FontFamilyValidation_jas_ValidationInterface_jm_toVali_9ffed840
    procedure :: jm_toValidationInfoNode_1 => FontFamilyValidation_jas_ValidationInterface_jm_toVali_70ed36bd
  end type


contains

  function FontFamilyValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FontFamilyValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FontFamilyValidation)
      jresult => object
    class is (FontFamilyValidation_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function FontFamilyValidation_jas_ValidationInterface_jnew(object) result(jresult)
    class(FontFamilyValidation), target :: object
    class(FontFamilyValidation_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'FontFamilyValidation'
    jresult%jtarget => object
  end function

  recursive function FontFamilyValidation_jas_ValidationInterface_jm_isValid_0(this) result(jresult)
    class(FontFamilyValidation_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function FontFamilyValidation_jas_ValidationInterface_jm_valida_81a31abf(this) result(jresult)
    class(FontFamilyValidation_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function FontFamilyValidation_jas_ValidationInterface_jm_toVali_9ffed840(this) result(jresult)
    class(FontFamilyValidation_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function FontFamilyValidation_jas_ValidationInterface_jm_toVali_70ed36bd(this, j_document) result(jresult)
    class(FontFamilyValidation_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function FontFamilyValidation_jnew_0() result(this)
    class(FontFamilyValidation), pointer :: this
    allocate(this)
    this%jclass = 'FontFamilyValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function FontFamilyValidation_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(FontFamilyValidation), pointer :: this
    allocate(this)
    this%jclass = 'FontFamilyValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function FontFamilyValidation_jm_isValid_0(this) result(jresult)
    class(FontFamilyValidation), target :: this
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
            associate (jstatic_N69342 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69342%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('FontFamilyValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            associate (jstatic_N69456 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69456%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('CssValidation: ' // JR_toString(j_valid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function FontFamilyValidation_jm_validationInfo_0(this) result(jresult)
    class(FontFamilyValidation), target :: this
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
            jdiscardRef => j_stringBuffer%jm_append_1('Css Font Family Property Validation Error')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function FontFamilyValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(FontFamilyValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function FontFamilyValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(FontFamilyValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module FontFamilyValidation_m

function FontFamilyValidation_jnew_0_jext() result(this)
  use FontFamilyValidation_m, only: JObject, FontFamilyValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FontFamilyValidation_jnew_0()
end function

