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
! package org.allbinary.data.tables.user.commerce.inventory.order
module OrderHistoryEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use Random_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use EntryData_m
  use HistoryDbInitInfo_m
  use UserData_m
  use BillingAddressData_m
  use ShippingAddressData_m
  use StreetAddress_m
  use Basket_m
  use BasketInterface_m
  use Order_m
  use OrderData_m
  use OrderHistory_m
  use OrderHistoryData_m
  use Money_m
  use PaymentData_m
  use PaymentInterface_m
  use TaxFactory_m
  use ShippingMethodData_m
  use ShippingMethods_m
  use ShippingInterface_m
  use OrderHistoryIdGenerator_m
  use TableDataFactory_m
  use BillingAddressesEntity_m
  use ShippingAddressesEntity_m
  use PaymentEntity_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use SuperCrypt_m
  use StringMaker_m
  use StringUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Long_m
  use Float_m
  use OrderHistoryEntityInterface_m
  use Long_m
  use Integer_m
  implicit none

  type, extends(AbSqlBean) :: OrderHistoryEntity
  contains
    procedure :: jm_insert_2 => OrderHistoryEntity_jm_insert_2
    procedure :: jm_insert_1 => OrderHistoryEntity_jm_insert_1
    procedure :: jm_setStatus_2 => OrderHistoryEntity_jm_setStatus_2
    procedure :: jm_setPaymentMethod_2 => OrderHistoryEntity_jm_setPaymentMethod_2
    procedure :: jm_getStoreOrders_1 => OrderHistoryEntity_jm_getStoreOrders_1
    procedure :: jm_getOrders_1 => OrderHistoryEntity_jm_getOrders_1
    procedure :: jm_getOrders_3 => OrderHistoryEntity_jm_getOrders_3
    procedure :: jm_getOrders_2 => OrderHistoryEntity_jm_getOrders_2
    procedure :: jm_getOrder_1 => OrderHistoryEntity_jm_getOrder_1
    procedure :: jm_createTableStatement_0 => OrderHistoryEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => OrderHistoryEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => OrderHistoryEntity_jm_dropTable_0
    procedure :: jm_update_2 => OrderHistoryEntity_jm_update_2
  end type

  ! OrderHistoryEntity used as a OrderHistoryEntityInterface
  type, extends(OrderHistoryEntityInterface) :: OrderHistoryEntity_jas_OrderHistoryEntityInterface
    class(OrderHistoryEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_2 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm_insert_2
    procedure :: jm_setStatus_2 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d5e0e93
    procedure :: jm_setPaymentMethod_2 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6e5f594c
    procedure :: jm_getStoreOrders_1 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__2d67dc36
    procedure :: jm_getOrders_1 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d9e4fb9
    procedure :: jm_getOrders_3 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d9e4fbb
    procedure :: jm_getOrder_1 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__35159cde
    procedure :: jm_update_2 => OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm_update_2
  end type


contains

  function OrderHistoryEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryEntity)
      jresult => object
    class is (OrderHistoryEntity_jas_OrderHistoryEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function OrderHistoryEntity_jas_OrderHistoryEntityInterface_jnew(object) result(jresult)
    class(OrderHistoryEntity), target :: object
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'OrderHistoryEntity'
    jresult%jtarget => object
  end function

  recursive subroutine OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm_insert_2(this, j_userName, j_order)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(Order), target, optional :: j_order
    call this%jtarget%jm_insert_2(j_userName, j_order)
  end subroutine

  recursive subroutine OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d5e0e93(this, j_orderId, j_status)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_status
    call this%jtarget%jm_setStatus_2(j_orderId, j_status)
  end subroutine

  recursive subroutine OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6e5f594c(this, j_orderId, j_status)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_status
    call this%jtarget%jm_setPaymentMethod_2(j_orderId, j_status)
  end subroutine

  recursive function OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__2d67dc36(this, j_storeFrontInterface) result(jresult)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getStoreOrders_1(j_storeFrontInterface)
  end function

  recursive function OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d9e4fb9(this, j_userName) result(jresult)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getOrders_1(j_userName)
  end function

  recursive function OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__6d9e4fbb(this, j_status, j_fromDate, j_toDate) result(jresult)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_status
    character(len=*), intent(in) :: j_fromDate
    character(len=*), intent(in) :: j_toDate
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getOrders_3(j_status, j_fromDate, j_toDate)
  end function

  recursive function OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm__35159cde(this, j_id) result(jresult)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    class(OrderHistory), pointer :: jresult
    jresult => this%jtarget%jm_getOrder_1(j_id)
  end function

  recursive subroutine OrderHistoryEntity_jas_OrderHistoryEntityInterface_jm_update_2(this, j_whereHashMap, j_orderHashMap)
    class(OrderHistoryEntity_jas_OrderHistoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_whereHashMap
    class(HashMap), target, optional :: j_orderHashMap
    call this%jtarget%jm_update_2(j_whereHashMap, j_orderHashMap)
  end subroutine

  recursive function OrderHistoryEntity_jnew_0() result(this)
    class(OrderHistoryEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistoryEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'orderhistory'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine OrderHistoryEntity_jm_insert_2(this, j_userName, j_order)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(Order), target, optional :: j_order
    class(BasicArrayList), pointer :: j_vector
    class(PaymentInterface), pointer :: j_paymentInterface
    class(StreetAddress), pointer :: j_billingAddress
    class(StreetAddress), pointer :: j_shippingAddress
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(ShippingInterface), pointer :: j_shippingInterface
    class(Money), pointer :: j_shippingCost
    class(BasketInterface), pointer :: j_basketInterface
    class(Money), pointer :: j_subTotal
    real(4) :: j_taxRate
    class(Money), pointer :: j_tax
    class(Money), pointer :: j_total
    character(len=:), allocatable :: j_empty
    character(len=:), allocatable :: j_ZERO
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    integer(4) :: j_random
    class(PaymentEntity), pointer :: jtemp1
    class(BillingAddressesEntity), pointer :: jtemp2
    class(ShippingAddressesEntity), pointer :: jtemp3
    class(ShippingMethods), pointer :: jtemp4
    class(TaxModuleInterface), pointer :: jtemp5
    class(TaxFactory), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(OrderHistoryIdGenerator), pointer :: jtemp8
    class(TableDataFactory), pointer :: jtemp9
    integer(8) :: jtemp10
    class(Random), pointer :: jtemp11
    class(SuperCrypt), pointer :: jtemp12
    integer(4) :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        continue ! try
            jtemp1 => PaymentEntity_jnew_0()
            j_paymentInterface => jtemp1%jm_getDefault_1(j_userName)
            jtemp2 => BillingAddressesEntity_jnew_1(j_userName)
            j_billingAddress => jtemp2%jm_getDefault_0()
            jtemp3 => ShippingAddressesEntity_jnew_1(j_userName)
            j_shippingAddress => jtemp3%jm_getDefault_0()
            j_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_order%jm_getStoreName_0())
            jtemp4 => ShippingMethods_jnew_2(j_abeClientInformation, j_storeFrontInterface)
            j_shippingInterface => jtemp4%jm_getShippingInterface_1(j_order%jm_getShippingMethod_0())
            j_shippingCost => j_shippingInterface%jm_getCost_1(j_order)
            j_basketInterface => j_order%jm_getBasket_0()
            j_subTotal => j_basketInterface%jm_getSubTotal_0()
            jtemp6 => TaxFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getInstance_2(j_abeClientInformation, j_storeFrontInterface)
            j_taxRate = jtemp5%jm_getTaxRate_2(j_shippingAddress, j_storeFrontInterface)
            j_tax => Money_jnew_0()
            j_total => Money_jnew_0()
            call j_total%jm_add_1(j_shippingCost%jm_toString_0())
            call j_total%jm_add_1(j_subTotal%jm_toString_0())
            call j_tax%jm_add_1(j_total%jm_toString_0())
            call j_tax%jm_multiply_1(j_taxRate)
            call j_total%jm_add_1(j_tax%jm_toString_0())
            jtemp7 => StringUtil_jm_getInstance_0()
            j_empty = jtemp7%f_EMPTY_STRING
            jtemp8 => OrderHistoryIdGenerator_jnew_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp8%jm_getNext_0()))
            jtemp9 => TableDataFactory_jm_getInstance_0()
            j_ZERO = jtemp9%f_ZERO_STRING
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getId_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_userName))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getStoreName_0()))
            j_calendar => Calendar_jm_getInstance_0()
            jtemp10 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp10%jm_toString_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(OrderHistoryData_jstatic_PREPROCESSING()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getPaymentMethod_0()))
            if (associated(j_paymentInterface)) then
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_paymentInterface%jm_getName_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_paymentInterface%jm_getType_0()))
                jdiscardBoolean = j_vector%jm_add_1(j_paymentInterface%jm_getExpiration_0())
                jtemp11 => Random_jnew_0()
                j_random = jtemp11%jm_nextInt_1(SuperCrypt_jstatic_KEYMAX())
                jtemp12 => SuperCrypt_jnew_1(j_random)
                jdiscardBoolean = j_vector%jm_add_1(jtemp12%jm_encrypt_1(j_paymentInterface%jm_getNumber_0()))
                jtemp13 = j_random
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp13%jm_toString_0()))
            else
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO))
            end if
            if (associated(j_billingAddress)) then
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getName_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getStreet_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getCity_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getState_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getCode_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_billingAddress%jm_getCountry_0()))
            else
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
            end if
            if (associated(j_shippingAddress)) then
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getName_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getStreet_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getCity_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getState_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getCode_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingAddress%jm_getCountry_0()))
            else
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_empty))
            end if
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getShippingMethod_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_subTotal%jm_toString_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_shippingCost%jm_toString_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_tax%jm_toString_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_total%jm_toString_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getSpecial_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getUserComments_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getUserCancelComments_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getStoreComments_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getStoreCancelComments_0()))
            call this%jm_insert_1(j_vector)
            associate (jstatic_N84180 => LogConfigTypes_jstatic_LOGGING())
            jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N84180%jm_contains_1(jtemp14%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine OrderHistoryEntity_jm_insert_1(this, j_values)
    class(OrderHistoryEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N84552 => LogConfigTypes_jstatic_LOGGING())
            jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N84552%jm_contains_1(jtemp16%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine OrderHistoryEntity_jm_setStatus_2(this, j_orderId, j_status)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_status
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(HashMap), pointer :: j_updateHashMap
    integer(8) :: jtemp18
    class(StdUtil), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_calendar => Calendar_jm_getInstance_0()
            jtemp18 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp18%jm_toString_0()
            jtemp19 => StdUtil_jm_getInstance_0()
            j_updateHashMap => jtemp19%jm_createHashMap_0()
            jdiscardRef => j_updateHashMap%jm_put_2(OrderHistoryData_jstatic_STATUS(), j_status)
            if ((JR_compareTo(j_status, OrderHistoryData_jstatic_CANCELLED()) == 0)) then
                jdiscardRef => j_updateHashMap%jm_put_2(OrderHistoryData_jstatic_CANCELDATE(), j_time)
            else if ((JR_compareTo(j_status, OrderHistoryData_jstatic_SHIPPED()) == 0)) then
                jdiscardRef => j_updateHashMap%jm_put_2(OrderHistoryData_jstatic_SHIPPEDDATE(), j_time)
            end if
            call this%AbSqlBean%jm_updateWhere_3(OrderData_jstatic_ID(), j_orderId, j_updateHashMap)
  end subroutine

  recursive subroutine OrderHistoryEntity_jm_setPaymentMethod_2(this, j_orderId, j_paymentMethod)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_paymentMethod
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(HashMap), pointer :: j_updateHashMap
    integer(8) :: jtemp21
    class(StdUtil), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_calendar => Calendar_jm_getInstance_0()
            jtemp21 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp21%jm_toString_0()
            jtemp22 => StdUtil_jm_getInstance_0()
            j_updateHashMap => jtemp22%jm_createHashMap_0()
            jdiscardRef => j_updateHashMap%jm_put_2(PaymentData_jstatic_METHOD(), j_paymentMethod)
            jdiscardRef => j_updateHashMap%jm_put_2(OrderHistoryData_jstatic_TRANSDATE(), j_time)
            call this%AbSqlBean%jm_updateWhere_3(OrderData_jstatic_ID(), j_orderId, j_updateHashMap)
  end subroutine

  recursive function OrderHistoryEntity_jm_getStoreOrders_1(this, j_storeFrontInterface) result(jresult)
    class(OrderHistoryEntity), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_orderReviewVector
    class(HashMap), pointer :: j_whereHashMap
    class(BasicArrayList), pointer :: j_orderHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_orderReviewHashMap
    class(OrderHistory), pointer :: j_orderReview
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp24
    class(StoreFrontData), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_orderReviewVector => BasicArrayListD_jnew_0()
        jtemp24 => StdUtil_jm_getInstance_0()
        j_whereHashMap => jtemp24%jm_createHashMap_0()
        jtemp25 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_whereHashMap%jm_put_2(jtemp25%f_NAME, j_storeFrontInterface%jm_getName_0())
        j_orderHashMapVector => this%AbSqlBean%jm_getRows_1(j_whereHashMap)
        j_size = j_orderHashMapVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_orderReviewHashMap => HashMap_jcast(j_orderHashMapVector%jm_get_1(j_i))
            j_orderReview => OrderHistory_jnew_2(Basket_jnew_0(), j_orderReviewHashMap)
            jdiscardBoolean = j_orderReviewVector%jm_add_1(j_orderReview)
            j_i = j_i + 1
        end do
        jresult => j_orderReviewVector
        return
  end function

  recursive function OrderHistoryEntity_jm_getOrders_1(this, j_userName) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_orderReviewVector
    class(HashMap), pointer :: j_whereHashMap
    class(BasicArrayList), pointer :: j_orderHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_orderReviewHashMap
    class(OrderHistory), pointer :: j_orderReview
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_orderReviewVector => BasicArrayListD_jnew_0()
        jtemp26 => StdUtil_jm_getInstance_0()
        j_whereHashMap => jtemp26%jm_createHashMap_0()
        jdiscardRef => j_whereHashMap%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
        j_orderHashMapVector => this%AbSqlBean%jm_getRows_1(j_whereHashMap)
        j_size = j_orderHashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_orderReviewHashMap => HashMap_jcast(j_orderHashMapVector%jm_get_1(j_index))
            j_orderReview => OrderHistory_jnew_2(Basket_jnew_0(), j_orderReviewHashMap)
            jdiscardBoolean = j_orderReviewVector%jm_add_1(j_orderReview)
            j_index = j_index + 1
        end do
        jresult => j_orderReviewVector
        return
  end function

  recursive function OrderHistoryEntity_jm_getOrders_3(this, j_status, j_fromDate, j_toDate) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_status
    character(len=*), intent(in) :: j_fromDate
    character(len=*), intent(in) :: j_toDate
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_orderReviewVector
    class(HashMap), pointer :: j_whereHashMap
    class(BasicArrayList), pointer :: j_orderHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_orderReviewHashMap
    class(OrderHistory), pointer :: j_orderReview
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_orderReviewVector => BasicArrayListD_jnew_0()
        jtemp27 => StdUtil_jm_getInstance_0()
        j_whereHashMap => jtemp27%jm_createHashMap_0()
        jdiscardRef => j_whereHashMap%jm_put_2(OrderHistoryData_jstatic_STATUS(), j_status)
        j_orderHashMapVector => this%AbSqlBean%jm_getRowsWhereBetween_4(j_whereHashMap, OrderHistoryData_jstatic_ORDERDATE(), j_fromDate, j_toDate)
        j_size = j_orderHashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_orderReviewHashMap => HashMap_jcast(j_orderHashMapVector%jm_get_1(j_index))
            j_orderReview => OrderHistory_jnew_2(Basket_jnew_0(), j_orderReviewHashMap)
            jdiscardBoolean = j_orderReviewVector%jm_add_1(j_orderReview)
            j_index = j_index + 1
        end do
        jresult => j_orderReviewVector
        return
  end function

  recursive function OrderHistoryEntity_jm_getOrders_2(this, j_fromDate, j_toDate) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_fromDate
    character(len=*), intent(in) :: j_toDate
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_orderReviewVector
    class(BasicArrayList), pointer :: j_orderHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_orderReviewHashMap
    class(OrderHistory), pointer :: j_orderReview
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_orderReviewVector => BasicArrayListD_jnew_0()
        j_orderHashMapVector => this%AbSqlBean%jm_getRowsWhereBetween_3(OrderHistoryData_jstatic_ORDERDATE(), j_fromDate, j_toDate)
        j_size = j_orderHashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_orderReviewHashMap => HashMap_jcast(j_orderHashMapVector%jm_get_1(j_index))
            j_orderReview => OrderHistory_jnew_2(Basket_jnew_0(), j_orderReviewHashMap)
            jdiscardBoolean = j_orderReviewVector%jm_add_1(j_orderReview)
            j_index = j_index + 1
        end do
        jresult => j_orderReviewVector
        return
  end function

  recursive function OrderHistoryEntity_jm_getOrder_1(this, j_id) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=*), intent(in) :: j_id
    class(OrderHistory), pointer :: jresult
    class(HashMap), pointer :: j_whereHashMap
    class(HashMap), pointer :: j_orderReviewHashMap
    class(OrderHistory), pointer :: j_orderHistory
    class(StdUtil), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp28 => StdUtil_jm_getInstance_0()
        j_whereHashMap => jtemp28%jm_createHashMap_0()
        jdiscardRef => j_whereHashMap%jm_put_2(OrderData_jstatic_ID(), j_id)
        j_orderReviewHashMap => this%AbSqlBean%jm_getRow_1(j_whereHashMap)
        if (associated(j_orderReviewHashMap)) then
            j_orderHistory => OrderHistory_jnew_2(Basket_jnew_0(), j_orderReviewHashMap)
            jresult => j_orderHistory
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function OrderHistoryEntity_jm_createTableStatement_0(this) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(StringMaker), pointer :: j_stringBuffer
    class(StoreFrontData), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_entryData => EntryData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('CREATE TABLE ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(' (')
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_ID())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp29 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp29%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_SHIPPEDDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_ORDERDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_TRANSDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_CANCELDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_STATUS())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_METHOD())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_TYPE())
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_EXPIRATION())
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_NUMBER())
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_ENCRYPTION)
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_STREET())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_CITY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_STATE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_CODE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(BillingAddressData_jstatic_COUNTRY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_STREET())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_CITY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_STATE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_CODE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_COUNTRY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingMethodData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_SUBTOTAL())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_SHIPPINGCOST())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_TAX())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_TOTAL())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_SPECIAL)
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_CUSTOMERCOMMENT())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_CUSTOMERCANCELCOMMENT())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_STORECOMMENT())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_STORECANCELCOMMENT())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1('PRIMARY KEY(')
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(') )')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function OrderHistoryEntity_jm_createTable_0(this) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function OrderHistoryEntity_jm_dropTable_0(this) result(jresult)
    class(OrderHistoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine OrderHistoryEntity_jm_update_2(this, j_whereHashMap, j_orderHashMap)
    class(OrderHistoryEntity), target :: this
    class(HashMap), target, optional :: j_whereHashMap
    class(HashMap), target, optional :: j_orderHashMap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_updateWhere_2(j_whereHashMap, j_orderHashMap)
  end subroutine
end module OrderHistoryEntity_m

function OrderHistoryEntity_jnew_0_jext() result(this)
  use OrderHistoryEntity_m, only: JObject, OrderHistoryEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OrderHistoryEntity_jnew_0()
end function

