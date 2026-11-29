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
module NewValidationView_m
  use JR_m
  use StreetAddress_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  implicit none

  type, extends(ShippingAddressView) :: NewValidationView
  contains
    procedure :: jm_isValid_0 => NewValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => NewValidationView_jm_getTransformInfoInterface_0
  end type

  ! NewValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewValidationView_jas_ValidationComponentInterface
    class(NewValidationView), pointer :: jtarget => null()
  end type


contains

  function NewValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewValidationView)
      jresult => object
    class is (NewValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(NewValidationView), target :: object
    class(NewValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewValidationView'
    jresult%jtarget => object
  end function

  recursive function NewValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewValidationView), pointer :: this
    allocate(this)
    this%jclass = 'NewValidationView'
        continue ! super()
  end function

  recursive function NewValidationView_jm_isValid_0(this) result(jresult)
    class(NewValidationView), target :: this
    logical :: jresult
        this%f_streetAddress => StreetAddress_jnew_0()
        jresult = .true.
        return
  end function

  recursive function NewValidationView_jm_validationInfo_0(this) result(jresult)
    class(NewValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Please contact the administrator.'
        return
  end function

  recursive function NewValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewValidationView_m

