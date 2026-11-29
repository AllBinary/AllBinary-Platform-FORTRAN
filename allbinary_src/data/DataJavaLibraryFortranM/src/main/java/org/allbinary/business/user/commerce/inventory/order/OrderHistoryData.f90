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
module OrderHistoryData_m
  use JR_m
  implicit none

  type, extends(JObject) :: OrderHistoryData
  end type

  integer(4), save :: OrderHistoryData_jcell_MAXIDLEN
  logical, save :: OrderHistoryData_jset_MAXIDLEN = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_DATEDELTA
  logical, save :: OrderHistoryData_jset_DATEDELTA = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_DATETYPE
  logical, save :: OrderHistoryData_jset_DATETYPE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TYPELONG
  logical, save :: OrderHistoryData_jset_TYPELONG = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TYPECAESAR
  logical, save :: OrderHistoryData_jset_TYPECAESAR = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TODATE
  logical, save :: OrderHistoryData_jset_TODATE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_FROMHOUR
  logical, save :: OrderHistoryData_jset_FROMHOUR = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_FROMDAY
  logical, save :: OrderHistoryData_jset_FROMDAY = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_FROMMONTH
  logical, save :: OrderHistoryData_jset_FROMMONTH = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_FROMYEAR
  logical, save :: OrderHistoryData_jset_FROMYEAR = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TOHOUR
  logical, save :: OrderHistoryData_jset_TOHOUR = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TODAY
  logical, save :: OrderHistoryData_jset_TODAY = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TOMONTH
  logical, save :: OrderHistoryData_jset_TOMONTH = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TOYEAR
  logical, save :: OrderHistoryData_jset_TOYEAR = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_ORDERHISTORY
  logical, save :: OrderHistoryData_jset_ORDERHISTORY = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SHIPPEDDATE
  logical, save :: OrderHistoryData_jset_SHIPPEDDATE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_ORDERDATE
  logical, save :: OrderHistoryData_jset_ORDERDATE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TRANSDATE
  logical, save :: OrderHistoryData_jset_TRANSDATE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELDATE
  logical, save :: OrderHistoryData_jset_CANCELDATE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SHIPPEDDATEFORMATTED
  logical, save :: OrderHistoryData_jset_SHIPPEDDATEFORMATTED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_ORDERDATEFORMATTED
  logical, save :: OrderHistoryData_jset_ORDERDATEFORMATTED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TRANSDATEFORMATTED
  logical, save :: OrderHistoryData_jset_TRANSDATEFORMATTED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELDATEFORMATTED
  logical, save :: OrderHistoryData_jset_CANCELDATEFORMATTED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SUBTOTAL
  logical, save :: OrderHistoryData_jset_SUBTOTAL = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SHIPPINGCOST
  logical, save :: OrderHistoryData_jset_SHIPPINGCOST = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TAX
  logical, save :: OrderHistoryData_jset_TAX = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_TOTAL
  logical, save :: OrderHistoryData_jset_TOTAL = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELINFO
  logical, save :: OrderHistoryData_jset_CANCELINFO = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELTYPE
  logical, save :: OrderHistoryData_jset_CANCELTYPE = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_STATUS
  logical, save :: OrderHistoryData_jset_STATUS = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PREPROCESSINGNAME
  logical, save :: OrderHistoryData_jset_PREPROCESSINGNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PROCESSINGNAME
  logical, save :: OrderHistoryData_jset_PROCESSINGNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELLEDNAME
  logical, save :: OrderHistoryData_jset_CANCELLEDNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PARTIALLYSHIPPEDNAME
  logical, save :: OrderHistoryData_jset_PARTIALLYSHIPPEDNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SHIPPEDNAME
  logical, save :: OrderHistoryData_jset_SHIPPEDNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PREPROCESSING
  logical, save :: OrderHistoryData_jset_PREPROCESSING = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PROCESSING
  logical, save :: OrderHistoryData_jset_PROCESSING = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_CANCELLED
  logical, save :: OrderHistoryData_jset_CANCELLED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_PARTIALLYSHIPPED
  logical, save :: OrderHistoryData_jset_PARTIALLYSHIPPED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SHIPPED
  logical, save :: OrderHistoryData_jset_SHIPPED = .false.
  character(len=:), allocatable, save :: OrderHistoryData_jcell_SETSTATUS
  logical, save :: OrderHistoryData_jset_SETSTATUS = .false.

