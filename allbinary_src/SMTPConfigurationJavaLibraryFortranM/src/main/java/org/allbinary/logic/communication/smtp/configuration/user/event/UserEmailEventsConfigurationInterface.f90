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
! package org.allbinary.logic.communication.smtp.configuration.user.event
module UserEmailEventsConfigurationInterface_m
  use JR_m
  use HashMap_m
  use UserInterface_m
  use UserEmailEventListenerInterface_m
  use UserEmailEventNameData_m
  use AbeClientInformationInterface_m
  use UserEmailEventConfigurationInterface_m
  implicit none

  type, extends(JObject) :: UserEmailEventsConfigurationInterface
  contains
    procedure :: jm_getEventConfigurationHashMap_0 => UserEmailEventsConfigurationInterface_jm_getEventConfi_2bf6b277
    procedure :: jm_addUserEmailEventConfiguration_1 => UserEmailEventsConfigurationInterface_jm_addUserEmailE_2ed6b4e8
    procedure :: jm_getEventListener_3 => UserEmailEventsConfigurationInterface_jm_getEventListener_3
  end type


contains

  function UserEmailEventsConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventsConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventsConfigurationInterface)
      jresult => object
    end select
  end function

  function UserEmailEventsConfigurationInterface_jnew_0() result(this)
    class(UserEmailEventsConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventsConfigurationInterface'
  end function

  recursive function UserEmailEventsConfigurationInterface_jm_getEventConfi_2bf6b277(this) result(jresult)
    class(UserEmailEventsConfigurationInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: UserEmailEventsConfigurationInterface.getEventConfigurationHashMap'
  end function

  recursive subroutine UserEmailEventsConfigurationInterface_jm_addUserEmailE_2ed6b4e8(this, j_userEmailEventConfigurationInterface)
    class(UserEmailEventsConfigurationInterface), target :: this
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
    error stop 'AbstractMethodError: UserEmailEventsConfigurationInterface.addUserEmailEventConfiguration'
  end subroutine

  recursive function UserEmailEventsConfigurationInterface_jm_getEventListener_3(this, j_abeClientInformation, j_userEmailEventNameData, j_userInterface) result(jresult)
    class(UserEmailEventsConfigurationInterface), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(UserInterface), target, optional :: j_userInterface
    class(UserEmailEventListenerInterface), pointer :: jresult
    error stop 'AbstractMethodError: UserEmailEventsConfigurationInterface.getEventListener'
  end function
end module UserEmailEventsConfigurationInterface_m

