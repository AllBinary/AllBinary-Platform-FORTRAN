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
! package views.business.context.modules.storefront.customizer.bodies.generic
module EditGenericBodyValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use GenericBodyValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use GenericBodyCustomizerView_m
  implicit none

  type, extends(GenericBodyCustomizerView) :: EditGenericBodyValidationView
  contains
    procedure :: jm_isValid_0 => EditGenericBodyValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditGenericBodyValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditGenericBodyValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditGenericBodyValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditGenericBodyValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditGenericBodyValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditGenericBodyValidationView_jas_ValidationComponentInterface
    class(EditGenericBodyValidationView), pointer :: jtarget => null()
  end type


contains

  function EditGenericBodyValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditGenericBodyValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditGenericBodyValidationView)
      jresult => object
    class is (EditGenericBodyValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditGenericBodyValidationView_jas_ValidationComponentI_92ac05cb(object) result(jresult)
    class(EditGenericBodyValidationView), target :: object
    class(EditGenericBodyValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditGenericBodyValidationView'
    jresult%jtarget => object
  end function

  recursive function EditGenericBodyValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditGenericBodyValidationView), pointer :: this
    allocate(this)
    this%jclass = 'EditGenericBodyValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditGenericBodyValidationView_jm_isValid_0(this) result(jresult)
    class(EditGenericBodyValidationView), target :: this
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
            this%f_body = GenericBodyValidation_jnew_1(j_document)
            j_isValid = this%f_body%jm_isValid_0()
            jresult = j_isValid
            return
  end function

  recursive function EditGenericBodyValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditGenericBodyValidationView), target :: this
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
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_body%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditGenericBodyValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditGenericBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditGenericBodyValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditGenericBodyValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditGenericBodyValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditGenericBodyValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%GenericBodyCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditGenericBodyValidationView_m

