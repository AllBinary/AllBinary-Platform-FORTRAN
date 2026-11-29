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
! package views.admin.orderhistory
module UserNameOrderHistoryView_m
  use JR_m
  use BasicArrayList_m
  use UserData_m
  use OrderData_m
  use OrderHistory_m
  use OrderHistoryData_m
  use UserName_m
  use OrderHistoryEntity_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use GLOBALS2_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(HttpStoreComponentView) :: UserNameOrderHistoryView
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_shipped
    character(len=:), allocatable :: f_partiallyShipped
    character(len=:), allocatable :: f_processing
    character(len=:), allocatable :: f_preprocessing
    character(len=:), allocatable :: f_cancelled
    character(len=:), allocatable :: f_ON
  contains
    procedure :: jm_addDomNodeInterfaces_0 => UserNameOrderHistoryView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => UserNameOrderHistoryView_jm_view_0
    procedure :: jm_toXmlNode_1 => UserNameOrderHistoryView_jm_toXmlNode_1
    procedure :: jm_isValid_0 => UserNameOrderHistoryView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => UserNameOrderHistoryView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UserNameOrderHistoryView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => UserNameOrderHistoryView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => UserNameOrderHistoryView_jm_getTransformInfoInterface_0
  end type

  ! UserNameOrderHistoryView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UserNameOrderHistoryView_jas_ValidationComponentInterface
    class(UserNameOrderHistoryView), pointer :: jtarget => null()
  end type

  ! UserNameOrderHistoryView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: UserNameOrderHistoryView_jas_DomNodeInterface
    class(UserNameOrderHistoryView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => UserNameOrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function UserNameOrderHistoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserNameOrderHistoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserNameOrderHistoryView)
      jresult => object
    class is (UserNameOrderHistoryView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    class is (UserNameOrderHistoryView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function UserNameOrderHistoryView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UserNameOrderHistoryView), target :: object
    class(UserNameOrderHistoryView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UserNameOrderHistoryView'
    jresult%jtarget => object
  end function

  function UserNameOrderHistoryView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(UserNameOrderHistoryView), target :: object
    class(UserNameOrderHistoryView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UserNameOrderHistoryView'
    jresult%jtarget => object
  end function

  recursive function UserNameOrderHistoryView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserNameOrderHistoryView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function UserNameOrderHistoryView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UserNameOrderHistoryView), pointer :: this
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UserNameOrderHistoryView'
    this%f_userName = ''
    this%f_shipped = ''
    this%f_partiallyShipped = ''
    this%f_processing = ''
    this%f_preprocessing = ''
    this%f_cancelled = ''
    this%f_ON = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_ON = 'on'
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        this%f_userName = this%f_request%jm_getParameter_1(UserData_jstatic_USERNAME())
        this%f_preprocessing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PREPROCESSINGNAME())
        this%f_shipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SHIPPEDNAME())
        this%f_partiallyShipped = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME())
        this%f_processing = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_PROCESSINGNAME())
        this%f_cancelled = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_CANCELLEDNAME())
  end function

  recursive subroutine UserNameOrderHistoryView_jm_addDomNodeInterfaces_0(this)
    class(UserNameOrderHistoryView), target :: this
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

  recursive function UserNameOrderHistoryView_jm_view_0(this) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    character(len=:), allocatable :: jresult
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function

  recursive function UserNameOrderHistoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserNameOrderHistoryView), target :: this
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
            j_orderReviewVector => j_orderHistoryEntity%jm_getOrders_1(this%f_userName)
            j_size = j_orderReviewVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_orderHistory => OrderHistory_jcast(j_orderReviewVector%jm_get_1(j_index))
                j_orderHistoryNode => j_orderHistory%jm_toXmlNode_1(j_document)
                j_orderNode => j_document%jm_createElement_1(j_orderHistory%jm_getPaymentMethod_0())
                call j_node%jm_appendChild_1(j_orderHistory%jm_toXmlNode_1(j_document))
                j_index = j_index + 1
            end do
            associate (jstatic_N77529 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77529%jm_contains_1(jtemp3%f_VIEW)) then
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

  recursive function UserNameOrderHistoryView_jm_isValid_0(this) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(UserName), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N78345 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N78345%jm_contains_1(jtemp5%f_VIEW)) then
            call this%f_logUtil%jm_putF_3('Started', this, this%f_commonStrings%f_IS_VALID)
        end if
        end associate
        jtemp6 => UserName_jm_getInstance_0()
        if (JR_same(jtemp6%jm_isValid_1(this%f_userName), .true.)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function UserNameOrderHistoryView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UserNameOrderHistoryView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UserNameOrderHistoryView_jm_validationInfo_0(this) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    character(len=:), allocatable :: jresult
    class(UserName), pointer :: jtemp7
        if (.false.) then
            jresult = 'No User Name Specified<br />'
        return
        end if
        jtemp7 => UserName_jm_getInstance_0()
        if (JR_same(jtemp7%jm_isValid_1(this%f_userName), .false.)) then
            jresult = 'Invalid User Name<br />'
            return
        end if
        jresult = 'Unknown Error<br />'
        return
  end function

  recursive function UserNameOrderHistoryView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UserNameOrderHistoryView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module UserNameOrderHistoryView_m

