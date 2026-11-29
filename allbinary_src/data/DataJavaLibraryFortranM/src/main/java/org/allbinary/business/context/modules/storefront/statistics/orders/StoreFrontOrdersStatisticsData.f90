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
! package org.allbinary.business.context.modules.storefront.statistics.orders
module StoreFrontOrdersStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontOrdersStatisticsData
    character(len=:), allocatable :: f_NAME
  end type

  class(StoreFrontOrdersStatisticsData), pointer, save :: StoreFrontOrdersStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontOrdersStatisticsData_jset_instance = .false.

contains

  function StoreFrontOrdersStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontOrdersStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontOrdersStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontOrdersStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontOrdersStatisticsData), pointer :: jresult
    if (.not. StoreFrontOrdersStatisticsData_jset_instance) then
      StoreFrontOrdersStatisticsData_jset_instance = .true.
      StoreFrontOrdersStatisticsData_jcell_instance => StoreFrontOrdersStatisticsData_jnew_0()
    end if
    jresult => StoreFrontOrdersStatisticsData_jcell_instance
  end function

  subroutine StoreFrontOrdersStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontOrdersStatisticsData), target, optional :: jvalue
    StoreFrontOrdersStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontOrdersStatisticsData_jcell_instance => jvalue
    else
      StoreFrontOrdersStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontOrdersStatisticsData_jnew_0() result(this)
    class(StoreFrontOrdersStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontOrdersStatisticsData'
    this%f_NAME = ''
    this%f_NAME = 'STOREFRONT_ORDERS_STATISTICS_NAME'
        continue
  end function

  recursive function StoreFrontOrdersStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontOrdersStatisticsData), pointer :: jresult
        jresult => StoreFrontOrdersStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontOrdersStatisticsData_m

