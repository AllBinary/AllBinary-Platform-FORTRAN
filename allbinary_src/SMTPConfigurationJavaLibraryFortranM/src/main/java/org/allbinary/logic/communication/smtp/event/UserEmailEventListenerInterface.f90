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
! package org.allbinary.logic.communication.smtp.event
module UserEmailEventListenerInterface_m
  use JR_m
  use EventListener_m
  use EmailEvent_m
  implicit none

  type, extends(JObject) :: UserEmailEventListenerInterface
  contains
    procedure :: jm_onEmailSendRequest_1 => UserEmailEventListenerInterface_jm_onEmailSendRequest_1
  end type


contains

  function UserEmailEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventListenerInterface)
      jresult => object
    end select
  end function

  function UserEmailEventListenerInterface_jnew_0() result(this)
    class(UserEmailEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventListenerInterface'
  end function

  recursive subroutine UserEmailEventListenerInterface_jm_onEmailSendRequest_1(this, j_userEmailInfoEvent)
    class(UserEmailEventListenerInterface), target :: this
    class(EmailEvent), target, optional :: j_userEmailInfoEvent
    error stop 'AbstractMethodError: UserEmailEventListenerInterface.onEmailSendRequest'
  end subroutine
end module UserEmailEventListenerInterface_m

