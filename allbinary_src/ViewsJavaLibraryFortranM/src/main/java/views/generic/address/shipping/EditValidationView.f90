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
module EditValidationView_m
  use JR_m
  use StreetAddressData_m
  use ShippingAddressesEntity_m
  use ValidationComponentInterface_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Integer_m
  use Boolean_m
  use ShippingAddressView_m
  use WeblisketSession_m
  implicit none

  type, extends(ShippingAddressView) :: EditValidationView
    character(len=:), allocatable :: f_value
  contains
    procedure :: jm_isValid_0 => EditValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditValidationView_jas_ValidationComponentInterface
    class(EditValidationView), pointer :: jtarget => null()
  end type


contains

  function EditValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditValidationView)
      jresult => object
    class is (EditValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditValidationView), target :: object
    class(EditValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditValidationView'
    jresult%jtarget => object
  end function

  recursive function EditValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditValidationView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(JObject), pointer :: jtemp1
    class(PageContext), pointer :: jtemp2
    allocate(this)
    this%jclass = 'EditValidationView'
    this%f_value = ''
    
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp2 => j_httpTransformInfoInterface%jm_getPageContext_0()
        jtemp1 => jtemp2%jm_getRequest_0()
        this%f_value = jtemp1%jm_getParameter_1(StreetAddressData_jstatic_ID())
  end function

  recursive function EditValidationView_jm_isValid_0(this) result(jresult)
    class(EditValidationView), target :: this
    logical :: jresult
    class(ShippingAddressesEntity), pointer :: j_billingAddressesEntity
    class(WeblisketSession), pointer :: jtemp3
    class(WeblisketSession), pointer :: jtemp4
        jtemp3 => this%jm_getWeblisketSession_0()
        if (.true.) then
            jresult = .false.
            return
        end if
        jtemp4 => this%jm_getWeblisketSession_0()
        j_billingAddressesEntity => ShippingAddressesEntity_jnew_1(jtemp4%jm_getUserName_0())
        this%f_streetAddress => j_billingAddressesEntity%jm_get_1(this%f_value)
        if ((.not. associated(this%f_streetAddress))) then
            jresult = .false.
            return
        end if
        jresult = this%f_streetAddress%jm_isValid_0()
        return
  end function

  recursive function EditValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_streetAddress%jm_validationInfo_0()
        return
  end function

  recursive function EditValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationView_m

