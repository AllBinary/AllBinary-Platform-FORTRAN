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
! package views.admin.payment.gateways
module SelectExistingValidationView_m
  use JR_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use Boolean_m
  use SelectExistingView_m
  implicit none

  type, extends(HttpStoreComponentView) :: SelectExistingValidationView
  contains
    procedure :: jm_isValid_0 => SelectExistingValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => SelectExistingValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => SelectExistingValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => SelectExistingValidationView_jm_validationInfo_0
    procedure :: jm_toXmlDoc_0 => SelectExistingValidationView_jm_toXmlDoc_0
    procedure :: jm_toXmlNode_1 => SelectExistingValidationView_jm_toXmlNode_1
    procedure :: jm_view_0 => SelectExistingValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => SelectExistingValidationView_jm_getTransformInfoInterface_0
  end type

  ! SelectExistingValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: SelectExistingValidationView_jas_ValidationComponentInterface
    class(SelectExistingValidationView), pointer :: jtarget => null()
  end type


contains

  function SelectExistingValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectExistingValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectExistingValidationView)
      jresult => object
    class is (SelectExistingValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function SelectExistingValidationView_jas_ValidationComponentIn_3a0c9d03(object) result(jresult)
    class(SelectExistingValidationView), target :: object
    class(SelectExistingValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SelectExistingValidationView'
    jresult%jtarget => object
  end function

  recursive function SelectExistingValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(SelectExistingValidationView), pointer :: this
    allocate(this)
    this%jclass = 'SelectExistingValidationView'
        continue ! super()
  end function

  recursive function SelectExistingValidationView_jm_isValid_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function SelectExistingValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectExistingValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(SelectExistingValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectExistingValidationView_jm_validationInfo_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function SelectExistingValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectExistingValidationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(SelectExistingValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectExistingValidationView_jm_view_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(SelectExistingView), pointer :: jtemp1
        jtemp1 => SelectExistingView_jnew_1(this%jm_getTransformInfoInterface_0())
        jresult = jtemp1%jm_view_0()
        return
  end function

  recursive function SelectExistingValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(SelectExistingValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module SelectExistingValidationView_m

