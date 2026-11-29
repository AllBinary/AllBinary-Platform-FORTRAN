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
module OrderData_m
  use JR_m
  implicit none

  type, extends(JObject) :: OrderData
  end type

  character(len=:), allocatable, save :: OrderData_jcell_ORDERS
  logical, save :: OrderData_jset_ORDERS = .false.
  character(len=:), allocatable, save :: OrderData_jcell_ORDER
  logical, save :: OrderData_jset_ORDER = .false.
  character(len=:), allocatable, save :: OrderData_jcell_ID
  logical, save :: OrderData_jset_ID = .false.
  character(len=:), allocatable, save :: OrderData_jcell_CUSTOMERCOMMENT
  logical, save :: OrderData_jset_CUSTOMERCOMMENT = .false.
  character(len=:), allocatable, save :: OrderData_jcell_CUSTOMERCANCELCOMMENT
  logical, save :: OrderData_jset_CUSTOMERCANCELCOMMENT = .false.
  character(len=:), allocatable, save :: OrderData_jcell_STORECOMMENT
  logical, save :: OrderData_jset_STORECOMMENT = .false.
  character(len=:), allocatable, save :: OrderData_jcell_STORECANCELCOMMENT
  logical, save :: OrderData_jset_STORECANCELCOMMENT = .false.

contains

  function OrderData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderData)
      jresult => object
    end select
  end function

  function OrderData_jstatic_ORDERS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_ORDERS) then
      OrderData_jset_ORDERS = .true.
      OrderData_jcell_ORDERS = 'ORDERS'
    end if
    jresult = OrderData_jcell_ORDERS
  end function

  subroutine OrderData_jsetstatic_ORDERS(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_ORDERS = .true.
    OrderData_jcell_ORDERS = jvalue
  end subroutine

  function OrderData_jstatic_ORDER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_ORDER) then
      OrderData_jset_ORDER = .true.
      OrderData_jcell_ORDER = 'ORDER'
    end if
    jresult = OrderData_jcell_ORDER
  end function

  subroutine OrderData_jsetstatic_ORDER(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_ORDER = .true.
    OrderData_jcell_ORDER = jvalue
  end subroutine

  function OrderData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_ID) then
      OrderData_jset_ID = .true.
      OrderData_jcell_ID = 'ORDER_ID'
    end if
    jresult = OrderData_jcell_ID
  end function

  subroutine OrderData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_ID = .true.
    OrderData_jcell_ID = jvalue
  end subroutine

  function OrderData_jstatic_CUSTOMERCOMMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_CUSTOMERCOMMENT) then
      OrderData_jset_CUSTOMERCOMMENT = .true.
      OrderData_jcell_CUSTOMERCOMMENT = 'ORDER_CUSTOMER_COMMENT'
    end if
    jresult = OrderData_jcell_CUSTOMERCOMMENT
  end function

  subroutine OrderData_jsetstatic_CUSTOMERCOMMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_CUSTOMERCOMMENT = .true.
    OrderData_jcell_CUSTOMERCOMMENT = jvalue
  end subroutine

  function OrderData_jstatic_CUSTOMERCANCELCOMMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_CUSTOMERCANCELCOMMENT) then
      OrderData_jset_CUSTOMERCANCELCOMMENT = .true.
      OrderData_jcell_CUSTOMERCANCELCOMMENT = 'ORDER_CUSTOMER_CANCEL_COMMENT'
    end if
    jresult = OrderData_jcell_CUSTOMERCANCELCOMMENT
  end function

  subroutine OrderData_jsetstatic_CUSTOMERCANCELCOMMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_CUSTOMERCANCELCOMMENT = .true.
    OrderData_jcell_CUSTOMERCANCELCOMMENT = jvalue
  end subroutine

  function OrderData_jstatic_STORECOMMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_STORECOMMENT) then
      OrderData_jset_STORECOMMENT = .true.
      OrderData_jcell_STORECOMMENT = 'ORDER_STORE_COMMENT'
    end if
    jresult = OrderData_jcell_STORECOMMENT
  end function

  subroutine OrderData_jsetstatic_STORECOMMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_STORECOMMENT = .true.
    OrderData_jcell_STORECOMMENT = jvalue
  end subroutine

  function OrderData_jstatic_STORECANCELCOMMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderData_jset_STORECANCELCOMMENT) then
      OrderData_jset_STORECANCELCOMMENT = .true.
      OrderData_jcell_STORECANCELCOMMENT = 'ORDER_STORE_CANCEL_COMMENT'
    end if
    jresult = OrderData_jcell_STORECANCELCOMMENT
  end function

  subroutine OrderData_jsetstatic_STORECANCELCOMMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderData_jset_STORECANCELCOMMENT = .true.
    OrderData_jcell_STORECANCELCOMMENT = jvalue
  end subroutine

  function OrderData_jnew_0() result(this)
    class(OrderData), pointer :: this
    allocate(this)
    this%jclass = 'OrderData'
  end function
end module OrderData_m

