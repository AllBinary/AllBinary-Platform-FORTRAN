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
! package org.allbinary.business.context.modules.storefront.statistics.orders.history
module StoreFrontOrdersHistoryStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontOrdersHistoryStatisticsData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_NUMBEROFORDERS
    character(len=:), allocatable :: f_SUBTOTAL
    character(len=:), allocatable :: f_SHIPPINGCOST
    character(len=:), allocatable :: f_TAXES
    character(len=:), allocatable :: f_TOTAL
  end type

  class(StoreFrontOrdersHistoryStatisticsData), pointer, save :: StoreFrontOrdersHistoryStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontOrdersHistoryStatisticsData_jset_instance = .false.

contains

  function StoreFrontOrdersHistoryStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontOrdersHistoryStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontOrdersHistoryStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: jresult
    if (.not. StoreFrontOrdersHistoryStatisticsData_jset_instance) then
      StoreFrontOrdersHistoryStatisticsData_jset_instance = .true.
      StoreFrontOrdersHistoryStatisticsData_jcell_instance => StoreFrontOrdersHistoryStatisticsData_jnew_0()
    end if
    jresult => StoreFrontOrdersHistoryStatisticsData_jcell_instance
  end function

  subroutine StoreFrontOrdersHistoryStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontOrdersHistoryStatisticsData), target, optional :: jvalue
    StoreFrontOrdersHistoryStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontOrdersHistoryStatisticsData_jcell_instance => jvalue
    else
      StoreFrontOrdersHistoryStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontOrdersHistoryStatisticsData_jnew_0() result(this)
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontOrdersHistoryStatisticsData'
    this%f_NAME = ''
    this%f_NUMBEROFORDERS = ''
    this%f_SUBTOTAL = ''
    this%f_SHIPPINGCOST = ''
    this%f_TAXES = ''
    this%f_TOTAL = ''
    this%f_NAME = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME'
    this%f_NUMBEROFORDERS = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS'
    this%f_SUBTOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL'
    this%f_SHIPPINGCOST = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST'
    this%f_TAXES = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES'
    this%f_TOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL'
        continue
  end function

  recursive function StoreFrontOrdersHistoryStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: jresult
        jresult => StoreFrontOrdersHistoryStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontOrdersHistoryStatisticsData_m

