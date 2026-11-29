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
! package org.allbinary.business.user.commerce.inventory.order
module OrderProcessorUtil_m
  use JR_m
  use OrderIdGenerator_m
  use OrderHistoryEntity_m
  use OrderItemsEntity_m
  use Order_m
  implicit none

  type, extends(JObject) :: OrderProcessorUtil
    character(len=:), allocatable :: f_ORDER_PROCESSED
  contains
    procedure :: jm_process_2 => OrderProcessorUtil_jm_process_2
  end type

  class(OrderProcessorUtil), pointer, save :: OrderProcessorUtil_jcell_instance => null()
  logical, save :: OrderProcessorUtil_jset_instance = .false.

contains

  function OrderProcessorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderProcessorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderProcessorUtil)
      jresult => object
    end select
  end function

  function OrderProcessorUtil_jstatic_instance() result(jresult)
    class(OrderProcessorUtil), pointer :: jresult
    if (.not. OrderProcessorUtil_jset_instance) then
      OrderProcessorUtil_jset_instance = .true.
      OrderProcessorUtil_jcell_instance => OrderProcessorUtil_jnew_0()
    end if
    jresult => OrderProcessorUtil_jcell_instance
  end function

  subroutine OrderProcessorUtil_jsetstatic_instance(jvalue)
    class(OrderProcessorUtil), target, optional :: jvalue
    OrderProcessorUtil_jset_instance = .true.
    if (present(jvalue)) then
      OrderProcessorUtil_jcell_instance => jvalue
    else
      OrderProcessorUtil_jcell_instance => null()
    end if
  end subroutine

  function OrderProcessorUtil_jnew_0() result(this)
    class(OrderProcessorUtil), pointer :: this
    allocate(this)
    this%jclass = 'OrderProcessorUtil'
    this%f_ORDER_PROCESSED = ''
    this%f_ORDER_PROCESSED = 'Order Processed'
  end function

  recursive function OrderProcessorUtil_jm_getInstance_0() result(jresult)
    class(OrderProcessorUtil), pointer :: jresult
        jresult => OrderProcessorUtil_jstatic_instance()
        return
  end function

  recursive function OrderProcessorUtil_jm_process_2(this, j_userName, j_order) result(jresult)
    class(OrderProcessorUtil), target :: this
    character(len=*), intent(in) :: j_userName
    class(Order), target, optional :: j_order
    character(len=:), allocatable :: jresult
    class(OrderItemsEntity), pointer :: j_orderItems
    class(OrderHistoryEntity), pointer :: j_orderHistory
    class(OrderIdGenerator), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_orderItems => OrderItemsEntity_jnew_0()
        j_orderHistory => OrderHistoryEntity_jnew_0()
        jtemp1 => OrderIdGenerator_jnew_0()
        call j_order%jm_setId_1(jtemp1%jm_getNext_0())
        call j_orderItems%jm_insert_2(j_userName, j_order)
        call j_orderHistory%jm_insert_2(j_userName, j_order)
        jresult = this%f_ORDER_PROCESSED
        return
  end function
end module OrderProcessorUtil_m

