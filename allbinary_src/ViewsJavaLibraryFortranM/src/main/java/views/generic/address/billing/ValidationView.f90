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
! package views.generic.address.billing
module ValidationView_m
  use JR_m
  use BillingAddressesEntity_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use BillingAddressesView_m
  use WeblisketSession_m
  implicit none

  type, extends(BillingAddressesView) :: ValidationView
  contains
    procedure :: jm_isValid_0 => ValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => ValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => ValidationView_jm_getTransformInfoInterface_0
  end type

  ! ValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: ValidationView_jas_ValidationComponentInterface
    class(ValidationView), pointer :: jtarget => null()
  end type


contains

  function ValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationView)
      jresult => object
    class is (ValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function ValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(ValidationView), target :: object
    class(ValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ValidationView'
    jresult%jtarget => object
  end function

  recursive function ValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ValidationView), pointer :: this
    allocate(this)
    this%jclass = 'ValidationView'
        continue ! super()
  end function

  recursive function ValidationView_jm_isValid_0(this) result(jresult)
    class(ValidationView), target :: this
    logical :: jresult
    class(BillingAddressesEntity), pointer :: j_billingAddressesEntity
    class(WeblisketSession), pointer :: jtemp1
        jtemp1 => this%jm_getWeblisketSession_0()
        j_billingAddressesEntity => BillingAddressesEntity_jnew_1(jtemp1%jm_getUserName_0())
        this%f_streetAddresses => j_billingAddressesEntity%jm_get_0()
        if ((.not. associated(this%f_streetAddresses))) then
            jresult = .false.
            return
        end if
        if ((this%f_streetAddresses%jm_size_0() < 1)) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function ValidationView_jm_validationInfo_0(this) result(jresult)
    class(ValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'No Billing Addresses to display.<br />'
        return
  end function

  recursive function ValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(ValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%BillingAddressesView%jm_getTransformInfoInterface_0()
        return
  end function
end module ValidationView_m

