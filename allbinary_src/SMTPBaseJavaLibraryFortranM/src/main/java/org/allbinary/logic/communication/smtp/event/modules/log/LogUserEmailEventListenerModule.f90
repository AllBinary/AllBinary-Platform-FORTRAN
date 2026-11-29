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
! package org.allbinary.logic.communication.smtp.event.modules.log
module LogUserEmailEventListenerModule_m
  use JR_m
  use LogUtil_m
  use EmailEvent_m
  use UserEmailEventListenerInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(UserEmailEventListenerInterface) :: LogUserEmailEventListenerModule
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_onEmailSendRequest_1 => LogUserEmailEventListenerModule_jm_onEmailSendRequest_1
  end type


contains

  function LogUserEmailEventListenerModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogUserEmailEventListenerModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogUserEmailEventListenerModule)
      jresult => object
    end select
  end function

  recursive function LogUserEmailEventListenerModule_jnew_0() result(this)
    class(LogUserEmailEventListenerModule), pointer :: this
    allocate(this)
    this%jclass = 'LogUserEmailEventListenerModule'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine LogUserEmailEventListenerModule_jm_onEmailSendRequest_1(this, j_userEmailInfoEvent)
    class(LogUserEmailEventListenerModule), target :: this
    class(EmailEvent), target, optional :: j_userEmailInfoEvent
    character(len=:), allocatable :: j_message
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N68285 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68285%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_message = (JR_unescape('Logging EmailEvent - Temporary Listener for debugging.\n\n') // j_userEmailInfoEvent%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_message, this, 'onEmailSendRequest')
        end if
        end associate
  end subroutine
end module LogUserEmailEventListenerModule_m

