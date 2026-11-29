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
module AddValidationView_m
  use JR_m
  use StreetAddress_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  implicit none

  type, extends(ShippingAddressView) :: AddValidationView
  contains
    procedure :: jm_isValid_0 => AddValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => AddValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => AddValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => AddValidationView_jm_getTransformInfoInterface_0
  end type

  ! AddValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddValidationView_jas_ValidationComponentInterface
    class(AddValidationView), pointer :: jtarget => null()
  end type


contains

  function AddValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AddValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AddValidationView)
      jresult => object
    class is (AddValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AddValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(AddValidationView), target :: object
    class(AddValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AddValidationView'
    jresult%jtarget => object
  end function

  recursive function AddValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AddValidationView), pointer :: this
    allocate(this)
    this%jclass = 'AddValidationView'
        continue ! super()
  end function

  recursive function AddValidationView_jm_isValid_0(this) result(jresult)
    class(AddValidationView), target :: this
    logical :: jresult
        this%f_streetAddress => StreetAddress_jnew_1(this%jm_getRequest_0())
        if (JR_same(this%f_streetAddress%jm_isValid_0(), .false.)) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function AddValidationView_jm_validationInfo_0(this) result(jresult)
    class(AddValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_streetAddress%jm_validationInfo_0()
        return
  end function

  recursive function AddValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AddValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AddValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddValidationView_m

