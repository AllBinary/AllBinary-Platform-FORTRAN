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
module AddTaxValidationView_m
  use JR_m
  use BasicArrayList_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use ShippingAddressData_m
  use StreetAddress_m
  use TaxFactory_m
  use TaxModuleInterface_m
  use ShippingAddressesEntity_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ShippingAddressView_m
  use WeblisketSession_m
  use String_m
  implicit none

  type, extends(ShippingAddressView) :: AddTaxValidationView
  contains
    procedure :: jm_isValid_0 => AddTaxValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => AddTaxValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => AddTaxValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddTaxValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => AddTaxValidationView_jm_getTransformInfoInterface_0
  end type

  ! AddTaxValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddTaxValidationView_jas_ValidationComponentInterface
    class(AddTaxValidationView), pointer :: jtarget => null()
  end type


contains

  function AddTaxValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AddTaxValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AddTaxValidationView)
      jresult => object
    class is (AddTaxValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AddTaxValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(AddTaxValidationView), target :: object
    class(AddTaxValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AddTaxValidationView'
    jresult%jtarget => object
  end function

  recursive function AddTaxValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AddTaxValidationView), pointer :: this
    allocate(this)
    this%jclass = 'AddTaxValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function AddTaxValidationView_jm_isValid_0(this) result(jresult)
    class(AddTaxValidationView), target :: this
    logical :: jresult
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(TaxModuleInterface), pointer :: j_taxInterface
    class(ShippingAddressesEntity), pointer :: j_billingAddressesEntity
    class(BasicArrayList), pointer :: j_streetAddressList
    integer(4) :: j_size
    class(StreetAddress), pointer :: j_aStreetAddress
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp1
    class(TaxFactory), pointer :: jtemp2
    class(WeblisketSession), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_streetAddress => StreetAddress_jnew_1(this%jm_getRequest_0())
            jtemp1 => this%jm_getTransformInfoInterface_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp1%jm_getStoreName_0())
            jtemp2 => TaxFactory_jm_getInstance_0()
            j_taxInterface => jtemp2%jm_getInstance_2(this%f_abeClientInformation, j_storeFrontInterface)
            if ((.not. associated(j_taxInterface))) then
                jresult = .false.
                return
            end if
            if (JR_same(j_taxInterface%jm_isValid_2(this%f_streetAddress, j_storeFrontInterface), .false.)) then
                jresult = .false.
                return
            end if
            jtemp3 => this%jm_getWeblisketSession_0()
            j_billingAddressesEntity => ShippingAddressesEntity_jnew_1(jtemp3%jm_getUserName_0())
            j_streetAddressList => j_billingAddressesEntity%jm_get_0()
            if ((.not. associated(j_streetAddressList))) then
                jresult = .false.
                return
            end if
            j_size = j_streetAddressList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_aStreetAddress => StreetAddress_jcast(j_streetAddressList%jm_get_1(j_index))
                jtemp4 = j_aStreetAddress%jm_getName_0()
                if ((JR_compareTo(jtemp4, ShippingAddressData_jstatic_TAX()) == 0)) then
                    jresult = .false.
                    return
                end if
                j_index = j_index + 1
            end do
            jresult = .true.
            return
  end function

  recursive function AddTaxValidationView_jm_validationInfo_0(this) result(jresult)
    class(AddTaxValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(TaxModuleInterface), pointer :: j_taxInterface
    class(ShippingAddressesEntity), pointer :: j_billingAddressesEntity
    class(BasicArrayList), pointer :: j_streetAddressList
    integer(4) :: j_size
    class(StreetAddress), pointer :: j_aStreetAddress
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp6
    class(TaxFactory), pointer :: jtemp7
    class(WeblisketSession), pointer :: jtemp8
    character(len=:), allocatable :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jtemp6 => this%jm_getTransformInfoInterface_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp6%jm_getStoreName_0())
            jtemp7 => TaxFactory_jm_getInstance_0()
            j_taxInterface => jtemp7%jm_getInstance_2(this%f_abeClientInformation, j_storeFrontInterface)
            if ((.not. associated(j_taxInterface))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Unable to Load Tax Component<br/>')
            else
                if (JR_same(j_taxInterface%jm_isValid_2(this%f_streetAddress, j_storeFrontInterface), .false.)) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Unable to validate address with Tax Component<br/>')
                end if
            end if
            jtemp8 => this%jm_getWeblisketSession_0()
            j_billingAddressesEntity => ShippingAddressesEntity_jnew_1(jtemp8%jm_getUserName_0())
            j_streetAddressList => j_billingAddressesEntity%jm_get_0()
            j_size = j_streetAddressList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_aStreetAddress => StreetAddress_jcast(j_streetAddressList%jm_get_1(j_index))
                jtemp9 = j_aStreetAddress%jm_getName_0()
                if ((JR_compareTo(jtemp9, ShippingAddressData_jstatic_TAX()) == 0)) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Not a valid tax location<br/>')
                end if
                j_index = j_index + 1
            end do
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AddTaxValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AddTaxValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddTaxValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AddTaxValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddTaxValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddTaxValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%ShippingAddressView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddTaxValidationView_m

