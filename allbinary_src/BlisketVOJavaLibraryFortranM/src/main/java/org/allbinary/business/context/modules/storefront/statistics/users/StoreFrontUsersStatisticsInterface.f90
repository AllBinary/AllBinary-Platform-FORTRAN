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
module StoreFrontUsersStatisticsInterface_m
  use JR_m
  use TableMappingInterface_m
  use Long_m
  implicit none

  type, extends(TableMappingInterface) :: StoreFrontUsersStatisticsInterface
  contains
    procedure :: jm_getNumberOfUsers_0 => StoreFrontUsersStatisticsInterface_jm_getNumberOfUsers_0
    procedure :: jm_getNumberOfUsersByRole_1 => StoreFrontUsersStatisticsInterface_jm_getNumberOfUsersByRole_1
  end type


contains

  function StoreFrontUsersStatisticsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontUsersStatisticsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontUsersStatisticsInterface)
      jresult => object
    end select
  end function

  function StoreFrontUsersStatisticsInterface_jnew_0() result(this)
    class(StoreFrontUsersStatisticsInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontUsersStatisticsInterface'
  end function

  recursive function StoreFrontUsersStatisticsInterface_jm_getNumberOfUsers_0(this) result(jresult)
    class(StoreFrontUsersStatisticsInterface), target :: this
    integer(8) :: jresult
    error stop 'AbstractMethodError: StoreFrontUsersStatisticsInterface.getNumberOfUsers'
  end function

  recursive function StoreFrontUsersStatisticsInterface_jm_getNumberOfUsersByRole_1(this, j_role) result(jresult)
    class(StoreFrontUsersStatisticsInterface), target :: this
    character(len=*), intent(in) :: j_role
    integer(8) :: jresult
    error stop 'AbstractMethodError: StoreFrontUsersStatisticsInterface.getNumberOfUsersByRole'
  end function
end module StoreFrontUsersStatisticsInterface_m

