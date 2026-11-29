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
! package views.business.context.modules.storefront.customizer.hedges.header
module EditHeaderValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use HeadingValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TopBarView_m
  implicit none

  type, extends(TopBarView) :: EditHeaderValidationView
  contains
    procedure :: jm_isValid_0 => EditHeaderValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditHeaderValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditHeaderValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditHeaderValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditHeaderValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditHeaderValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditHeaderValidationView_jas_ValidationComponentInterface
    class(EditHeaderValidationView), pointer :: jtarget => null()
  end type


contains

  function EditHeaderValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditHeaderValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditHeaderValidationView)
      jresult => object
    class is (EditHeaderValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditHeaderValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditHeaderValidationView), target :: object
    class(EditHeaderValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditHeaderValidationView'
    jresult%jtarget => object
  end function

  recursive function EditHeaderValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditHeaderValidationView), pointer :: this
    allocate(this)
    this%jclass = 'EditHeaderValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditHeaderValidationView_jm_isValid_0(this) result(jresult)
    class(EditHeaderValidationView), target :: this
    logical :: jresult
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
            this%f_heading => HeadingValidation_jnew_1(jtemp1%jm_getViewDataForComponentsInObjectConfig_1(this%jm_getTransformInfoInterface_0()))
            j_isValid = this%f_heading%jm_isValid_0()
            jresult = j_isValid
            return
  end function

  recursive function EditHeaderValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditHeaderValidationView), target :: this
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
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_heading%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditHeaderValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditHeaderValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditHeaderValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditHeaderValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditHeaderValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditHeaderValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%TopBarView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditHeaderValidationView_m

