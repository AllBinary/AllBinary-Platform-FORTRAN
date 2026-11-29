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
module UpdateOrderHelper_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use EntryData_m
  use UserData_m
  use BillingAddressData_m
  use ShippingAddressData_m
  use OrderData_m
  use OrderHistoryData_m
  use PaymentData_m
  use ShippingMethodData_m
  use OrderHistoryEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelper_m
  use OrderHistoryEntity_m
  implicit none

  type, extends(TagHelper) :: UpdateOrderHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_entryId
    character(len=:), allocatable :: f_orderId
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_shipDate
    character(len=:), allocatable :: f_orderDate
    character(len=:), allocatable :: f_transDate
    character(len=:), allocatable :: f_cancelDate
    character(len=:), allocatable :: f_status
    character(len=:), allocatable :: f_paymentMethod
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_expiration
    character(len=:), allocatable :: f_number
    character(len=:), allocatable :: f_encryption
    character(len=:), allocatable :: f_billingName
    character(len=:), allocatable :: f_billingStreet
    character(len=:), allocatable :: f_billingCity
    character(len=:), allocatable :: f_billingState
    character(len=:), allocatable :: f_billingCode
    character(len=:), allocatable :: f_billingCountry
    character(len=:), allocatable :: f_shippingName
    character(len=:), allocatable :: f_shippingStreet
    character(len=:), allocatable :: f_shippingCity
    character(len=:), allocatable :: f_shippingState
    character(len=:), allocatable :: f_shippingCode
    character(len=:), allocatable :: f_shippingCountry
    character(len=:), allocatable :: f_shippingMethodName
    character(len=:), allocatable :: f_subTotal
    character(len=:), allocatable :: f_shippingCost
    character(len=:), allocatable :: f_tax
    character(len=:), allocatable :: f_total
    character(len=:), allocatable :: f_special
    character(len=:), allocatable :: f_userComment
    character(len=:), allocatable :: f_userCancelComment
    character(len=:), allocatable :: f_storeComment
    character(len=:), allocatable :: f_storeCancelComment
  contains
    procedure :: jm_getFormData_0 => UpdateOrderHelper_jm_getFormData_0
    procedure :: jm_update_0 => UpdateOrderHelper_jm_update_0
  end type


