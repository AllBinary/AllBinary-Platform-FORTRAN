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
module StoreFrontStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontStatisticsData
    character(len=:), allocatable :: f_NAME
  end type

  class(StoreFrontStatisticsData), pointer, save :: StoreFrontStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontStatisticsData_jset_instance = .false.

contains

  function StoreFrontStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontStatisticsData), pointer :: jresult
    if (.not. StoreFrontStatisticsData_jset_instance) then
      StoreFrontStatisticsData_jset_instance = .true.
      StoreFrontStatisticsData_jcell_instance => StoreFrontStatisticsData_jnew_0()
    end if
    jresult => StoreFrontStatisticsData_jcell_instance
  end function

  subroutine StoreFrontStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontStatisticsData), target, optional :: jvalue
    StoreFrontStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontStatisticsData_jcell_instance => jvalue
    else
      StoreFrontStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontStatisticsData_jnew_0() result(this)
    class(StoreFrontStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontStatisticsData'
    this%f_NAME = ''
    this%f_NAME = 'STOREFRONT_STATISTICS_NAME'
        continue
  end function

  recursive function StoreFrontStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontStatisticsData), pointer :: jresult
        jresult => StoreFrontStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontStatisticsData_m

