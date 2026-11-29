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
! package org.allbinary.business.context.modules.storefront.statistics.inventory
module StoreFrontInventoryStatisticsInterface_m
  use JR_m
  use Money_m
  use TableMappingInterface_m
  use Long_m
  implicit none

  type, extends(TableMappingInterface) :: StoreFrontInventoryStatisticsInterface
  contains
    procedure :: jm_getNumber_0 => StoreFrontInventoryStatisticsInterface_jm_getNumber_0
    procedure :: jm_getTotal_0 => StoreFrontInventoryStatisticsInterface_jm_getTotal_0
  end type


contains

  function StoreFrontInventoryStatisticsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontInventoryStatisticsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontInventoryStatisticsInterface)
      jresult => object
    end select
  end function

  function StoreFrontInventoryStatisticsInterface_jnew_0() result(this)
    class(StoreFrontInventoryStatisticsInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontInventoryStatisticsInterface'
  end function

  recursive function StoreFrontInventoryStatisticsInterface_jm_getNumber_0(this) result(jresult)
    class(StoreFrontInventoryStatisticsInterface), target :: this
    integer(8) :: jresult
    error stop 'AbstractMethodError: StoreFrontInventoryStatisticsInterface.getNumber'
  end function

  recursive function StoreFrontInventoryStatisticsInterface_jm_getTotal_0(this) result(jresult)
    class(StoreFrontInventoryStatisticsInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontInventoryStatisticsInterface.getTotal'
  end function
end module StoreFrontInventoryStatisticsInterface_m

