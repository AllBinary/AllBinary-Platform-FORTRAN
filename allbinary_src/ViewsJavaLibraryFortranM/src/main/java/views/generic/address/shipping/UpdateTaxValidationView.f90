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
module UpdateTaxValidationView_m
  use JR_m
  use BasicArrayList_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use ShippingAddressData_m
  use StreetAddress_m
  use TaxFactory_m
  use ShippingAddressesEntity_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  use WeblisketSession_m
  use String_m
  implicit none

  type, extends(ShippingAddressView) :: UpdateTaxValidationView
  contains
    procedure :: jm_isValid_0 => UpdateTaxValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UpdateTaxValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateTaxValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateTaxValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => UpdateTaxValidationView_jm_getTransformInfoInterface_0
  end type

  ! UpdateTaxValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateTaxValidationView_jas_ValidationComponentInterface
    class(UpdateTaxValidationView), pointer :: jtarget => null()
  end type


contains

  function UpdateTaxValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateTaxValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateTaxValidationView)
      jresult => object
    class is (UpdateTaxValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateTaxValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UpdateTaxValidationView), target :: object
    class(UpdateTaxValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateTaxValidationView'
    jresult%jtarget => object
  end function

  recursive function UpdateTaxValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateTaxValidationView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateTaxValidationView'
        continue ! super()
  end function

  recursive function UpdateTaxValidationView_jm_isValid_0(this) result(jresult)
    class(UpdateTaxValidationView), target :: this
    logical :: jresult
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(ShippingAddressesEntity), pointer :: j_billingAddressesEntity
    class(BasicArrayList), pointer :: j_streetAddressList
    integer(4) :: j_count
    integer(4) :: j_size
    class(StreetAddress), pointer :: j_aStreetAddress
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp1
    class(TaxModuleInterface), pointer :: jtemp2
    class(TaxFactory), pointer :: jtemp3
    class(WeblisketSession), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
        this%f_streetAddress => StreetAddress_jnew_1(this%jm_getRequest_0())
        jtemp1 => this%jm_getTransformInfoInterface_0()
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp1%jm_getStoreName_0())
        jtemp3 => TaxFactory_jm_getInstance_0()
        jtemp2 => jtemp3%jm_getInstance_2(this%f_abeClientInformation, j_storeFrontInterface)
        if (JR_same(jtemp2%jm_isValid_2(this%f_streetAddress, j_storeFrontInterface), .false.)) then
            jresult = .false.
            return
        end if
        jtemp4 => this%jm_getWeblisketSession_0()
        j_billingAddressesEntity => ShippingAddressesEntity_jnew_1(jtemp4%jm_getUserName_0())
        j_streetAddressList => j_billingAddressesEntity%jm_get_0()
        if ((.not. associated(j_streetAddressList))) then
            jresult = .false.
            return
        end if
        j_count = 0
        j_size = j_streetAddressList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_aStreetAddress => StreetAddress_jcast(j_streetAddressList%jm_get_1(j_index))
            jtemp5 = j_aStreetAddress%jm_getName_0()
            if ((JR_compareTo(jtemp5, ShippingAddressData_jstatic_TAX()) == 0)) then
                j_count = j_count + 1
            end if
            j_index = j_index + 1
        end do
        if ((j_count /= 1)) then
            jresult = .false.
        return
        end if
        jresult = .true.
        return
  end function

  recursive function UpdateTaxValidationView_jm_validationInfo_0(this) result(jresult)
    class(UpdateTaxValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Unable to update tax location.'
        return
  end function

  recursive function UpdateTaxValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateTaxValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateTaxValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateTaxValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateTaxValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateTaxValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateTaxValidationView_m