contains

  function UpdateOrderHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateOrderHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateOrderHelper)
      jresult => object
    end select
  end function

  recursive function UpdateOrderHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(UpdateOrderHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UpdateOrderHelper'
    this%f_entryId = ''
    this%f_orderId = ''
    this%f_userName = ''
    this%f_storeName = ''
    this%f_shipDate = ''
    this%f_orderDate = ''
    this%f_transDate = ''
    this%f_cancelDate = ''
    this%f_status = ''
    this%f_paymentMethod = ''
    this%f_name = ''
    this%f_type = ''
    this%f_expiration = ''
    this%f_number = ''
    this%f_encryption = ''
    this%f_billingName = ''
    this%f_billingStreet = ''
    this%f_billingCity = ''
    this%f_billingState = ''
    this%f_billingCode = ''
    this%f_billingCountry = ''
    this%f_shippingName = ''
    this%f_shippingStreet = ''
    this%f_shippingCity = ''
    this%f_shippingState = ''
    this%f_shippingCode = ''
    this%f_shippingCountry = ''
    this%f_shippingMethodName = ''
    this%f_subTotal = ''
    this%f_shippingCost = ''
    this%f_tax = ''
    this%f_total = ''
    this%f_special = ''
    this%f_userComment = ''
    this%f_userCancelComment = ''
    this%f_storeComment = ''
    this%f_storeCancelComment = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine UpdateOrderHelper_jm_getFormData_0(this)
    class(UpdateOrderHelper), target :: this
    class(EntryData), pointer :: jtemp1
    class(StoreFrontData), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(EntryData), pointer :: jtemp4
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_entryId = this%f_request%jm_getParameter_1(jtemp1%f_ID)
        this%f_orderId = this%f_request%jm_getParameter_1(OrderData_jstatic_ID())
        this%f_userName = this%f_request%jm_getParameter_1(UserData_jstatic_USERNAME())
        jtemp2 => StoreFrontData_jm_getInstance_0()
        this%f_storeName = this%f_request%jm_getParameter_1(jtemp2%f_NAME)
        this%f_shipDate = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SHIPPEDDATE())
        this%f_orderDate = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_ORDERDATE())
        this%f_transDate = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TRANSDATE())
        this%f_cancelDate = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_CANCELDATE())
        this%f_status = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_STATUS())
        this%f_paymentMethod = this%f_request%jm_getParameter_1(PaymentData_jstatic_METHOD())
        this%f_name = this%f_request%jm_getParameter_1(PaymentData_jstatic_NAME())
        this%f_type = this%f_request%jm_getParameter_1(PaymentData_jstatic_TYPE())
        this%f_expiration = this%f_request%jm_getParameter_1(PaymentData_jstatic_EXPIRATION())
        this%f_number = this%f_request%jm_getParameter_1(PaymentData_jstatic_NUMBER())
        jtemp3 => EntryData_jm_getInstance_0()
        this%f_encryption = this%f_request%jm_getParameter_1(jtemp3%f_ENCRYPTION)
        this%f_billingName = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_NAME())
        this%f_billingStreet = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_STREET())
        this%f_billingCity = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_CITY())
        this%f_billingState = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_STATE())
        this%f_billingCode = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_CODE())
        this%f_billingCountry = this%f_request%jm_getParameter_1(BillingAddressData_jstatic_COUNTRY())
        this%f_shippingName = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_NAME())
        this%f_shippingStreet = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_STREET())
        this%f_shippingCity = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_CITY())
        this%f_shippingState = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_STATE())
        this%f_shippingCode = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_CODE())
        this%f_shippingCountry = this%f_request%jm_getParameter_1(ShippingAddressData_jstatic_COUNTRY())
        this%f_shippingMethodName = this%f_request%jm_getParameter_1(ShippingMethodData_jstatic_NAME())
        this%f_subTotal = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SUBTOTAL())
        this%f_shippingCost = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_SHIPPINGCOST())
        this%f_tax = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TAX())
        this%f_total = this%f_request%jm_getParameter_1(OrderHistoryData_jstatic_TOTAL())
        jtemp4 => EntryData_jm_getInstance_0()
        this%f_special = this%f_request%jm_getParameter_1(jtemp4%f_SPECIAL)
        this%f_userComment = this%f_request%jm_getParameter_1(OrderData_jstatic_CUSTOMERCOMMENT())
        this%f_userCancelComment = this%f_request%jm_getParameter_1(OrderData_jstatic_CUSTOMERCANCELCOMMENT())
        this%f_storeComment = this%f_request%jm_getParameter_1(OrderData_jstatic_STORECOMMENT())
        this%f_storeCancelComment = this%f_request%jm_getParameter_1(OrderData_jstatic_STORECANCELCOMMENT())
  end subroutine

  recursive function UpdateOrderHelper_jm_update_0(this) result(jresult)
    class(UpdateOrderHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_orderHashMap
    class(HashMap), pointer :: j_whereHashMap
    character(len=:), allocatable :: j_error
    class(StdUtil), pointer :: jtemp5
    class(StdUtil), pointer :: jtemp6
    class(EntryData), pointer :: jtemp7
    class(StoreFrontData), pointer :: jtemp8
    class(EntryData), pointer :: jtemp9
    class(OrderHistoryEntity), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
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
            j_success = 'Successful update'
            jtemp5 => StdUtil_jm_getInstance_0()
            j_orderHashMap => jtemp5%jm_createHashMap_0()
            jtemp6 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp6%jm_createHashMap_0()
            jtemp7 => EntryData_jm_getInstance_0()
            jdiscardRef => j_orderHashMap%jm_put_2(jtemp7%f_ID, this%f_entryId)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderData_jstatic_ID(), this%f_orderId)
            jdiscardRef => j_orderHashMap%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            jtemp8 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_orderHashMap%jm_put_2(jtemp8%f_NAME, this%f_storeName)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPEDDATE(), this%f_shipDate)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_ORDERDATE(), this%f_orderDate)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_TRANSDATE(), this%f_transDate)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_CANCELDATE(), this%f_cancelDate)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_STATUS(), this%f_status)
            jdiscardRef => j_orderHashMap%jm_put_2(PaymentData_jstatic_METHOD(), this%f_paymentMethod)
            jdiscardRef => j_orderHashMap%jm_put_2(PaymentData_jstatic_NAME(), this%f_name)
            jdiscardRef => j_orderHashMap%jm_put_2(PaymentData_jstatic_TYPE(), this%f_type)
            jdiscardRef => j_orderHashMap%jm_put_2(PaymentData_jstatic_EXPIRATION(), this%f_expiration)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_NAME(), this%f_billingName)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_STREET(), this%f_billingStreet)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_CITY(), this%f_billingCity)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_STATE(), this%f_billingState)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_CODE(), this%f_billingCode)
            jdiscardRef => j_orderHashMap%jm_put_2(BillingAddressData_jstatic_COUNTRY(), this%f_billingCountry)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_NAME(), this%f_shippingName)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_STREET(), this%f_shippingStreet)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_CITY(), this%f_shippingCity)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_STATE(), this%f_shippingState)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_CODE(), this%f_shippingCode)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingAddressData_jstatic_COUNTRY(), this%f_shippingCountry)
            jdiscardRef => j_orderHashMap%jm_put_2(ShippingMethodData_jstatic_NAME(), this%f_shippingMethodName)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_SUBTOTAL(), this%f_subTotal)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPINGCOST(), this%f_shippingCost)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_TAX(), this%f_tax)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderHistoryData_jstatic_TOTAL(), this%f_total)
            jtemp9 => EntryData_jm_getInstance_0()
            jdiscardRef => j_orderHashMap%jm_put_2(jtemp9%f_SPECIAL, this%f_special)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderData_jstatic_CUSTOMERCOMMENT(), this%f_userComment)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderData_jstatic_CUSTOMERCANCELCOMMENT(), this%f_userCancelComment)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderData_jstatic_STORECOMMENT(), this%f_storeComment)
            jdiscardRef => j_orderHashMap%jm_put_2(OrderData_jstatic_STORECANCELCOMMENT(), this%f_storeCancelComment)
            jdiscardRef => j_whereHashMap%jm_put_2(OrderData_jstatic_ID(), this%f_orderId)
            jtemp10 => OrderHistoryEntityFactory_jm_getInstance_0()
            call jtemp10%jm_update_2(j_whereHashMap, j_orderHashMap)
            associate (jstatic_N76845 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76845%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module UpdateOrderHelper_m

