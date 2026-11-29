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
! package taghelpers
module OrderHistoryHelper_m
  use JR_m
  use HashMap_m
  use TagHelper_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use StreetAddress_m
  use OrderData_m
  use OrderHistoryData_m
  use OrderHistoryFactory_m
  use OrderHistoryInterface_m
  use ShippingMethodData_m
  use OrderHistoryEntityFactory_m
  use OrderHistoryEntityInterface_m
  use WeblisketSession_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TagHelper) :: OrderHistoryHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
    class(StreetAddress), pointer :: f_streetAddress => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_groupId
    character(len=:), allocatable :: f_status
    character(len=:), allocatable :: f_newStatus
  contains
    procedure :: jm_getFormData_0 => OrderHistoryHelper_jm_getFormData_0
    procedure :: jm_setOrderStatus_0 => OrderHistoryHelper_jm_setOrderStatus_0
  end type


contains

  function OrderHistoryHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryHelper)
      jresult => object
    end select
  end function

  recursive function OrderHistoryHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(OrderHistoryHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistoryHelper'
    this%f_id = ''
    this%f_groupId = ''
    this%f_status = ''
    this%f_newStatus = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
        this%f_propertiesHashMap => j_propertiesHashMap
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_NAME))
        this%f_newStatus = JR_toString(j_propertiesHashMap%jm_get_1(OrderHistoryData_jstatic_STATUS()))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        end if
        call this%jm_getFormData_0()
  end function

  recursive subroutine OrderHistoryHelper_jm_getFormData_0(this)
    class(OrderHistoryHelper), target :: this
        this%f_id = this%f_request%jm_getParameter_1(OrderData_jstatic_ID())
        this%f_groupId = this%f_request%jm_getParameter_1(ShippingMethodData_jstatic_GROUP())
        if (.false.) then
            this%f_newStatus = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_STATUS())
        end if
  end subroutine

  recursive function OrderHistoryHelper_jm_setOrderStatus_0(this) result(jresult)
    class(OrderHistoryHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(OrderHistoryInterface), pointer :: j_orderReviewInterface
    character(len=:), allocatable :: j_status
    class(OrderHistoryEntityInterface), pointer :: j_orderHistoryEntityInterface
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp2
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
            j_success = ('Status successfully set to: ' // this%f_status)
            j_orderReviewInterface => OrderHistoryFactory_jm_getInstance_1(this%f_id)
            j_status = j_orderReviewInterface%jm_getStatus_0()
            if ((JR_compareTo(j_status, OrderHistoryData_jstatic_CANCELLED()) == 0)) then
                jresult = (('Order ' // this%f_id) // ' Already Cancelled<br/>')
                return
            else if ((JR_compareTo(j_status, OrderHistoryData_jstatic_SHIPPED()) == 0)) then
                jresult = (('Order ' // this%f_id) // ' Already Shipped. You can''t cancel a shipped order.<br/>')
                return
            else if ((JR_compareTo(j_status, OrderHistoryData_jstatic_PREPROCESSING()) == 0)) then
                jresult = (('Order ' // this%f_id) // ' has been cancelled.<br/>')
                return
            else if ((JR_compareTo(j_status, OrderHistoryData_jstatic_PARTIALLYSHIPPED()) == 0)) then
                jresult = (('Order ' // this%f_id) // ' Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>')
                return
            else if ((JR_compareTo(j_status, OrderHistoryData_jstatic_PROCESSING()) == 0)) then
                j_orderHistoryEntityInterface => OrderHistoryEntityFactory_jm_getInstance_0()
                call j_orderHistoryEntityInterface%jm_setStatus_2(this%f_id, this%f_newStatus)
                jresult = (('Order ' // this%f_id) // ' has been cancelled.<br/>')
                return
            end if
            associate (jstatic_N75238 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75238%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'setOrderStatus()')
            end if
            end associate
            jresult = 'Error Setting Order Status'
            return
  end function
end module OrderHistoryHelper_m

