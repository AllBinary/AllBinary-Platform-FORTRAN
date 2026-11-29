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
module EditCssValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use EditCssStyleValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use CssCustomizerView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(CssCustomizerView) :: EditCssValidationView
  contains
    procedure :: jm_isValid_0 => EditCssValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditCssValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditCssValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditCssValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditCssValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditCssValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditCssValidationView_jas_ValidationComponentInterface
    class(EditCssValidationView), pointer :: jtarget => null()
  end type


contains

  function EditCssValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditCssValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditCssValidationView)
      jresult => object
    class is (EditCssValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditCssValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditCssValidationView), target :: object
    class(EditCssValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditCssValidationView'
    jresult%jtarget => object
  end function

  recursive function EditCssValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditCssValidationView), pointer :: this
    allocate(this)
    this%jclass = 'EditCssValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditCssValidationView_jm_isValid_0(this) result(jresult)
    class(EditCssValidationView), target :: this
    logical :: jresult
    class(Document), pointer :: j_document
    logical :: j_isValid
    class(CustomizerUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => CustomizerUtil_jm_getInstance_0()
            j_document => jtemp1%jm_getViewDataForComponentsInObjectConfig_1(this%jm_getTransformInfoInterface_0())
            this%f_styleValidationInterface => EditCssStyleValidation_jnew_1(j_document)
            j_isValid = this%f_styleValidationInterface%jm_isValid_0()
            jresult = j_isValid
            return
  end function

  recursive function EditCssValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditCssValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_styleValidationInterface%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditCssValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditCssValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditCssValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditCssValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditCssValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditCssValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%CssCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditCssValidationView_m

