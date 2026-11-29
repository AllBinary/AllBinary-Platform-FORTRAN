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
! package org.allbinary.business.user.modules.configuration
module UserConfigurationInterface_m
  use JR_m
  use TimeCreated_m
  use TimeLastModified_m
  use UserEmailConfigurationInterface_m
  implicit none

  type, extends(JObject) :: UserConfigurationInterface
  contains
    procedure :: jm_getUserEmailConfigurationInterface_0 => UserConfigurationInterface_jm_getUserEmailConfiguratio_8a9427ba
    procedure :: jm_setUserEmailConfigurationInterface_1 => UserConfigurationInterface_jm_setUserEmailConfiguratio_fd8acc2f
    procedure :: jm_getTimeCreated_0 => UserConfigurationInterface_jm_getTimeCreated_0
    procedure :: jm_getTimeLastModified_0 => UserConfigurationInterface_jm_getTimeLastModified_0
    procedure :: jm_setTimeCreated_1 => UserConfigurationInterface_jm_setTimeCreated_1
    procedure :: jm_setTimeLastModified_1 => UserConfigurationInterface_jm_setTimeLastModified_1
  end type


contains

  function UserConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfigurationInterface)
      jresult => object
    end select
  end function

  function UserConfigurationInterface_jnew_0() result(this)
    class(UserConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserConfigurationInterface'
  end function

  recursive function UserConfigurationInterface_jm_getUserEmailConfiguratio_8a9427ba(this) result(jresult)
    class(UserConfigurationInterface), target :: this
    class(UserEmailConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: UserConfigurationInterface.getUserEmailConfigurationInterface'
  end function

  recursive subroutine UserConfigurationInterface_jm_setUserEmailConfiguratio_fd8acc2f(this, j_userEmailConfigurationInterface)
    class(UserConfigurationInterface), target :: this
    class(UserEmailConfigurationInterface), target, optional :: j_userEmailConfigurationInterface
    error stop 'AbstractMethodError: UserConfigurationInterface.setUserEmailConfigurationInterface'
  end subroutine

  recursive function UserConfigurationInterface_jm_getTimeCreated_0(this) result(jresult)
    class(UserConfigurationInterface), target :: this
    class(TimeCreated), pointer :: jresult
    error stop 'AbstractMethodError: UserConfigurationInterface.getTimeCreated'
  end function

  recursive function UserConfigurationInterface_jm_getTimeLastModified_0(this) result(jresult)
    class(UserConfigurationInterface), target :: this
    class(TimeLastModified), pointer :: jresult
    error stop 'AbstractMethodError: UserConfigurationInterface.getTimeLastModified'
  end function

  recursive subroutine UserConfigurationInterface_jm_setTimeCreated_1(this, j_timeCreated)
    class(UserConfigurationInterface), target :: this
    class(TimeCreated), target, optional :: j_timeCreated
    error stop 'AbstractMethodError: UserConfigurationInterface.setTimeCreated'
  end subroutine

  recursive subroutine UserConfigurationInterface_jm_setTimeLastModified_1(this, j_timeLastModified)
    class(UserConfigurationInterface), target :: this
    class(TimeLastModified), target, optional :: j_timeLastModified
    error stop 'AbstractMethodError: UserConfigurationInterface.setTimeLastModified'
  end subroutine
end module UserConfigurationInterface_m