contains

  function OrderHistoryData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryData)
      jresult => object
    end select
  end function

  function OrderHistoryData_jstatic_MAXIDLEN() result(jresult)
    integer(4) :: jresult
    if (.not. OrderHistoryData_jset_MAXIDLEN) then
      OrderHistoryData_jset_MAXIDLEN = .true.
      OrderHistoryData_jcell_MAXIDLEN = 19
    end if
    jresult = OrderHistoryData_jcell_MAXIDLEN
  end function

  subroutine OrderHistoryData_jsetstatic_MAXIDLEN(jvalue)
    integer(4), value :: jvalue
    OrderHistoryData_jset_MAXIDLEN = .true.
    OrderHistoryData_jcell_MAXIDLEN = jvalue
  end subroutine

  function OrderHistoryData_jstatic_DATEDELTA() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_DATEDELTA) then
      OrderHistoryData_jset_DATEDELTA = .true.
      OrderHistoryData_jcell_DATEDELTA = 'DATE_DELTA'
    end if
    jresult = OrderHistoryData_jcell_DATEDELTA
  end function

  subroutine OrderHistoryData_jsetstatic_DATEDELTA(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_DATEDELTA = .true.
    OrderHistoryData_jcell_DATEDELTA = jvalue
  end subroutine

  function OrderHistoryData_jstatic_DATETYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_DATETYPE) then
      OrderHistoryData_jset_DATETYPE = .true.
      OrderHistoryData_jcell_DATETYPE = 'DATE_TYPE'
    end if
    jresult = OrderHistoryData_jcell_DATETYPE
  end function

  subroutine OrderHistoryData_jsetstatic_DATETYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_DATETYPE = .true.
    OrderHistoryData_jcell_DATETYPE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TYPELONG() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TYPELONG) then
      OrderHistoryData_jset_TYPELONG = .true.
      OrderHistoryData_jcell_TYPELONG = 'TYPE_LONG'
    end if
    jresult = OrderHistoryData_jcell_TYPELONG
  end function

  subroutine OrderHistoryData_jsetstatic_TYPELONG(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TYPELONG = .true.
    OrderHistoryData_jcell_TYPELONG = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TYPECAESAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TYPECAESAR) then
      OrderHistoryData_jset_TYPECAESAR = .true.
      OrderHistoryData_jcell_TYPECAESAR = 'TYPE_CAESAR'
    end if
    jresult = OrderHistoryData_jcell_TYPECAESAR
  end function

  subroutine OrderHistoryData_jsetstatic_TYPECAESAR(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TYPECAESAR = .true.
    OrderHistoryData_jcell_TYPECAESAR = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TODATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TODATE) then
      OrderHistoryData_jset_TODATE = .true.
      OrderHistoryData_jcell_TODATE = 'TO_DATE'
    end if
    jresult = OrderHistoryData_jcell_TODATE
  end function

  subroutine OrderHistoryData_jsetstatic_TODATE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TODATE = .true.
    OrderHistoryData_jcell_TODATE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_FROMHOUR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_FROMHOUR) then
      OrderHistoryData_jset_FROMHOUR = .true.
      OrderHistoryData_jcell_FROMHOUR = 'FROM_HOUR'
    end if
    jresult = OrderHistoryData_jcell_FROMHOUR
  end function

  subroutine OrderHistoryData_jsetstatic_FROMHOUR(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_FROMHOUR = .true.
    OrderHistoryData_jcell_FROMHOUR = jvalue
  end subroutine

  function OrderHistoryData_jstatic_FROMDAY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_FROMDAY) then
      OrderHistoryData_jset_FROMDAY = .true.
      OrderHistoryData_jcell_FROMDAY = 'FROM_DAY'
    end if
    jresult = OrderHistoryData_jcell_FROMDAY
  end function

  subroutine OrderHistoryData_jsetstatic_FROMDAY(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_FROMDAY = .true.
    OrderHistoryData_jcell_FROMDAY = jvalue
  end subroutine

  function OrderHistoryData_jstatic_FROMMONTH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_FROMMONTH) then
      OrderHistoryData_jset_FROMMONTH = .true.
      OrderHistoryData_jcell_FROMMONTH = 'FROM_MONTH'
    end if
    jresult = OrderHistoryData_jcell_FROMMONTH
  end function

  subroutine OrderHistoryData_jsetstatic_FROMMONTH(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_FROMMONTH = .true.
    OrderHistoryData_jcell_FROMMONTH = jvalue
  end subroutine

  function OrderHistoryData_jstatic_FROMYEAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_FROMYEAR) then
      OrderHistoryData_jset_FROMYEAR = .true.
      OrderHistoryData_jcell_FROMYEAR = 'FROM_YEAR'
    end if
    jresult = OrderHistoryData_jcell_FROMYEAR
  end function

  subroutine OrderHistoryData_jsetstatic_FROMYEAR(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_FROMYEAR = .true.
    OrderHistoryData_jcell_FROMYEAR = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TOHOUR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TOHOUR) then
      OrderHistoryData_jset_TOHOUR = .true.
      OrderHistoryData_jcell_TOHOUR = 'TO_HOUR'
    end if
    jresult = OrderHistoryData_jcell_TOHOUR
  end function

  subroutine OrderHistoryData_jsetstatic_TOHOUR(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TOHOUR = .true.
    OrderHistoryData_jcell_TOHOUR = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TODAY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TODAY) then
      OrderHistoryData_jset_TODAY = .true.
      OrderHistoryData_jcell_TODAY = 'TO_DAY'
    end if
    jresult = OrderHistoryData_jcell_TODAY
  end function

  subroutine OrderHistoryData_jsetstatic_TODAY(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TODAY = .true.
    OrderHistoryData_jcell_TODAY = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TOMONTH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TOMONTH) then
      OrderHistoryData_jset_TOMONTH = .true.
      OrderHistoryData_jcell_TOMONTH = 'TO_MONTH'
    end if
    jresult = OrderHistoryData_jcell_TOMONTH
  end function

  subroutine OrderHistoryData_jsetstatic_TOMONTH(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TOMONTH = .true.
    OrderHistoryData_jcell_TOMONTH = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TOYEAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TOYEAR) then
      OrderHistoryData_jset_TOYEAR = .true.
      OrderHistoryData_jcell_TOYEAR = 'TO_YEAR'
    end if
    jresult = OrderHistoryData_jcell_TOYEAR
  end function

  subroutine OrderHistoryData_jsetstatic_TOYEAR(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TOYEAR = .true.
    OrderHistoryData_jcell_TOYEAR = jvalue
  end subroutine

  function OrderHistoryData_jstatic_ORDERHISTORY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_ORDERHISTORY) then
      OrderHistoryData_jset_ORDERHISTORY = .true.
      OrderHistoryData_jcell_ORDERHISTORY = 'ORDERHISTORY'
    end if
    jresult = OrderHistoryData_jcell_ORDERHISTORY
  end function

  subroutine OrderHistoryData_jsetstatic_ORDERHISTORY(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_ORDERHISTORY = .true.
    OrderHistoryData_jcell_ORDERHISTORY = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SHIPPEDDATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SHIPPEDDATE) then
      OrderHistoryData_jset_SHIPPEDDATE = .true.
      OrderHistoryData_jcell_SHIPPEDDATE = 'ORDERHISTORY_SHIPPED_DATE'
    end if
    jresult = OrderHistoryData_jcell_SHIPPEDDATE
  end function

  subroutine OrderHistoryData_jsetstatic_SHIPPEDDATE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SHIPPEDDATE = .true.
    OrderHistoryData_jcell_SHIPPEDDATE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_ORDERDATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_ORDERDATE) then
      OrderHistoryData_jset_ORDERDATE = .true.
      OrderHistoryData_jcell_ORDERDATE = 'ORDERHISTORY_ORDER_DATE'
    end if
    jresult = OrderHistoryData_jcell_ORDERDATE
  end function

  subroutine OrderHistoryData_jsetstatic_ORDERDATE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_ORDERDATE = .true.
    OrderHistoryData_jcell_ORDERDATE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TRANSDATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TRANSDATE) then
      OrderHistoryData_jset_TRANSDATE = .true.
      OrderHistoryData_jcell_TRANSDATE = 'ORDERHISTORY_TRANS_DATE'
    end if
    jresult = OrderHistoryData_jcell_TRANSDATE
  end function

  subroutine OrderHistoryData_jsetstatic_TRANSDATE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TRANSDATE = .true.
    OrderHistoryData_jcell_TRANSDATE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELDATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELDATE) then
      OrderHistoryData_jset_CANCELDATE = .true.
      OrderHistoryData_jcell_CANCELDATE = 'ORDERHISTORY_CANCEL_DATE'
    end if
    jresult = OrderHistoryData_jcell_CANCELDATE
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELDATE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELDATE = .true.
    OrderHistoryData_jcell_CANCELDATE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SHIPPEDDATEFORMATTED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SHIPPEDDATEFORMATTED) then
      OrderHistoryData_jset_SHIPPEDDATEFORMATTED = .true.
      OrderHistoryData_jcell_SHIPPEDDATEFORMATTED = 'ORDERHISTORY_SHIPPED_DATE_FORMATTED'
    end if
    jresult = OrderHistoryData_jcell_SHIPPEDDATEFORMATTED
  end function

  subroutine OrderHistoryData_jsetstatic_SHIPPEDDATEFORMATTED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SHIPPEDDATEFORMATTED = .true.
    OrderHistoryData_jcell_SHIPPEDDATEFORMATTED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_ORDERDATEFORMATTED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_ORDERDATEFORMATTED) then
      OrderHistoryData_jset_ORDERDATEFORMATTED = .true.
      OrderHistoryData_jcell_ORDERDATEFORMATTED = 'ORDERHISTORY_ORDER_DATE_FORMATTED'
    end if
    jresult = OrderHistoryData_jcell_ORDERDATEFORMATTED
  end function

  subroutine OrderHistoryData_jsetstatic_ORDERDATEFORMATTED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_ORDERDATEFORMATTED = .true.
    OrderHistoryData_jcell_ORDERDATEFORMATTED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TRANSDATEFORMATTED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TRANSDATEFORMATTED) then
      OrderHistoryData_jset_TRANSDATEFORMATTED = .true.
      OrderHistoryData_jcell_TRANSDATEFORMATTED = 'ORDERHISTORY_TRANS_DATE_FORMATTED'
    end if
    jresult = OrderHistoryData_jcell_TRANSDATEFORMATTED
  end function

  subroutine OrderHistoryData_jsetstatic_TRANSDATEFORMATTED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TRANSDATEFORMATTED = .true.
    OrderHistoryData_jcell_TRANSDATEFORMATTED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELDATEFORMATTED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELDATEFORMATTED) then
      OrderHistoryData_jset_CANCELDATEFORMATTED = .true.
      OrderHistoryData_jcell_CANCELDATEFORMATTED = 'ORDERHISTORY_CANCEL_DATE_FORMATTED'
    end if
    jresult = OrderHistoryData_jcell_CANCELDATEFORMATTED
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELDATEFORMATTED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELDATEFORMATTED = .true.
    OrderHistoryData_jcell_CANCELDATEFORMATTED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SUBTOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SUBTOTAL) then
      OrderHistoryData_jset_SUBTOTAL = .true.
      OrderHistoryData_jcell_SUBTOTAL = 'ORDERHISTORY_SUB_TOTAL'
    end if
    jresult = OrderHistoryData_jcell_SUBTOTAL
  end function

  subroutine OrderHistoryData_jsetstatic_SUBTOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SUBTOTAL = .true.
    OrderHistoryData_jcell_SUBTOTAL = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SHIPPINGCOST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SHIPPINGCOST) then
      OrderHistoryData_jset_SHIPPINGCOST = .true.
      OrderHistoryData_jcell_SHIPPINGCOST = 'ORDERHISTORY_SHIPPING_COST'
    end if
    jresult = OrderHistoryData_jcell_SHIPPINGCOST
  end function

  subroutine OrderHistoryData_jsetstatic_SHIPPINGCOST(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SHIPPINGCOST = .true.
    OrderHistoryData_jcell_SHIPPINGCOST = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TAX) then
      OrderHistoryData_jset_TAX = .true.
      OrderHistoryData_jcell_TAX = 'ORDERHISTORY_TAX'
    end if
    jresult = OrderHistoryData_jcell_TAX
  end function

  subroutine OrderHistoryData_jsetstatic_TAX(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TAX = .true.
    OrderHistoryData_jcell_TAX = jvalue
  end subroutine

  function OrderHistoryData_jstatic_TOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_TOTAL) then
      OrderHistoryData_jset_TOTAL = .true.
      OrderHistoryData_jcell_TOTAL = 'ORDERHISTORY_TOTAL'
    end if
    jresult = OrderHistoryData_jcell_TOTAL
  end function

  subroutine OrderHistoryData_jsetstatic_TOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_TOTAL = .true.
    OrderHistoryData_jcell_TOTAL = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELINFO() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELINFO) then
      OrderHistoryData_jset_CANCELINFO = .true.
      OrderHistoryData_jcell_CANCELINFO = 'ORDERHISTORY_CANCEL_INFO'
    end if
    jresult = OrderHistoryData_jcell_CANCELINFO
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELINFO(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELINFO = .true.
    OrderHistoryData_jcell_CANCELINFO = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELTYPE) then
      OrderHistoryData_jset_CANCELTYPE = .true.
      OrderHistoryData_jcell_CANCELTYPE = 'ORDERHISTORY_CANCEL_TYPE'
    end if
    jresult = OrderHistoryData_jcell_CANCELTYPE
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELTYPE = .true.
    OrderHistoryData_jcell_CANCELTYPE = jvalue
  end subroutine

  function OrderHistoryData_jstatic_STATUS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_STATUS) then
      OrderHistoryData_jset_STATUS = .true.
      OrderHistoryData_jcell_STATUS = 'ORDERHISTORY_STATUS'
    end if
    jresult = OrderHistoryData_jcell_STATUS
  end function

  subroutine OrderHistoryData_jsetstatic_STATUS(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_STATUS = .true.
    OrderHistoryData_jcell_STATUS = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PREPROCESSINGNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PREPROCESSINGNAME) then
      OrderHistoryData_jset_PREPROCESSINGNAME = .true.
      OrderHistoryData_jcell_PREPROCESSINGNAME = 'PREPROCESSING'
    end if
    jresult = OrderHistoryData_jcell_PREPROCESSINGNAME
  end function

  subroutine OrderHistoryData_jsetstatic_PREPROCESSINGNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PREPROCESSINGNAME = .true.
    OrderHistoryData_jcell_PREPROCESSINGNAME = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PROCESSINGNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PROCESSINGNAME) then
      OrderHistoryData_jset_PROCESSINGNAME = .true.
      OrderHistoryData_jcell_PROCESSINGNAME = 'PROCESSING'
    end if
    jresult = OrderHistoryData_jcell_PROCESSINGNAME
  end function

  subroutine OrderHistoryData_jsetstatic_PROCESSINGNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PROCESSINGNAME = .true.
    OrderHistoryData_jcell_PROCESSINGNAME = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELLEDNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELLEDNAME) then
      OrderHistoryData_jset_CANCELLEDNAME = .true.
      OrderHistoryData_jcell_CANCELLEDNAME = 'CANCELLED'
    end if
    jresult = OrderHistoryData_jcell_CANCELLEDNAME
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELLEDNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELLEDNAME = .true.
    OrderHistoryData_jcell_CANCELLEDNAME = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PARTIALLYSHIPPEDNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PARTIALLYSHIPPEDNAME) then
      OrderHistoryData_jset_PARTIALLYSHIPPEDNAME = .true.
      OrderHistoryData_jcell_PARTIALLYSHIPPEDNAME = 'PARTIALLYSHIPPED'
    end if
    jresult = OrderHistoryData_jcell_PARTIALLYSHIPPEDNAME
  end function

  subroutine OrderHistoryData_jsetstatic_PARTIALLYSHIPPEDNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PARTIALLYSHIPPEDNAME = .true.
    OrderHistoryData_jcell_PARTIALLYSHIPPEDNAME = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SHIPPEDNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SHIPPEDNAME) then
      OrderHistoryData_jset_SHIPPEDNAME = .true.
      OrderHistoryData_jcell_SHIPPEDNAME = 'SHIPPED'
    end if
    jresult = OrderHistoryData_jcell_SHIPPEDNAME
  end function

  subroutine OrderHistoryData_jsetstatic_SHIPPEDNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SHIPPEDNAME = .true.
    OrderHistoryData_jcell_SHIPPEDNAME = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PREPROCESSING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PREPROCESSING) then
      OrderHistoryData_jset_PREPROCESSING = .true.
      OrderHistoryData_jcell_PREPROCESSING = 'Order Preprocessing'
    end if
    jresult = OrderHistoryData_jcell_PREPROCESSING
  end function

  subroutine OrderHistoryData_jsetstatic_PREPROCESSING(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PREPROCESSING = .true.
    OrderHistoryData_jcell_PREPROCESSING = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PROCESSING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PROCESSING) then
      OrderHistoryData_jset_PROCESSING = .true.
      OrderHistoryData_jcell_PROCESSING = 'Order Processing'
    end if
    jresult = OrderHistoryData_jcell_PROCESSING
  end function

  subroutine OrderHistoryData_jsetstatic_PROCESSING(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PROCESSING = .true.
    OrderHistoryData_jcell_PROCESSING = jvalue
  end subroutine

  function OrderHistoryData_jstatic_CANCELLED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_CANCELLED) then
      OrderHistoryData_jset_CANCELLED = .true.
      OrderHistoryData_jcell_CANCELLED = 'Order Cancelled'
    end if
    jresult = OrderHistoryData_jcell_CANCELLED
  end function

  subroutine OrderHistoryData_jsetstatic_CANCELLED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_CANCELLED = .true.
    OrderHistoryData_jcell_CANCELLED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_PARTIALLYSHIPPED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_PARTIALLYSHIPPED) then
      OrderHistoryData_jset_PARTIALLYSHIPPED = .true.
      OrderHistoryData_jcell_PARTIALLYSHIPPED = 'Order Partially Shipped'
    end if
    jresult = OrderHistoryData_jcell_PARTIALLYSHIPPED
  end function

  subroutine OrderHistoryData_jsetstatic_PARTIALLYSHIPPED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_PARTIALLYSHIPPED = .true.
    OrderHistoryData_jcell_PARTIALLYSHIPPED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SHIPPED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SHIPPED) then
      OrderHistoryData_jset_SHIPPED = .true.
      OrderHistoryData_jcell_SHIPPED = 'Order Shipped'
    end if
    jresult = OrderHistoryData_jcell_SHIPPED
  end function

  subroutine OrderHistoryData_jsetstatic_SHIPPED(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SHIPPED = .true.
    OrderHistoryData_jcell_SHIPPED = jvalue
  end subroutine

  function OrderHistoryData_jstatic_SETSTATUS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryData_jset_SETSTATUS) then
      OrderHistoryData_jset_SETSTATUS = .true.
      OrderHistoryData_jcell_SETSTATUS = 'Set Status'
    end if
    jresult = OrderHistoryData_jcell_SETSTATUS
  end function

  subroutine OrderHistoryData_jsetstatic_SETSTATUS(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryData_jset_SETSTATUS = .true.
    OrderHistoryData_jcell_SETSTATUS = jvalue
  end subroutine

  function OrderHistoryData_jnew_0() result(this)
    class(OrderHistoryData), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryData'
  end function
end module OrderHistoryData_m

