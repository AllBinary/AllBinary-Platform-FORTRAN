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
module StoreFrontAdvertisementsStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontAdvertisementsStatisticsData
    character(len=:), allocatable :: f_NAME
  end type

  class(StoreFrontAdvertisementsStatisticsData), pointer, save :: StoreFrontAdvertisementsStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontAdvertisementsStatisticsData_jset_instance = .false.

contains

  function StoreFrontAdvertisementsStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontAdvertisementsStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontAdvertisementsStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontAdvertisementsStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontAdvertisementsStatisticsData), pointer :: jresult
    if (.not. StoreFrontAdvertisementsStatisticsData_jset_instance) then
      StoreFrontAdvertisementsStatisticsData_jset_instance = .true.
      StoreFrontAdvertisementsStatisticsData_jcell_instance => StoreFrontAdvertisementsStatisticsData_jnew_0()
    end if
    jresult => StoreFrontAdvertisementsStatisticsData_jcell_instance
  end function

  subroutine StoreFrontAdvertisementsStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontAdvertisementsStatisticsData), target, optional :: jvalue
    StoreFrontAdvertisementsStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontAdvertisementsStatisticsData_jcell_instance => jvalue
    else
      StoreFrontAdvertisementsStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontAdvertisementsStatisticsData_jnew_0() result(this)
    class(StoreFrontAdvertisementsStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontAdvertisementsStatisticsData'
    this%f_NAME = ''
    this%f_NAME = 'STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME'
        continue
  end function

  recursive function StoreFrontAdvertisementsStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontAdvertisementsStatisticsData), pointer :: jresult
        jresult => StoreFrontAdvertisementsStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontAdvertisementsStatisticsData_m

