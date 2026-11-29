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
! package org.allbinary.business.context.modules.storefront.statistics
module RealTimeStoreFrontStatistics_m
  use JR_m
  use StoreFrontInterface_m
  use StoreFrontAdvertisementsStatistics_m
  use StoreFrontAdvertisementsStatisticsInterface_m
  use StoreFrontInventoryStatistics_m
  use StoreFrontInventoryStatisticsInterface_m
  use StoreFrontOrdersHistoryStatistics_m
  use StoreFrontOrdersHistoryStatisticsInterface_m
  use StoreFrontUsersStatistics_m
  use StoreFrontUsersStatisticsInterface_m
  use StoreFrontStatisticsInterface_m
  implicit none

  type, extends(StoreFrontStatisticsInterface) :: RealTimeStoreFrontStatistics
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: f_storeFrontAdvertisementsStatisticsInterface => null()
    class(StoreFrontUsersStatisticsInterface), pointer :: f_storeFrontUsersStatisticsInterface => null()
    class(StoreFrontInventoryStatisticsInterface), pointer :: f_storeFrontInventoryStatisticsInterface => null()
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: f_storeFrontOrderHistoryStatisticsInterface => null()
  contains
    procedure :: jm_getAdvertisements_0 => RealTimeStoreFrontStatistics_jm_getAdvertisements_0
    procedure :: jm_getUsers_0 => RealTimeStoreFrontStatistics_jm_getUsers_0
    procedure :: jm_getInventory_0 => RealTimeStoreFrontStatistics_jm_getInventory_0
    procedure :: jm_getOrders_0 => RealTimeStoreFrontStatistics_jm_getOrders_0
  end type


contains

  function RealTimeStoreFrontStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RealTimeStoreFrontStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RealTimeStoreFrontStatistics)
      jresult => object
    end select
  end function

  recursive function RealTimeStoreFrontStatistics_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(RealTimeStoreFrontStatistics), pointer :: this
    allocate(this)
    this%jclass = 'RealTimeStoreFrontStatistics'
    
    
    
    
        this%f_storeFrontAdvertisementsStatisticsInterface => StoreFrontAdvertisementsStatisticsInterface_jcast(StoreFrontAdvertisementsStatistics_jnew_1(j_storeFrontInterface))
        this%f_storeFrontUsersStatisticsInterface => StoreFrontUsersStatisticsInterface_jcast(StoreFrontUsersStatistics_jnew_1(j_storeFrontInterface))
        this%f_storeFrontInventoryStatisticsInterface => StoreFrontInventoryStatisticsInterface_jcast(StoreFrontInventoryStatistics_jnew_1(j_storeFrontInterface))
        this%f_storeFrontOrderHistoryStatisticsInterface => StoreFrontOrdersHistoryStatisticsInterface_jcast(StoreFrontOrdersHistoryStatistics_jnew_1(j_storeFrontInterface))
  end function

  recursive function RealTimeStoreFrontStatistics_jm_getAdvertisements_0(this) result(jresult)
    class(RealTimeStoreFrontStatistics), target :: this
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: jresult
        jresult => this%f_storeFrontAdvertisementsStatisticsInterface
        return
  end function

  recursive function RealTimeStoreFrontStatistics_jm_getUsers_0(this) result(jresult)
    class(RealTimeStoreFrontStatistics), target :: this
    class(StoreFrontUsersStatisticsInterface), pointer :: jresult
        jresult => this%f_storeFrontUsersStatisticsInterface
        return
  end function

  recursive function RealTimeStoreFrontStatistics_jm_getInventory_0(this) result(jresult)
    class(RealTimeStoreFrontStatistics), target :: this
    class(StoreFrontInventoryStatisticsInterface), pointer :: jresult
        jresult => this%f_storeFrontInventoryStatisticsInterface
        return
  end function

  recursive function RealTimeStoreFrontStatistics_jm_getOrders_0(this) result(jresult)
    class(RealTimeStoreFrontStatistics), target :: this
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: jresult
        jresult => this%f_storeFrontOrderHistoryStatisticsInterface
        return
  end function
end module RealTimeStoreFrontStatistics_m

