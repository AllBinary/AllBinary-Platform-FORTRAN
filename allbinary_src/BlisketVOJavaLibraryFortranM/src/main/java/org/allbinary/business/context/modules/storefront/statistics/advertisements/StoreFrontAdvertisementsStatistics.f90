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
! package org.allbinary.business.context.modules.storefront.statistics.advertisements
module StoreFrontAdvertisementsStatistics_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use StdUtil_m
  use StoreFrontAdvertisementsStatisticsInterface_m
  implicit none

  type, extends(StoreFrontAdvertisementsStatisticsInterface) :: StoreFrontAdvertisementsStatistics
  contains
    procedure :: jm_toHashMap_0 => StoreFrontAdvertisementsStatistics_jm_toHashMap_0
    procedure :: jm_toVector_0 => StoreFrontAdvertisementsStatistics_jm_toVector_0
    procedure :: jm_getKey_0 => StoreFrontAdvertisementsStatistics_jm_getKey_0
  end type


contains

  function StoreFrontAdvertisementsStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontAdvertisementsStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontAdvertisementsStatistics)
      jresult => object
    end select
  end function

  recursive function StoreFrontAdvertisementsStatistics_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(StoreFrontAdvertisementsStatistics), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontAdvertisementsStatistics'
        continue
  end function

  recursive function StoreFrontAdvertisementsStatistics_jm_toHashMap_0(this) result(jresult)
    class(StoreFrontAdvertisementsStatistics), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jresult => j_hashMap
        return
  end function

  recursive function StoreFrontAdvertisementsStatistics_jm_toVector_0(this) result(jresult)
    class(StoreFrontAdvertisementsStatistics), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreFrontAdvertisementsStatistics_jm_getKey_0(this) result(jresult)
    class(StoreFrontAdvertisementsStatistics), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function
end module StoreFrontAdvertisementsStatistics_m

