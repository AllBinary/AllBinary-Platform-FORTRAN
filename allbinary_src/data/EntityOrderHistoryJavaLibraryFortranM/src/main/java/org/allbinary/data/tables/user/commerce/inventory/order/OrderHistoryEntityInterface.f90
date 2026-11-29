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
module OrderHistoryEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use Order_m
  use OrderHistory_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: OrderHistoryEntityInterface
  contains
    procedure :: jm_insert_2 => OrderHistoryEntityInterface_jm_insert_2
    procedure :: jm_setStatus_2 => OrderHistoryEntityInterface_jm_setStatus_2
    procedure :: jm_setPaymentMethod_2 => OrderHistoryEntityInterface_jm_setPaymentMethod_2
    procedure :: jm_getStoreOrders_1 => OrderHistoryEntityInterface_jm_getStoreOrders_1
    procedure :: jm_getOrders_1 => OrderHistoryEntityInterface_jm_getOrders_1
    procedure :: jm_getOrders_3 => OrderHistoryEntityInterface_jm_getOrders_3
    procedure :: jm_getOrder_1 => OrderHistoryEntityInterface_jm_getOrder_1
    procedure :: jm_update_2 => OrderHistoryEntityInterface_jm_update_2
  end type


contains

  function OrderHistoryEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryEntityInterface)
      jresult => object
    end select
  end function

  function OrderHistoryEntityInterface_jnew_0() result(this)
    class(OrderHistoryEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryEntityInterface'
  end function

  recursive subroutine OrderHistoryEntityInterface_jm_insert_2(this, j_userName, j_order)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(Order), target, optional :: j_order
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.insert'
  end subroutine

  recursive subroutine OrderHistoryEntityInterface_jm_setStatus_2(this, j_orderId, j_status)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_status
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.setStatus'
  end subroutine

  recursive subroutine OrderHistoryEntityInterface_jm_setPaymentMethod_2(this, j_orderId, j_status)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_status
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.setPaymentMethod'
  end subroutine

  recursive function OrderHistoryEntityInterface_jm_getStoreOrders_1(this, j_storeFrontInterface) result(jresult)
    class(OrderHistoryEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.getStoreOrders'
  end function

  recursive function OrderHistoryEntityInterface_jm_getOrders_1(this, j_userName) result(jresult)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.getOrders'
  end function

  recursive function OrderHistoryEntityInterface_jm_getOrders_3(this, j_status, j_fromDate, j_toDate) result(jresult)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_status
    character(len=*), intent(in) :: j_fromDate
    character(len=*), intent(in) :: j_toDate
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.getOrders'
  end function

  recursive function OrderHistoryEntityInterface_jm_getOrder_1(this, j_id) result(jresult)
    class(OrderHistoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    class(OrderHistory), pointer :: jresult
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.getOrder'
  end function

  recursive subroutine OrderHistoryEntityInterface_jm_update_2(this, j_whereHashMap, j_orderHashMap)
    class(OrderHistoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_whereHashMap
    class(HashMap), target, optional :: j_orderHashMap
    error stop 'AbstractMethodError: OrderHistoryEntityInterface.update'
  end subroutine
end module OrderHistoryEntityInterface_m

