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
! package org.allbinary.logic.communication.smtp.configuration.user
module UserEmailConfigurationInterface_m
  use JR_m
  use UserEmailEventsConfigurationInterface_m
  implicit none

  type, extends(JObject) :: UserEmailConfigurationInterface
  contains
    procedure :: jm_getUserEmailEventsConfigurationInterface_0 => UserEmailConfigurationInterface_jm_getUserEmailEventsC_395aa0f9
    procedure :: jm_setUserEmailEventsConfigurationInterface_1 => UserEmailConfigurationInterface_jm_setUserEmailEventsC_92191e6e
  end type


contains

  function UserEmailConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailConfigurationInterface)
      jresult => object
    end select
  end function

  function UserEmailConfigurationInterface_jnew_0() result(this)
    class(UserEmailConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailConfigurationInterface'
  end function

  recursive function UserEmailConfigurationInterface_jm_getUserEmailEventsC_395aa0f9(this) result(jresult)
    class(UserEmailConfigurationInterface), target :: this
    class(UserEmailEventsConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: UserEmailConfigurationInterface.getUserEmailEventsConfigurationInterface'
  end function

  recursive subroutine UserEmailConfigurationInterface_jm_setUserEmailEventsC_92191e6e(this, j_emailEventsConfigurationInterface)
    class(UserEmailConfigurationInterface), target :: this
    class(UserEmailEventsConfigurationInterface), target, optional :: j_emailEventsConfigurationInterface
    error stop 'AbstractMethodError: UserEmailConfigurationInterface.setUserEmailEventsConfigurationInterface'
  end subroutine
end module UserEmailConfigurationInterface_m

