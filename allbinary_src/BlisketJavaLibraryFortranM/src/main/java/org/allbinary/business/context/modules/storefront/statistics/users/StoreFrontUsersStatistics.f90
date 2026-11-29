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
module StoreFrontUsersStatistics_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use UserInterface_m
  use UserRole_m
  use UserEntityFactory_m
  use UserEntityInterface_m
  use StdUtil_m
  use Long_m
  use StoreFrontUsersStatisticsInterface_m
  use StoreFrontUsersStatisticsData_m
  use Long_m
  implicit none

  type, extends(StoreFrontUsersStatisticsInterface) :: StoreFrontUsersStatistics
    integer(8) :: f_totalNumberOfUsers = 0_8
    class(HashMap), pointer :: f_totalUsersByRoleHashMap => null()
  contains
    procedure :: jm_getNewTotal_1 => StoreFrontUsersStatistics_jm_getNewTotal_1
    procedure :: jm_getNumberOfUsers_0 => StoreFrontUsersStatistics_jm_getNumberOfUsers_0
    procedure :: jm_getNumberOfUsersByRole_1 => StoreFrontUsersStatistics_jm_getNumberOfUsersByRole_1
    procedure :: jm_toHashMap_0 => StoreFrontUsersStatistics_jm_toHashMap_0
    procedure :: jm_toVector_0 => StoreFrontUsersStatistics_jm_toVector_0
    procedure :: jm_getKey_0 => StoreFrontUsersStatistics_jm_getKey_0
  end type


contains

  function StoreFrontUsersStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontUsersStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontUsersStatistics)
      jresult => object
    end select
  end function

  recursive function StoreFrontUsersStatistics_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(StoreFrontUsersStatistics), pointer :: this
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(BasicArrayList), pointer :: j_userVector
    integer(4) :: j_size
    class(UserInterface), pointer :: j_userInterface
    class(UserRole), pointer :: j_nextUserRole
    integer(8) :: j_currentNumberOfUsersForRole
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontUsersStatistics'
    
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_totalUsersByRoleHashMap => jtemp1%jm_createHashMap_0()
        j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
        j_userVector => j_userEntityInterface%jm_getCustomers_0()
        this%f_totalNumberOfUsers = j_userVector%jm_size_0()
        j_size = j_userVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userInterface => UserInterface_jcast(j_userVector%jm_get_1(j_index))
            j_nextUserRole => j_userInterface%jm_getRole_0()
            j_currentNumberOfUsersForRole = this%jm_getNewTotal_1(j_nextUserRole)
            jdiscardRef => this%f_totalUsersByRoleHashMap%jm_put_2(j_nextUserRole, j_currentNumberOfUsersForRole)
            j_index = j_index + 1
        end do
  end function

  recursive function StoreFrontUsersStatistics_jm_getNewTotal_1(this, j_userRole) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    class(UserRole), target, optional :: j_userRole
    integer(8) :: jresult
    integer(8) :: j_numberOfUsersForRoleLong
        j_numberOfUsersForRoleLong = this%f_totalUsersByRoleHashMap%jm_get_1(j_userRole)
        if (.false.) then
            j_numberOfUsersForRoleLong = 0
        end if
        jresult = (int(j_numberOfUsersForRoleLong, 8) + 1_8)
        return
  end function

  recursive function StoreFrontUsersStatistics_jm_getNumberOfUsers_0(this) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_totalNumberOfUsers
        return
  end function

  recursive function StoreFrontUsersStatistics_jm_getNumberOfUsersByRole_1(this, j_role) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    character(len=*), intent(in) :: j_role
    integer(8) :: jresult
    integer(8) :: j_totalForRole
        j_totalForRole = this%f_totalUsersByRoleHashMap%jm_get_1(j_role)
        jresult = j_totalForRole
        return
  end function

  recursive function StoreFrontUsersStatistics_jm_toHashMap_0(this) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_setOfUserRoles
    class(UserRole), pointer :: j_nextUserRole
    type(JRef), allocatable :: j_userRoleArray(:)
    integer(4) :: j_size
    integer(8) :: j_totalForRole
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp2
    class(StoreFrontUsersStatisticsData), pointer :: jtemp3
    integer(8) :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp2%jm_createHashMap_0()
        jtemp3 => StoreFrontUsersStatisticsData_jm_getInstance_0()
        jtemp4 = this%jm_getNumberOfUsers_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp3%f_NUMBEROFUSERS, JR_toString(jtemp4))
        j_setOfUserRoles => this%f_totalUsersByRoleHashMap%jm_keySet_0()
        continue
        j_userRoleArray = j_setOfUserRoles%jm_toArray_0()
        j_size = size(j_userRoleArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_nextUserRole => UserRole_jcast(j_userRoleArray((j_index) + 1)%v)
            j_totalForRole = this%f_totalUsersByRoleHashMap%jm_get_1(j_nextUserRole)
            jdiscardRef => j_hashMap%jm_put_2(j_nextUserRole%jm_toString_0(), JR_toString(j_totalForRole))
            j_index = j_index + 1
        end do
        jresult => j_hashMap
        return
  end function

  recursive function StoreFrontUsersStatistics_jm_toVector_0(this) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreFrontUsersStatistics_jm_getKey_0(this) result(jresult)
    class(StoreFrontUsersStatistics), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function
end module StoreFrontUsersStatistics_m

