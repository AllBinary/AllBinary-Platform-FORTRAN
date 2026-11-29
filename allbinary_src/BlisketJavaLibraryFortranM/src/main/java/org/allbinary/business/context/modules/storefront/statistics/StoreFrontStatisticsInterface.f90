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
module StoreFrontStatisticsInterface_m
  use JR_m
  use StoreFrontAdvertisementsStatisticsInterface_m
  use StoreFrontInventoryStatisticsInterface_m
  use StoreFrontOrdersHistoryStatisticsInterface_m
  use StoreFrontUsersStatisticsInterface_m
  implicit none

  type, extends(JObject) :: StoreFrontStatisticsInterface
  contains
    procedure :: jm_getAdvertisements_0 => StoreFrontStatisticsInterface_jm_getAdvertisements_0
    procedure :: jm_getUsers_0 => StoreFrontStatisticsInterface_jm_getUsers_0
    procedure :: jm_getInventory_0 => StoreFrontStatisticsInterface_jm_getInventory_0
    procedure :: jm_getOrders_0 => StoreFrontStatisticsInterface_jm_getOrders_0
  end type


contains

  function StoreFrontStatisticsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontStatisticsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontStatisticsInterface)
      jresult => object
    end select
  end function

  function StoreFrontStatisticsInterface_jnew_0() result(this)
    class(StoreFrontStatisticsInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontStatisticsInterface'
  end function

  recursive function StoreFrontStatisticsInterface_jm_getAdvertisements_0(this) result(jresult)
    class(StoreFrontStatisticsInterface), target :: this
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontStatisticsInterface.getAdvertisements'
  end function

  recursive function StoreFrontStatisticsInterface_jm_getUsers_0(this) result(jresult)
    class(StoreFrontStatisticsInterface), target :: this
    class(StoreFrontUsersStatisticsInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontStatisticsInterface.getUsers'
  end function

  recursive function StoreFrontStatisticsInterface_jm_getInventory_0(this) result(jresult)
    class(StoreFrontStatisticsInterface), target :: this
    class(StoreFrontInventoryStatisticsInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontStatisticsInterface.getInventory'
  end function

  recursive function StoreFrontStatisticsInterface_jm_getOrders_0(this) result(jresult)
    class(StoreFrontStatisticsInterface), target :: this
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontStatisticsInterface.getOrders'
  end function
end module StoreFrontStatisticsInterface_m

