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
module OrderItemsEntityInterface_m
  use JR_m
  use BasicArrayList_m
  use BasketReview_m
  use OrderInterface_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: OrderItemsEntityInterface
  contains
    procedure :: jm_setStatus_3 => OrderItemsEntityInterface_jm_setStatus_3
    procedure :: jm_isEverythingShipped_1 => OrderItemsEntityInterface_jm_isEverythingShipped_1
    procedure :: jm_getBasketReview_1 => OrderItemsEntityInterface_jm_getBasketReview_1
    procedure :: jm_insert_2 => OrderItemsEntityInterface_jm_insert_2
    procedure :: jm_insert_1 => OrderItemsEntityInterface_jm_insert_1
  end type


contains

  function OrderItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemsEntityInterface)
      jresult => object
    end select
  end function

  function OrderItemsEntityInterface_jnew_0() result(this)
    class(OrderItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'OrderItemsEntityInterface'
  end function

  recursive subroutine OrderItemsEntityInterface_jm_setStatus_3(this, j_orderId, j_groupId, j_status)
    class(OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_groupId
    character(len=*), intent(in) :: j_status
    error stop 'AbstractMethodError: OrderItemsEntityInterface.setStatus'
  end subroutine

  recursive function OrderItemsEntityInterface_jm_isEverythingShipped_1(this, j_orderId) result(jresult)
    class(OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    logical :: jresult
    error stop 'AbstractMethodError: OrderItemsEntityInterface.isEverythingShipped'
  end function

  recursive function OrderItemsEntityInterface_jm_getBasketReview_1(this, j_orderId) result(jresult)
    class(OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    class(BasketReview), pointer :: jresult
    error stop 'AbstractMethodError: OrderItemsEntityInterface.getBasketReview'
  end function

  recursive subroutine OrderItemsEntityInterface_jm_insert_2(this, j_userName, j_order)
    class(OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(OrderInterface), target, optional :: j_order
    error stop 'AbstractMethodError: OrderItemsEntityInterface.insert'
  end subroutine

  recursive subroutine OrderItemsEntityInterface_jm_insert_1(this, j_values)
    class(OrderItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: OrderItemsEntityInterface.insert'
  end subroutine
end module OrderItemsEntityInterface_m

