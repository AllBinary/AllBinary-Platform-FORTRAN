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
module UpdateValidationView_m
  use JR_m
  use StreetAddress_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  implicit none

  type, extends(ShippingAddressView) :: UpdateValidationView
  contains
    procedure :: jm_isValid_0 => UpdateValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UpdateValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => UpdateValidationView_jm_getTransformInfoInterface_0
  end type

  ! UpdateValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateValidationView_jas_ValidationComponentInterface
    class(UpdateValidationView), pointer :: jtarget => null()
  end type


contains

  function UpdateValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateValidationView)
      jresult => object
    class is (UpdateValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UpdateValidationView), target :: object
    class(UpdateValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateValidationView'
    jresult%jtarget => object
  end function

  recursive function UpdateValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateValidationView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateValidationView'
        continue ! super()
  end function

  recursive function UpdateValidationView_jm_isValid_0(this) result(jresult)
    class(UpdateValidationView), target :: this
    logical :: jresult
        this%f_streetAddress => StreetAddress_jnew_1(this%jm_getRequest_0())
        if (JR_same(this%f_streetAddress%jm_isValid_0(), .false.)) then
            jresult = .false.
            return
        end if
        jresult = this%f_streetAddress%jm_isValid_0()
        return
  end function

  recursive function UpdateValidationView_jm_validationInfo_0(this) result(jresult)
    class(UpdateValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_streetAddress%jm_validationInfo_0()
        return
  end function

  recursive function UpdateValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateValidationView_m

