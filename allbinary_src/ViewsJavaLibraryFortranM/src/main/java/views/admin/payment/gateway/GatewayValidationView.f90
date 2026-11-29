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
! package views.admin.payment.gateway
module GatewayValidationView_m
  use JR_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use Boolean_m
  use GatewayView_m
  implicit none

  type, extends(HttpStoreComponentView) :: GatewayValidationView
  contains
    procedure :: jm_isValid_0 => GatewayValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => GatewayValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => GatewayValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => GatewayValidationView_jm_validationInfo_0
    procedure :: jm_toXmlDoc_0 => GatewayValidationView_jm_toXmlDoc_0
    procedure :: jm_toXmlNode_1 => GatewayValidationView_jm_toXmlNode_1
    procedure :: jm_view_0 => GatewayValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => GatewayValidationView_jm_getTransformInfoInterface_0
  end type

  ! GatewayValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: GatewayValidationView_jas_ValidationComponentInterface
    class(GatewayValidationView), pointer :: jtarget => null()
  end type


contains

  function GatewayValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GatewayValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GatewayValidationView)
      jresult => object
    class is (GatewayValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function GatewayValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(GatewayValidationView), target :: object
    class(GatewayValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GatewayValidationView'
    jresult%jtarget => object
  end function

  recursive function GatewayValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GatewayValidationView), pointer :: this
    allocate(this)
    this%jclass = 'GatewayValidationView'
        continue ! super()
  end function

  recursive function GatewayValidationView_jm_isValid_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function GatewayValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GatewayValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(GatewayValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GatewayValidationView_jm_validationInfo_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function GatewayValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GatewayValidationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GatewayValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GatewayValidationView_jm_view_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(GatewayView), pointer :: jtemp1
        jtemp1 => GatewayView_jnew_1(this%jm_getTransformInfoInterface_0())
        jresult = jtemp1%jm_view_0()
        return
  end function

  recursive function GatewayValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(GatewayValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module GatewayValidationView_m

