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
! package views.generic.address.shipping
module SelectValidationView_m
  use JR_m
  use MESSAGES_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  implicit none

  type, extends(ShippingAddressView) :: SelectValidationView
  contains
    procedure :: jm_isValid_0 => SelectValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => SelectValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => SelectValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => SelectValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => SelectValidationView_jm_getTransformInfoInterface_0
  end type

  ! SelectValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: SelectValidationView_jas_ValidationComponentInterface
    class(SelectValidationView), pointer :: jtarget => null()
  end type


contains

  function SelectValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectValidationView)
      jresult => object
    class is (SelectValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function SelectValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(SelectValidationView), target :: object
    class(SelectValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SelectValidationView'
    jresult%jtarget => object
  end function

  recursive function SelectValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(SelectValidationView), pointer :: this
    allocate(this)
    this%jclass = 'SelectValidationView'
        continue ! super()
  end function

  recursive function SelectValidationView_jm_isValid_0(this) result(jresult)
    class(SelectValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function SelectValidationView_jm_validationInfo_0(this) result(jresult)
    class(SelectValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = MESSAGES_jstatic_CONTACTADMIN()
        return
  end function

  recursive function SelectValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(SelectValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(SelectValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(SelectValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module SelectValidationView_m

