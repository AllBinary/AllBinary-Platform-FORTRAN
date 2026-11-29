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
module ShippingAddressesView_m
  use JR_m
  use BasicArrayList_m
  use ShippingAddressData_m
  use StreetAddress_m
  use StreetAddressData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Integer_m
  implicit none

  type, extends(HttpStoreComponentView) :: ShippingAddressesView
    class(HttpServletRequest), pointer :: f_request => null()
    class(BasicArrayList), pointer :: f_streetAddressList => null()
  contains
    procedure :: jm_getRequest_0 => ShippingAddressesView_jm_getRequest_0
    procedure :: jm_toXmlNode_1 => ShippingAddressesView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => ShippingAddressesView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => ShippingAddressesView_jm_view_0
  end type

  ! ShippingAddressesView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: ShippingAddressesView_jas_DomNodeInterface
    class(ShippingAddressesView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => ShippingAddressesView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function ShippingAddressesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressesView)
      jresult => object
    class is (ShippingAddressesView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function ShippingAddressesView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(ShippingAddressesView), target :: object
    class(ShippingAddressesView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ShippingAddressesView'
    jresult%jtarget => object
  end function

  recursive function ShippingAddressesView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingAddressesView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function ShippingAddressesView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ShippingAddressesView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ShippingAddressesView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp1 => j_httpTransformInfoInterface%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
  end function

  recursive function ShippingAddressesView_jm_getRequest_0(this) result(jresult)
    class(ShippingAddressesView), target :: this
    class(HttpServletRequest), pointer :: jresult
        jresult => this%f_request
        return
  end function

  recursive function ShippingAddressesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingAddressesView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_billingAddressesNode
    integer(4) :: j_size
    class(StreetAddress), pointer :: j_streetAddress
    integer(4) :: j_index
    integer(4) :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_billingAddressesNode => j_document%jm_createElement_1(ShippingAddressData_jstatic_MULTIPLE())
            j_size = this%f_streetAddressList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_streetAddress => StreetAddress_jcast(this%f_streetAddressList%jm_get_1(j_index))
                call j_billingAddressesNode%jm_appendChild_1(j_streetAddress%jm_toXmlNode_1(j_document))
                j_index = j_index + 1
            end do
            jtemp2 = this%f_streetAddressList%jm_size_0()
            call j_billingAddressesNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, StreetAddressData_jstatic_NUMBEROFADDRESSES(), jtemp2%jm_toString_0()))
            jresult => j_billingAddressesNode
            return
  end function

  recursive subroutine ShippingAddressesView_jm_addDomNodeInterfaces_0(this)
    class(ShippingAddressesView), target :: this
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

  recursive function ShippingAddressesView_jm_view_0(this) result(jresult)
    class(ShippingAddressesView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp4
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
end module ShippingAddressesView_m

