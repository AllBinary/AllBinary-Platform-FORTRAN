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
module UserEmailEventConfigurationInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserEmailEventConfigurationInterface
  contains
    procedure :: jm_getName_0 => UserEmailEventConfigurationInterface_jm_getName_0
    procedure :: jm_setName_1 => UserEmailEventConfigurationInterface_jm_setName_1
    procedure :: jm_getEventListenerClassPath_0 => UserEmailEventConfigurationInterface_jm_getEventListen_f546180d
    procedure :: jm_setEventListenerClassPath_1 => UserEmailEventConfigurationInterface_jm_setEventListen_a512e11a
    procedure :: jm_log_0 => UserEmailEventConfigurationInterface_jm_log_0
  end type


contains

  function UserEmailEventConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventConfigurationInterface)
      jresult => object
    end select
  end function

  function UserEmailEventConfigurationInterface_jnew_0() result(this)
    class(UserEmailEventConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventConfigurationInterface'
  end function

  recursive function UserEmailEventConfigurationInterface_jm_getName_0(this) result(jresult)
    class(UserEmailEventConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserEmailEventConfigurationInterface.getName'
  end function

  recursive subroutine UserEmailEventConfigurationInterface_jm_setName_1(this, j_name)
    class(UserEmailEventConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: UserEmailEventConfigurationInterface.setName'
  end subroutine

  recursive function UserEmailEventConfigurationInterface_jm_getEventListen_f546180d(this) result(jresult)
    class(UserEmailEventConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserEmailEventConfigurationInterface.getEventListenerClassPath'
  end function

  recursive subroutine UserEmailEventConfigurationInterface_jm_setEventListen_a512e11a(this, j_eventListenerClassPath)
    class(UserEmailEventConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_eventListenerClassPath
    error stop 'AbstractMethodError: UserEmailEventConfigurationInterface.setEventListenerClassPath'
  end subroutine

  recursive function UserEmailEventConfigurationInterface_jm_log_0(this) result(jresult)
    class(UserEmailEventConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserEmailEventConfigurationInterface.log'
  end function
end module UserEmailEventConfigurationInterface_m

