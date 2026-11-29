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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.title
module TitleNotRequiredValidation_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use ValidationInterface_m
  use StringMaker_m
  use StringValidationUtil_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TitleView_m
  use TitleData_m
  implicit none

  type, extends(TitleView) :: TitleNotRequiredValidation
  contains
    procedure :: jm_isValid_0 => TitleNotRequiredValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => TitleNotRequiredValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => TitleNotRequiredValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => TitleNotRequiredValidation_jm_toValidationInfoNode_1
  end type

  ! TitleNotRequiredValidation used as a ValidationInterface
  type, extends(ValidationInterface) :: TitleNotRequiredValidation_jas_ValidationInterface
    class(TitleNotRequiredValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => TitleNotRequiredValidation_jas_ValidationInterface_jm_isValid_0
    procedure :: jm_validationInfo_0 => TitleNotRequiredValidation_jas_ValidationInterface_jm__30d2f106
    procedure :: jm_toValidationInfoDoc_0 => TitleNotRequiredValidation_jas_ValidationInterface_jm__bc6cd659
    procedure :: jm_toValidationInfoNode_1 => TitleNotRequiredValidation_jas_ValidationInterface_jm__e23efbc4
  end type


contains

  function TitleNotRequiredValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleNotRequiredValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleNotRequiredValidation)
      jresult => object
    class is (TitleNotRequiredValidation_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function TitleNotRequiredValidation_jas_ValidationInterface_jnew(object) result(jresult)
    class(TitleNotRequiredValidation), target :: object
    class(TitleNotRequiredValidation_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TitleNotRequiredValidation'
    jresult%jtarget => object
  end function

  recursive function TitleNotRequiredValidation_jas_ValidationInterface_jm_isValid_0(this) result(jresult)
    class(TitleNotRequiredValidation_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function TitleNotRequiredValidation_jas_ValidationInterface_jm__30d2f106(this) result(jresult)
    class(TitleNotRequiredValidation_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function TitleNotRequiredValidation_jas_ValidationInterface_jm__bc6cd659(this) result(jresult)
    class(TitleNotRequiredValidation_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function TitleNotRequiredValidation_jas_ValidationInterface_jm__e23efbc4(this, j_document) result(jresult)
    class(TitleNotRequiredValidation_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function TitleNotRequiredValidation_jnew_0() result(this)
    class(TitleNotRequiredValidation), pointer :: this
    allocate(this)
    this%jclass = 'TitleNotRequiredValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function TitleNotRequiredValidation_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TitleNotRequiredValidation), pointer :: this
    allocate(this)
    this%jclass = 'TitleNotRequiredValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function TitleNotRequiredValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(TitleNotRequiredValidation), pointer :: this
    allocate(this)
    this%jclass = 'TitleNotRequiredValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function TitleNotRequiredValidation_jm_isValid_0(this) result(jresult)
    class(TitleNotRequiredValidation), target :: this
    logical :: jresult
    logical :: j_valid
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    class(TitleData), pointer :: jtemp3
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
            associate (jstatic_N69684 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69684%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_valid = .true.
            jtemp3 => TitleData_jm_getInstance_0()
            jtemp2 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp2%jm_isValidNotRequired_3(this%jm_getTitle_0(), 0, jtemp3%f_MAXLEN))) then
                j_valid = .false.
            end if
            associate (jstatic_N69971 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69971%jm_contains_1(jtemp4%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Title: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTitle_0())
                jdiscardRef => j_stringBuffer%jm_append_1('End: ')
                jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_valid)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_valid
            return
  end function

  recursive function TitleNotRequiredValidation_jm_validationInfo_0(this) result(jresult)
    class(TitleNotRequiredValidation), target :: this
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
            jdiscardRef => j_stringBuffer%jm_append_1('Title is not valid.')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function TitleNotRequiredValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(TitleNotRequiredValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TitleNotRequiredValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(TitleNotRequiredValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module TitleNotRequiredValidation_m

function TitleNotRequiredValidation_jnew_0_jext() result(this)
  use TitleNotRequiredValidation_m, only: JObject, TitleNotRequiredValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TitleNotRequiredValidation_jnew_0()
end function

