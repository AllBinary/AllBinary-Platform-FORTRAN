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
! package views.business.context.modules.storefront.customizer.includes.style.theme
module InsertThemeValidationView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use NameSpaceRequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use ThemeValidation_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use StoreCustomizerComponentUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ThemeCustomizerView_m
  implicit none

  type, extends(ThemeCustomizerView) :: InsertThemeValidationView
    class(HashMap), pointer :: f_requestHashMap => null()
  contains
    procedure :: jm_toXmlDoc_0 => InsertThemeValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => InsertThemeValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertThemeValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertThemeValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertThemeValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => InsertThemeValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => InsertThemeValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertThemeValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertThemeValidationView_jas_ValidationComponentInterface
    class(InsertThemeValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertThemeValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertThemeValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertThemeValidationView)
      jresult => object
    class is (InsertThemeValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function InsertThemeValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(InsertThemeValidationView), target :: object
    class(InsertThemeValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertThemeValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertThemeValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertThemeValidationView), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(NameSpaceRequestParams), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InsertThemeValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        associate (jstatic_N71034 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71034%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, 'started')
        end if
        end associate
        jtemp2 => NameSpaceRequestParams_jnew_1(this%jm_getPageContext_0())
        this%f_requestHashMap => jtemp2%jm_toHashMap_0()
        associate (jstatic_N71202 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71202%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, 'begin loading theme')
        end if
        end associate
  end function

  recursive function InsertThemeValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertThemeValidationView_jm_isValid_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(ThemeValidation), pointer :: j_themeValidation
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(CustomizerUtil), pointer :: jtemp5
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
            j_isValid = .true.
            associate (jstatic_N71468 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71468%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Started Validation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_themeValidation => ThemeValidation_jnew_2(this%jm_getTransformInfoInterface_0(), this%f_requestHashMap)
            if (JR_same(j_themeValidation%jm_isValid_0(), .false.)) then
                j_isValid = .false.
            end if
            this%f_validationInterface => j_themeValidation%jm_getCssStyleValidation_0()
            j_isValid = this%f_validationInterface%jm_isValid_0()
            if (JR_same(j_isValid, .true.)) then
                jtemp5 => CustomizerUtil_jm_getInstance_0()
                call jtemp5%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_validationInterface))
            end if
            jresult = j_isValid
            return
  end function

  recursive function InsertThemeValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp7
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

  recursive function InsertThemeValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertThemeValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertThemeValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertThemeValidationView_jm_view_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StoreCustomizerComponentUtil), pointer :: jtemp8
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
            jtemp8 => StoreCustomizerComponentUtil_jm_getInstance_0()
            jresult = jtemp8%jm_generate_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            return
  end function

  recursive function InsertThemeValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertThemeValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ThemeCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertThemeValidationView_m

