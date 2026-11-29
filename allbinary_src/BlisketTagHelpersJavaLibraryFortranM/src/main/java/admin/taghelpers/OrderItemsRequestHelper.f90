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
! package admin.taghelpers
module OrderItemsRequestHelper_m
  use JR_m
  use HashMap_m
  use OrderData_m
  use OrderHistoryData_m
  use ShippingMethodData_m
  use OrderItemsEntityFactory_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelper_m
  use OrderItemsEntity_m
  implicit none

  type, extends(TagHelper) :: OrderItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_groupId
    character(len=:), allocatable :: f_status
  contains
    procedure :: jm_getFormData_0 => OrderItemsRequestHelper_jm_getFormData_0
    procedure :: jm_setOrderStatus_1 => OrderItemsRequestHelper_jm_setOrderStatus_1
    procedure :: jm_setOrderStatus_0 => OrderItemsRequestHelper_jm_setOrderStatus_0
  end type


contains

  function OrderItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function OrderItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(OrderItemsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderItemsRequestHelper'
    this%f_id = ''
    this%f_groupId = ''
    this%f_status = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine OrderItemsRequestHelper_jm_getFormData_0(this)
    class(OrderItemsRequestHelper), target :: this
        this%f_id = this%f_request%jm_getParameter_1(OrderData_jstatic_ID())
        this%f_groupId = this%f_request%jm_getParameter_1(ShippingMethodData_jstatic_GROUP())
        this%f_status = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_STATUS())
  end subroutine

  recursive function OrderItemsRequestHelper_jm_setOrderStatus_1(this, j_newStatus_jin) result(jresult)
    class(OrderItemsRequestHelper), target :: this
    character(len=*), intent(in) :: j_newStatus_jin
    character(len=:), allocatable :: j_newStatus
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(OrderItemsEntity), pointer :: jtemp1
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
        j_newStatus = j_newStatus_jin
        continue ! try
            if (.false.) then
                j_newStatus = this%f_status
            end if
            j_success = ('Status successfully set to: ' // j_newStatus)
            jtemp1 => OrderItemsEntityFactory_jm_getInstance_0()
            call jtemp1%jm_setStatus_3(this%f_id, this%f_groupId, j_newStatus)
            associate (jstatic_N70020 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70020%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'setOrderStatus(newStatus)')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function OrderItemsRequestHelper_jm_setOrderStatus_0(this) result(jresult)
    class(OrderItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(OrderItemsEntity), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            jtemp4 => OrderItemsEntityFactory_jm_getInstance_0()
            call jtemp4%jm_setStatus_3(this%f_id, this%f_groupId, this%f_status)
            associate (jstatic_N70503 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70503%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'setOrderStatus(newStatus)')
            end if
            end associate
            jresult = j_success
            return
  end function
end module OrderItemsRequestHelper_m

