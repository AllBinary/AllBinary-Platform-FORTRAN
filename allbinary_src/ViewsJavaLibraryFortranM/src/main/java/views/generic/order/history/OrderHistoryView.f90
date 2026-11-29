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
! package views.generic.order.history
module OrderHistoryView_m
  use JR_m
  use BasicArrayList_m
  use OrderData_m
  use OrderHistory_m
  use OrderHistoryData_m
  use OrderHistoryEntity_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use GLOBALS2_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: OrderHistoryView
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_shipped
    character(len=:), allocatable :: f_partiallyShipped
    character(len=:), allocatable :: f_processing
    character(len=:), allocatable :: f_preprocessing
    character(len=:), allocatable :: f_cancelled
  contains
    procedure :: jm_toXmlNode_1 => OrderHistoryView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => OrderHistoryView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => OrderHistoryView_jm_view_0
  end type

  ! OrderHistoryView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: OrderHistoryView_jas_DomNodeInterface
    class(OrderHistoryView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => OrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function OrderHistoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryView)
      jresult => object
    class is (OrderHistoryView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function OrderHistoryView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(OrderHistoryView), target :: object
    class(OrderHistoryView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'OrderHistoryView'
    jresult%jtarget => object
  end function

  recursive function OrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(OrderHistoryView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function OrderHistoryView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(OrderHistoryView), pointer :: this
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'OrderHistoryView'
    this%f_shipped = ''
    this%f_partiallyShipped = ''
    this%f_processing = ''
    this%f_preprocessing = ''
    this%f_cancelled = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        this%f_preprocessing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PREPROCESSINGNAME())
        this%f_shipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SHIPPEDNAME())
        this%f_partiallyShipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME())
        this%f_processing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PROCESSINGNAME())
        this%f_cancelled = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_CANCELLEDNAME())
  end function

  recursive function OrderHistoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(OrderHistoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(OrderHistoryEntity), pointer :: j_orderHistoryEntity
    class(BasicArrayList), pointer :: j_orderReviewVector
    integer(4) :: j_size
    class(OrderHistory), pointer :: j_orderHistory
    class(Node), pointer :: j_orderHistoryNode
    class(Node), pointer :: j_orderNode
    integer(4) :: j_index
    class(WeblisketSession), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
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
            j_node => j_document%jm_createElement_1(OrderData_jstatic_ORDERS())
            j_orderHistoryEntity => OrderHistoryEntity_jnew_0()
            jtemp2 => this%jm_getWeblisketSession_0()
            j_orderReviewVector => j_orderHistoryEntity%jm_getOrders_1(jtemp2%jm_getUserName_0())
            j_size = j_orderReviewVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_orderHistory => OrderHistory_jcast(j_orderReviewVector%jm_get_1(j_index))
                j_orderHistoryNode => j_orderHistory%jm_toXmlNode_1(j_document)
                j_orderNode => j_document%jm_createElement_1(j_orderHistory%jm_getPaymentMethod_0())
                call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                j_index = j_index + 1
            end do
            associate (jstatic_N76765 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76765%jm_contains_1(jtemp3%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Attempt to View a users order history', this, 'view')
            end if
            end associate
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PREPROCESSINGNAME(), OrderHistoryData_jstatic_PREPROCESSING()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PROCESSINGNAME(), OrderHistoryData_jstatic_PROCESSING()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_CANCELLEDNAME(), OrderHistoryData_jstatic_CANCELLED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData_jstatic_PARTIALLYSHIPPED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, OrderHistoryData_jstatic_SHIPPEDNAME(), OrderHistoryData_jstatic_SHIPPED()))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, GLOBALS2_jstatic_VIEWNAME(), GLOBALS2_jstatic_VIEW()))
            jresult => j_node
            return
  end function

  recursive subroutine OrderHistoryView_jm_addDomNodeInterfaces_0(this)
    class(OrderHistoryView), target :: this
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

  recursive function OrderHistoryView_jm_view_0(this) result(jresult)
    class(OrderHistoryView), target :: this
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
end module OrderHistoryView_m

