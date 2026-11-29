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
! package views.generic.order
module OrderView_m
  use JR_m
  use Basket_m
  use BasketReview_m
  use Order_m
  use OrderData_m
  use OrderHistory_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use OrderInterface_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: OrderView
    class(HttpServletRequest), pointer :: f_request => null()
    class(Order), pointer :: f_order => null()
    class(OrderHistory), pointer :: f_orderHistory => null()
    class(BasketReview), pointer :: f_basketReview => null()
  contains
    procedure :: jm_getFormData_0 => OrderView_jm_getFormData_0
    procedure :: jm_toXmlNode_1 => OrderView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => OrderView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => OrderView_jm_view_0
  end type

  ! OrderView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: OrderView_jas_DomNodeInterface
    class(OrderView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => OrderView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function OrderView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderView)
      jresult => object
    class is (OrderView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function OrderView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(OrderView), target :: object
    class(OrderView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'OrderView'
    jresult%jtarget => object
  end function

  recursive function OrderView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(OrderView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function OrderView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(OrderView), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine OrderView_jm_getFormData_0(this)
    class(OrderView), target :: this
    character(len=:), allocatable :: j_id
    class(OrderInterface), pointer :: jtemp2
    class(WeblisketSession), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_id = this%f_request%jm_getParameter_1(OrderData_jstatic_ID())
        if (.false.) then
            jtemp3 => this%jm_getWeblisketSession_0()
            jtemp2 => jtemp3%jm_getOrder_0()
            j_id = jtemp2%jm_getId_0()
        end if
        this%f_order => Order_jnew_1(Basket_jnew_0())
        call this%f_order%jm_setId_1(j_id)
  end subroutine

  recursive function OrderView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(OrderView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_orderHistoryNode
    class(Node), pointer :: j_node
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
            j_orderHistoryNode => this%f_orderHistory%jm_toXmlNode_1(j_document)
            j_node => j_document%jm_createElement_1(this%f_orderHistory%jm_getPaymentMethod_0())
            call j_orderHistoryNode%jm_appendChild_1(this%f_basketReview%jm_toXmlNode_1(j_document))
            call j_node%jm_appendChild_1(j_orderHistoryNode)
            jresult => j_node
            return
  end function

  recursive subroutine OrderView_jm_addDomNodeInterfaces_0(this)
    class(OrderView), target :: this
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

  recursive function OrderView_jm_view_0(this) result(jresult)
    class(OrderView), target :: this
    character(len=:), allocatable :: jresult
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module OrderView_m

