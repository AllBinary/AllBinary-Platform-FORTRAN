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
module OrderHistoryRequestHelper_m
  use JR_m
  use HashMap_m
  use OrderData_m
  use OrderHistory_m
  use OrderHistoryData_m
  use OrderStatusEmail_m
  use ShippingMethodData_m
  use OrderHistoryEntityFactory_m
  use OrderItemsEntityFactory_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use CommonPhoneStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelper_m
  use OrderItemsEntity_m
  use OrderHistoryEntity_m
  implicit none

  type, extends(TagHelper) :: OrderHistoryRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_groupId
    character(len=:), allocatable :: f_status
  contains
    procedure :: jm_getFormData_0 => OrderHistoryRequestHelper_jm_getFormData_0
    procedure :: jm_setOrderStatus_0 => OrderHistoryRequestHelper_jm_setOrderStatus_0
    procedure :: jm_setOrderStatus_1 => OrderHistoryRequestHelper_jm_setOrderStatus_1
  end type


contains

  function OrderHistoryRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryRequestHelper)
      jresult => object
    end select
  end function

  recursive function OrderHistoryRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(OrderHistoryRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistoryRequestHelper'
    this%f_id = ''
    this%f_groupId = ''
    this%f_status = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine OrderHistoryRequestHelper_jm_getFormData_0(this)
    class(OrderHistoryRequestHelper), target :: this
        this%f_id = this%f_request%jm_getParameter_1(OrderData_jstatic_ID())
        this%f_groupId = this%f_request%jm_getParameter_1(ShippingMethodData_jstatic_GROUP())
        this%f_status = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_STATUS())
  end subroutine

  recursive function OrderHistoryRequestHelper_jm_setOrderStatus_0(this) result(jresult)
    class(OrderHistoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(CommonPhoneStrings), pointer :: jtemp1
    class(OrderItemsEntity), pointer :: jtemp2
    class(OrderHistoryEntity), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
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
            jtemp1 => CommonPhoneStrings_jm_getInstance_0()
            if ((JR_compareTo(this%f_groupId, jtemp1%f_ZERO) /= 0)) then
                jtemp2 => OrderItemsEntityFactory_jm_getInstance_0()
                if (jtemp2%jm_isEverythingShipped_1(this%f_id)) then
                    this%f_status = OrderHistoryData_jstatic_SHIPPED()
                else
                    this%f_status = OrderHistoryData_jstatic_PARTIALLYSHIPPED()
                end if
            end if
            j_success = ('Status successfully set to: ' // this%f_status)
            jtemp3 => OrderHistoryEntityFactory_jm_getInstance_0()
            call jtemp3%jm_setStatus_2(this%f_id, this%f_status)
            associate (jstatic_N74083 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74083%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Success', this, 'setOrderStatus()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function OrderHistoryRequestHelper_jm_setOrderStatus_1(this, j_newStatus_jin) result(jresult)
    class(OrderHistoryRequestHelper), target :: this
    character(len=*), intent(in) :: j_newStatus_jin
    character(len=:), allocatable :: j_newStatus
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(OrderHistory), pointer :: j_orderHistory
    character(len=:), allocatable :: j_error
    class(OrderHistoryEntity), pointer :: jtemp6
    class(OrderHistoryEntity), pointer :: jtemp7
    class(OrderStatusEmail), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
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
            jtemp6 => OrderHistoryEntityFactory_jm_getInstance_0()
            call jtemp6%jm_setStatus_2(this%f_id, j_newStatus)
            jtemp7 => OrderHistoryEntityFactory_jm_getInstance_0()
            j_orderHistory => jtemp7%jm_getOrder_1(this%f_id)
            jtemp8 => OrderStatusEmail_jnew_2(this%f_abeClientInformation, j_orderHistory)
            call jtemp8%jm_process_0()
            associate (jstatic_N74691 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74691%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Success', this, 'setOrderStatus()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module OrderHistoryRequestHelper_m

