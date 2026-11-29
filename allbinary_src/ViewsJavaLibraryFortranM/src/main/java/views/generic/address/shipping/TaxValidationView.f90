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
module TaxValidationView_m
  use JR_m
  use BasicArrayList_m
  use ShippingAddressData_m
  use StreetAddress_m
  use ShippingAddressesEntity_m
  use ValidationComponentInterface_m
  use StringUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use ShippingAddressView_m
  use WeblisketSession_m
  use String_m
  implicit none

  type, extends(ShippingAddressView) :: TaxValidationView
  contains
    procedure :: jm_isValid_0 => TaxValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => TaxValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => TaxValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => TaxValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => TaxValidationView_jm_getTransformInfoInterface_0
  end type

  ! TaxValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: TaxValidationView_jas_ValidationComponentInterface
    class(TaxValidationView), pointer :: jtarget => null()
  end type


contains

  function TaxValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TaxValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TaxValidationView)
      jresult => object
    class is (TaxValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function TaxValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(TaxValidationView), target :: object
    class(TaxValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TaxValidationView'
    jresult%jtarget => object
  end function

  recursive function TaxValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TaxValidationView), pointer :: this
    allocate(this)
    this%jclass = 'TaxValidationView'
        continue ! super()
  end function

  recursive function TaxValidationView_jm_isValid_0(this) result(jresult)
    class(TaxValidationView), target :: this
    logical :: jresult
    class(ShippingAddressesEntity), pointer :: j_billingAddressesEntity
    class(BasicArrayList), pointer :: j_streetAddressList
    integer(4) :: j_size
    class(StreetAddress), pointer :: j_aStreetAddress
    integer(4) :: j_index
    class(WeblisketSession), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
        jtemp1 => this%jm_getWeblisketSession_0()
        j_billingAddressesEntity => ShippingAddressesEntity_jnew_1(jtemp1%jm_getUserName_0())
        j_streetAddressList => j_billingAddressesEntity%jm_get_0()
        if ((.not. associated(j_streetAddressList))) then
            jresult = .false.
            return
        end if
        j_size = j_streetAddressList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_aStreetAddress => StreetAddress_jcast(j_streetAddressList%jm_get_1(j_index))
            jtemp2 = j_aStreetAddress%jm_getName_0()
            if ((JR_compareTo(jtemp2, ShippingAddressData_jstatic_TAX()) == 0)) then
                this%f_streetAddress => j_aStreetAddress
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function TaxValidationView_jm_validationInfo_0(this) result(jresult)
    class(TaxValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp3
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult = jtemp3%f_EMPTY_STRING
        return
  end function

  recursive function TaxValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(TaxValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TaxValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(TaxValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TaxValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(TaxValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module TaxValidationView_m

