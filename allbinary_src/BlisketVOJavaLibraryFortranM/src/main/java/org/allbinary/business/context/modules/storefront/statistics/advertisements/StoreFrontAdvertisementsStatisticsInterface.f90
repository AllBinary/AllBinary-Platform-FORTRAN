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
module StoreFrontAdvertisementsStatisticsInterface_m
  use JR_m
  use TableMappingInterface_m
  implicit none

  type, extends(TableMappingInterface) :: StoreFrontAdvertisementsStatisticsInterface
  end type


contains

  function StoreFrontAdvertisementsStatisticsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontAdvertisementsStatisticsInterface)
      jresult => object
    end select
  end function

  function StoreFrontAdvertisementsStatisticsInterface_jnew_0() result(this)
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontAdvertisementsStatisticsInterface'
  end function
end module StoreFrontAdvertisementsStatisticsInterface_m

