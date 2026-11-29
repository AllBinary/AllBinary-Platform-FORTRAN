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
module StoreFrontOrdersHistoryStatisticsInterface_m
  use JR_m
  use Money_m
  use TableMappingInterface_m
  use Long_m
  implicit none

  type, extends(TableMappingInterface) :: StoreFrontOrdersHistoryStatisticsInterface
  contains
    procedure :: jm_getNumberOfOrders_0 => StoreFrontOrdersHistoryStatisticsInterface_jm_getNumbe_ea77ce40
    procedure :: jm_getSubTotal_0 => StoreFrontOrdersHistoryStatisticsInterface_jm_getSubTotal_0
    procedure :: jm_getShippingCost_0 => StoreFrontOrdersHistoryStatisticsInterface_jm_getShippingCost_0
    procedure :: jm_getTaxes_0 => StoreFrontOrdersHistoryStatisticsInterface_jm_getTaxes_0
    procedure :: jm_getTotal_0 => StoreFrontOrdersHistoryStatisticsInterface_jm_getTotal_0
  end type


contains

  function StoreFrontOrdersHistoryStatisticsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontOrdersHistoryStatisticsInterface)
      jresult => object
    end select
  end function

  function StoreFrontOrdersHistoryStatisticsInterface_jnew_0() result(this)
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontOrdersHistoryStatisticsInterface'
  end function

  recursive function StoreFrontOrdersHistoryStatisticsInterface_jm_getNumbe_ea77ce40(this) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsInterface), target :: this
    integer(8) :: jresult
    error stop 'AbstractMethodError: StoreFrontOrdersHistoryStatisticsInterface.getNumberOfOrders'
  end function

  recursive function StoreFrontOrdersHistoryStatisticsInterface_jm_getSubTotal_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontOrdersHistoryStatisticsInterface.getSubTotal'
  end function

  recursive function StoreFrontOrdersHistoryStatisticsInterface_jm_getShippingCost_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontOrdersHistoryStatisticsInterface.getShippingCost'
  end function

  recursive function StoreFrontOrdersHistoryStatisticsInterface_jm_getTaxes_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontOrdersHistoryStatisticsInterface.getTaxes'
  end function

  recursive function StoreFrontOrdersHistoryStatisticsInterface_jm_getTotal_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontOrdersHistoryStatisticsInterface.getTotal'
  end function
end module StoreFrontOrdersHistoryStatisticsInterface_m

