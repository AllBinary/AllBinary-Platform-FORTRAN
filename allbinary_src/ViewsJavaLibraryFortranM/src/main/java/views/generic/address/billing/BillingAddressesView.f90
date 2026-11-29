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
module BillingAddressesView_m
  use JR_m
  use BasicArrayList_m
  use BillingAddressData_m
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

  type, extends(HttpStoreComponentView) :: BillingAddressesView
    class(HttpServletRequest), pointer :: f_request => null()
    class(BasicArrayList), pointer :: f_streetAddresses => null()
  contains
    procedure :: jm_getRequest_0 => BillingAddressesView_jm_getRequest_0
    procedure :: jm_toXmlNode_1 => BillingAddressesView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => BillingAddressesView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => BillingAddressesView_jm_view_0
  end type

  ! BillingAddressesView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: BillingAddressesView_jas_DomNodeInterface
    class(BillingAddressesView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => BillingAddressesView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function BillingAddressesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressesView)
      jresult => object
    class is (BillingAddressesView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function BillingAddressesView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(BillingAddressesView), target :: object
    class(BillingAddressesView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BillingAddressesView'
    jresult%jtarget => object
  end function

  recursive function BillingAddressesView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BillingAddressesView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function BillingAddressesView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BillingAddressesView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'BillingAddressesView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp1 => j_httpTransformInfoInterface%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
  end function

  recursive function BillingAddressesView_jm_getRequest_0(this) result(jresult)
    class(BillingAddressesView), target :: this
    class(HttpServletRequest), pointer :: jresult
        jresult => this%f_request
        return
  end function

  recursive function BillingAddressesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BillingAddressesView), target :: this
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
            j_billingAddressesNode => j_document%jm_createElement_1(BillingAddressData_jstatic_MULTIPLE())
            j_size = this%f_streetAddresses%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_streetAddress => StreetAddress_jcast(this%f_streetAddresses%jm_get_1(j_index))
                call j_billingAddressesNode%jm_appendChild_1(j_streetAddress%jm_toXmlNode_1(j_document))
                j_index = j_index + 1
            end do
            jtemp2 = this%f_streetAddresses%jm_size_0()
            call j_billingAddressesNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, StreetAddressData_jstatic_NUMBEROFADDRESSES(), jtemp2%jm_toString_0()))
            jresult => j_billingAddressesNode
            return
  end function

  recursive subroutine BillingAddressesView_jm_addDomNodeInterfaces_0(this)
    class(BillingAddressesView), target :: this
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

  recursive function BillingAddressesView_jm_view_0(this) result(jresult)
    class(BillingAddressesView), target :: this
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
end module BillingAddressesView_m

