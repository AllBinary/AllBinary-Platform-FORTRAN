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
! package views.generic.shipping
module ShippingMethodsView_m
  use JR_m
  use BasicArrayList_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use EntryData_m
  use StreetAddress_m
  use BasketInterface_m
  use OrderInterface_m
  use Money_m
  use TaxFactory_m
  use ShippingMethods_m
  use ShippingMethodsData_m
  use ShippingInterface_m
  use StreetAddressesEntityInterface_m
  use ShippingAddressesEntityFactory_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Float_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: ShippingMethodsView
    class(ShippingMethods), pointer :: f_shippingMethods => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => ShippingMethodsView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => ShippingMethodsView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => ShippingMethodsView_jm_view_0
  end type

  ! ShippingMethodsView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: ShippingMethodsView_jas_DomNodeInterface
    class(ShippingMethodsView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => ShippingMethodsView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function ShippingMethodsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethodsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethodsView)
      jresult => object
    class is (ShippingMethodsView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function ShippingMethodsView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(ShippingMethodsView), target :: object
    class(ShippingMethodsView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ShippingMethodsView'
    jresult%jtarget => object
  end function

  recursive function ShippingMethodsView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingMethodsView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function ShippingMethodsView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ShippingMethodsView), pointer :: this
    class(TransformInfoInterface), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ShippingMethodsView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        jtemp1 => this%jm_getTransformInfoInterface_0()
        this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp1%jm_getStoreName_0())
        this%f_shippingMethods => ShippingMethods_jnew_2(this%f_abeClientInformation, this%f_storeFrontInterface)
  end function

  recursive function ShippingMethodsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingMethodsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_shippingMethodsNode
    class(OrderInterface), pointer :: j_order
    class(BasketInterface), pointer :: j_basket
    class(StreetAddressesEntityInterface), pointer :: j_shippingAddressesEntityInterface
    class(StreetAddress), pointer :: j_streetAddress
    class(BasicArrayList), pointer :: j_shippingVector
    integer(4) :: j_size
    class(Node), pointer :: j_shippingMethodNode
    class(ShippingInterface), pointer :: j_shipping
    class(DomNodeInterface), pointer :: j_shippingView
    class(Money), pointer :: j_shippingCost
    class(Money), pointer :: j_subTotal
    real(4) :: j_taxRate
    class(Money), pointer :: j_tax
    class(Money), pointer :: j_total
    integer(4) :: j_index
    class(WeblisketSession), pointer :: jtemp2
    class(OrderInterface), pointer :: jtemp3
    class(WeblisketSession), pointer :: jtemp4
    class(ShippingAddressesEntityFactory), pointer :: jtemp5
    class(WeblisketSession), pointer :: jtemp6
    class(TaxModuleInterface), pointer :: jtemp7
    class(TaxFactory), pointer :: jtemp8
    class(EntryData), pointer :: jtemp9
    class(ShippingInterface), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_shippingMethodsNode => j_document%jm_createElement_1(ShippingMethodsData_jstatic_SHIPPINGMETHODSORDERSUMMARIES())
            jtemp2 => this%jm_getWeblisketSession_0()
            j_order => jtemp2%jm_getOrder_0()
            jtemp4 => this%jm_getWeblisketSession_0()
            jtemp3 => jtemp4%jm_getOrder_0()
            j_basket => jtemp3%jm_getBasket_0()
            jtemp6 => this%jm_getWeblisketSession_0()
            jtemp5 => ShippingAddressesEntityFactory_jm_getInstance_0()
            j_shippingAddressesEntityInterface => jtemp5%jm_getInstance_1(jtemp6%jm_getUserName_0())
            j_streetAddress => j_shippingAddressesEntityInterface%jm_getDefault_0()
            j_shippingVector => this%f_shippingMethods%jm_get_0()
            j_size = j_shippingVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_shippingMethodNode => j_document%jm_createElement_1(ShippingMethodsData_jstatic_SHIPPINGMETHODORDERSUMMARY())
                j_shipping => ShippingInterface_jcast(j_shippingVector%jm_get_1(j_index))
                j_shippingView => DomNodeInterface_jcast(j_shipping)
                call j_shippingMethodNode%jm_appendChild_1(j_shippingView%jm_toXmlNode_1(j_document))
                j_shippingCost => j_shipping%jm_getCost_1(j_order)
                j_subTotal => j_basket%jm_getSubTotal_0()
                jtemp8 => TaxFactory_jm_getInstance_0()
                jtemp7 => jtemp8%jm_getInstance_2(this%f_abeClientInformation, this%f_storeFrontInterface)
                j_taxRate = jtemp7%jm_getTaxRate_2(j_streetAddress, this%f_storeFrontInterface)
                j_tax => Money_jnew_0()
                j_total => Money_jnew_0()
                call j_total%jm_add_1(j_shippingCost%jm_toString_0())
                call j_total%jm_add_1(j_subTotal%jm_toString_0())
                call j_tax%jm_add_1(j_total%jm_toString_0())
                call j_tax%jm_multiply_1(j_taxRate)
                call j_total%jm_add_1(j_tax%jm_toString_0())
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodsData_jstatic_SHIPPINGCOST(), j_shippingCost%jm_toString_0()))
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodsData_jstatic_TAXRATE(), JR_toString(j_taxRate)))
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodsData_jstatic_SUBTOTAL(), j_subTotal%jm_toString_0()))
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodsData_jstatic_TAX(), j_tax%jm_toString_0()))
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodsData_jstatic_TOTAL(), j_total%jm_toString_0()))
                jtemp9 => EntryData_jm_getInstance_0()
                jtemp10 => this%f_shippingMethods%jm_getDefault_0()
                call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp9%f_DEFAULT, jtemp10%jm_getName_0()))
                call j_shippingMethodsNode%jm_appendChild_1(j_shippingMethodNode)
                j_index = j_index + 1
            end do
            jresult => j_shippingMethodsNode
            return
  end function

  recursive subroutine ShippingMethodsView_jm_addDomNodeInterfaces_0(this)
    class(ShippingMethodsView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function ShippingMethodsView_jm_view_0(this) result(jresult)
    class(ShippingMethodsView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module ShippingMethodsView_m

