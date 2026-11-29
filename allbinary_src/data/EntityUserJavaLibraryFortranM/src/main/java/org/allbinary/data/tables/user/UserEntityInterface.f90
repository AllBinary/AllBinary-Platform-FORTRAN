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
! package org.allbinary.data.tables.user
module UserEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use UserInterface_m
  use UserRole_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: UserEntityInterface
  contains
    procedure :: jm_getAdministrators_0 => UserEntityInterface_jm_getAdministrators_0
    procedure :: jm_getStoreManagers_1 => UserEntityInterface_jm_getStoreManagers_1
    procedure :: jm_getCustomers_0 => UserEntityInterface_jm_getCustomers_0
    procedure :: jm_getUsersWithRole_1 => UserEntityInterface_jm_getUsersWithRole_1
    procedure :: jm_getUsers_1 => UserEntityInterface_jm_getUsers_1
    procedure :: jm_getUser_1 => UserEntityInterface_jm_getUser_1
    procedure :: jm_login_2 => UserEntityInterface_jm_login_2
    procedure :: jm_deleteWhere_2 => UserEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => UserEntityInterface_jm_insert_1
    procedure :: jm_update_2 => UserEntityInterface_jm_update_2
  end type


contains

  function UserEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEntityInterface)
      jresult => object
    end select
  end function

  function UserEntityInterface_jnew_0() result(this)
    class(UserEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserEntityInterface'
  end function

  recursive function UserEntityInterface_jm_getAdministrators_0(this) result(jresult)
    class(UserEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getAdministrators'
  end function

  recursive function UserEntityInterface_jm_getStoreManagers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getStoreManagers'
  end function

  recursive function UserEntityInterface_jm_getCustomers_0(this) result(jresult)
    class(UserEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getCustomers'
  end function

  recursive function UserEntityInterface_jm_getUsersWithRole_1(this, j_userRole) result(jresult)
    class(UserEntityInterface), target :: this
    class(UserRole), target, optional :: j_userRole
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getUsersWithRole'
  end function

  recursive function UserEntityInterface_jm_getUsers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getUsers'
  end function

  recursive function UserEntityInterface_jm_getUser_1(this, j_userName) result(jresult)
    class(UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(UserInterface), pointer :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.getUser'
  end function

  recursive function UserEntityInterface_jm_login_2(this, j_userName, j_password) result(jresult)
    class(UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserEntityInterface.login'
  end function

  recursive subroutine UserEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserEntityInterface.deleteWhere'
  end subroutine

  recursive subroutine UserEntityInterface_jm_insert_1(this, j_values)
    class(UserEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: UserEntityInterface.insert'
  end subroutine

  recursive subroutine UserEntityInterface_jm_update_2(this, j_userName, j_updatedValues)
    class(UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: UserEntityInterface.update'
  end subroutine
end module UserEntityInterface_m

