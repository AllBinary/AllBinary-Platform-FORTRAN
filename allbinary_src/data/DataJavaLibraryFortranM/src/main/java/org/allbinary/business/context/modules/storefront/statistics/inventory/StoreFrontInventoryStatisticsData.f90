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
module StoreFrontInventoryStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontInventoryStatisticsData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_NUMBEROFITEMS
    character(len=:), allocatable :: f_TOTALVALUE
  end type

  class(StoreFrontInventoryStatisticsData), pointer, save :: StoreFrontInventoryStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontInventoryStatisticsData_jset_instance = .false.

contains

  function StoreFrontInventoryStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontInventoryStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontInventoryStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontInventoryStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontInventoryStatisticsData), pointer :: jresult
    if (.not. StoreFrontInventoryStatisticsData_jset_instance) then
      StoreFrontInventoryStatisticsData_jset_instance = .true.
      StoreFrontInventoryStatisticsData_jcell_instance => StoreFrontInventoryStatisticsData_jnew_0()
    end if
    jresult => StoreFrontInventoryStatisticsData_jcell_instance
  end function

  subroutine StoreFrontInventoryStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontInventoryStatisticsData), target, optional :: jvalue
    StoreFrontInventoryStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontInventoryStatisticsData_jcell_instance => jvalue
    else
      StoreFrontInventoryStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontInventoryStatisticsData_jnew_0() result(this)
    class(StoreFrontInventoryStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontInventoryStatisticsData'
    this%f_NAME = ''
    this%f_NUMBEROFITEMS = ''
    this%f_TOTALVALUE = ''
    this%f_NAME = 'STOREFRONT_INVENTORY_STATISTICS_NAME'
    this%f_NUMBEROFITEMS = 'STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS'
    this%f_TOTALVALUE = 'STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE'
        continue
  end function

  recursive function StoreFrontInventoryStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontInventoryStatisticsData), pointer :: jresult
        jresult => StoreFrontInventoryStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontInventoryStatisticsData_m

