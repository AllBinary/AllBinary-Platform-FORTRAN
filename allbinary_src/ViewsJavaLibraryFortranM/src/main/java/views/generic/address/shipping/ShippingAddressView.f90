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
module ShippingAddressView_m
  use JR_m
  use StreetAddress_m
  use StreetAddressData_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use StatesView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: ShippingAddressView
    class(HttpServletRequest), pointer :: f_request => null()
    class(StreetAddress), pointer :: f_streetAddress => null()
  contains
    procedure :: jm_getRequest_0 => ShippingAddressView_jm_getRequest_0
    procedure :: jm_toXmlNode_1 => ShippingAddressView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => ShippingAddressView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => ShippingAddressView_jm_view_0
  end type

  ! ShippingAddressView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: ShippingAddressView_jas_DomNodeInterface
    class(ShippingAddressView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => ShippingAddressView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function ShippingAddressView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressView)
      jresult => object
    class is (ShippingAddressView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function ShippingAddressView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(ShippingAddressView), target :: object
    class(ShippingAddressView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ShippingAddressView'
    jresult%jtarget => object
  end function

  recursive function ShippingAddressView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingAddressView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function ShippingAddressView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ShippingAddressView), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ShippingAddressView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp1 => j_httpTransformInfoInterface%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
  end function

  recursive function ShippingAddressView_jm_getRequest_0(this) result(jresult)
    class(ShippingAddressView), target :: this
    class(HttpServletRequest), pointer :: jresult
        jresult => this%f_request
        return
  end function

  recursive function ShippingAddressView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ShippingAddressView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_formNode
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_formNode => j_document%jm_createElement_1(StreetAddressData_jstatic_FORM())
            call j_formNode%jm_appendChild_1(this%f_streetAddress%jm_toXmlNode_1(j_document))
            jresult => j_formNode
            return
  end function

  recursive subroutine ShippingAddressView_jm_addDomNodeInterfaces_0(this)
    class(ShippingAddressView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(StatesView_jnew_0()))
  end subroutine

  recursive function ShippingAddressView_jm_view_0(this) result(jresult)
    class(ShippingAddressView), target :: this
    character(len=:), allocatable :: jresult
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module ShippingAddressView_m

