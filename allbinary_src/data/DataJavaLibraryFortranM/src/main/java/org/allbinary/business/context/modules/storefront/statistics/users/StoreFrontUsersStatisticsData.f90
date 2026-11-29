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
! package org.allbinary.business.context.modules.storefront.statistics.users
module StoreFrontUsersStatisticsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontUsersStatisticsData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_NUMBEROFUSERS
  end type

  class(StoreFrontUsersStatisticsData), pointer, save :: StoreFrontUsersStatisticsData_jcell_instance => null()
  logical, save :: StoreFrontUsersStatisticsData_jset_instance = .false.

contains

  function StoreFrontUsersStatisticsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontUsersStatisticsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontUsersStatisticsData)
      jresult => object
    end select
  end function

  function StoreFrontUsersStatisticsData_jstatic_instance() result(jresult)
    class(StoreFrontUsersStatisticsData), pointer :: jresult
    if (.not. StoreFrontUsersStatisticsData_jset_instance) then
      StoreFrontUsersStatisticsData_jset_instance = .true.
      StoreFrontUsersStatisticsData_jcell_instance => StoreFrontUsersStatisticsData_jnew_0()
    end if
    jresult => StoreFrontUsersStatisticsData_jcell_instance
  end function

  subroutine StoreFrontUsersStatisticsData_jsetstatic_instance(jvalue)
    class(StoreFrontUsersStatisticsData), target, optional :: jvalue
    StoreFrontUsersStatisticsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontUsersStatisticsData_jcell_instance => jvalue
    else
      StoreFrontUsersStatisticsData_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontUsersStatisticsData_jnew_0() result(this)
    class(StoreFrontUsersStatisticsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontUsersStatisticsData'
    this%f_NAME = ''
    this%f_NUMBEROFUSERS = ''
    this%f_NAME = 'STOREFRONT_USERS_STATISTICS_NAME'
    this%f_NUMBEROFUSERS = 'STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS'
        continue
  end function

  recursive function StoreFrontUsersStatisticsData_jm_getInstance_0() result(jresult)
    class(StoreFrontUsersStatisticsData), pointer :: jresult
        jresult => StoreFrontUsersStatisticsData_jstatic_instance()
        return
  end function
end module StoreFrontUsersStatisticsData_m

