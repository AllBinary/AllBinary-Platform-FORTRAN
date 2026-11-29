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
module NewCssValidationView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use CssStyleValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use CssCustomizerView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  implicit none

  type, extends(CssCustomizerView) :: NewCssValidationView
  contains
    procedure :: jm_toXmlDoc_0 => NewCssValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => NewCssValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewCssValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewCssValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewCssValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => NewCssValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => NewCssValidationView_jm_getTransformInfoInterface_0
  end type

  ! NewCssValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewCssValidationView_jas_ValidationComponentInterface
    class(NewCssValidationView), pointer :: jtarget => null()
  end type


contains

  function NewCssValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewCssValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewCssValidationView)
      jresult => object
    class is (NewCssValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewCssValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(NewCssValidationView), target :: object
    class(NewCssValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewCssValidationView'
    jresult%jtarget => object
  end function

  recursive function NewCssValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewCssValidationView), pointer :: this
    allocate(this)
    this%jclass = 'NewCssValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        this%f_styleValidationInterface => CssStyleValidation_jnew_0()
  end function

  recursive function NewCssValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(NewCssValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewCssValidationView_jm_isValid_0(this) result(jresult)
    class(NewCssValidationView), target :: this
    logical :: jresult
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
            block
                jtemp1 => CustomizerUtil_jm_getInstance_0()
                call jtemp1%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_styleValidationInterface))
            end block
            jresult = .true.
            return
  end function

  recursive function NewCssValidationView_jm_validationInfo_0(this) result(jresult)
    class(NewCssValidationView), target :: this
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

  recursive function NewCssValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewCssValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewCssValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewCssValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewCssValidationView_jm_view_0(this) result(jresult)
    class(NewCssValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp4
        jtemp4 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp4%jm_view_1(NewCssValidationView_jas_ValidationComponentInterface_jnew(this))
        return
  end function

  recursive function NewCssValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewCssValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%CssCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewCssValidationView_m

