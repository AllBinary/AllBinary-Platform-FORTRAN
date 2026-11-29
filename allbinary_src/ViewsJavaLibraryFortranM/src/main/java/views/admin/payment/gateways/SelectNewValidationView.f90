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
module SelectNewValidationView_m
  use JR_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use Boolean_m
  use SelectNewView_m
  implicit none

  type, extends(HttpStoreComponentView) :: SelectNewValidationView
  contains
    procedure :: jm_isValid_0 => SelectNewValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => SelectNewValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => SelectNewValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => SelectNewValidationView_jm_validationInfo_0
    procedure :: jm_toXmlDoc_0 => SelectNewValidationView_jm_toXmlDoc_0
    procedure :: jm_toXmlNode_1 => SelectNewValidationView_jm_toXmlNode_1
    procedure :: jm_view_0 => SelectNewValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => SelectNewValidationView_jm_getTransformInfoInterface_0
  end type

  ! SelectNewValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: SelectNewValidationView_jas_ValidationComponentInterface
    class(SelectNewValidationView), pointer :: jtarget => null()
  end type


contains

  function SelectNewValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectNewValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectNewValidationView)
      jresult => object
    class is (SelectNewValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function SelectNewValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(SelectNewValidationView), target :: object
    class(SelectNewValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SelectNewValidationView'
    jresult%jtarget => object
  end function

  recursive function SelectNewValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(SelectNewValidationView), pointer :: this
    allocate(this)
    this%jclass = 'SelectNewValidationView'
        continue ! super()
  end function

  recursive function SelectNewValidationView_jm_isValid_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function SelectNewValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectNewValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(SelectNewValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectNewValidationView_jm_validationInfo_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function SelectNewValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectNewValidationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(SelectNewValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectNewValidationView_jm_view_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(SelectNewView), pointer :: jtemp1
        jtemp1 => SelectNewView_jnew_1(this%jm_getTransformInfoInterface_0())
        jresult = jtemp1%jm_view_0()
        return
  end function

  recursive function SelectNewValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(SelectNewValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module SelectNewValidationView_m

