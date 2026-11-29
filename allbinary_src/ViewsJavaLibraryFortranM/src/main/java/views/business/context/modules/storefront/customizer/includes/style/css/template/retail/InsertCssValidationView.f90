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
! package views.business.context.modules.storefront.customizer.includes.style.css.template.retail
module InsertCssValidationView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use NameSpaceRequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use CssStyleValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use StoreCustomizerComponentUtil_m
  use CssCustomizerView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(CssCustomizerView) :: InsertCssValidationView
  contains
    procedure :: jm_toXmlDoc_0 => InsertCssValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => InsertCssValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertCssValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertCssValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertCssValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => InsertCssValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => InsertCssValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertCssValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertCssValidationView_jas_ValidationComponentInterface
    class(InsertCssValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertCssValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertCssValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertCssValidationView)
      jresult => object
    class is (InsertCssValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function InsertCssValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(InsertCssValidationView), target :: object
    class(InsertCssValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertCssValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertCssValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertCssValidationView), pointer :: this
    class(HashMap), pointer :: j_requestHashMap
    class(NameSpaceRequestParams), pointer :: jtemp1
    allocate(this)
    this%jclass = 'InsertCssValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        jtemp1 => NameSpaceRequestParams_jnew_1(this%jm_getPageContext_0())
        j_requestHashMap => jtemp1%jm_toHashMap_0()
        this%f_styleValidationInterface => CssStyleValidation_jnew_1(j_requestHashMap)
  end function

  recursive function InsertCssValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertCssValidationView_jm_isValid_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(CustomizerUtil), pointer :: jtemp3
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
            associate (jstatic_N71165 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71165%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Started Validation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            if (JR_same(j_isValid, .true.)) then
                jtemp3 => CustomizerUtil_jm_getInstance_0()
                call jtemp3%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_styleValidationInterface))
            end if
            jresult = j_isValid
            return
  end function

  recursive function InsertCssValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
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

  recursive function InsertCssValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertCssValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertCssValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertCssValidationView_jm_view_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StoreCustomizerComponentUtil), pointer :: jtemp6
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
            jtemp6 => StoreCustomizerComponentUtil_jm_getInstance_0()
            jresult = jtemp6%jm_generate_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            return
  end function

  recursive function InsertCssValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertCssValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%CssCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertCssValidationView_m

