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
! package org.allbinary.logic.communication.smtp.event.modules.event.user
module UserEmailEventListenerModule_m
  use JR_m
  use UserInterface_m
  use LogUtil_m
  use BasicEmail_m
  use EmailInterface_m
  use EmailEvent_m
  use UserEmailEventListenerInterface_m
  use EmailQueueFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailQueueInterface_m
  implicit none

  type, extends(UserEmailEventListenerInterface) :: UserEmailEventListenerModule
    class(LogUtil), pointer :: f_logUtil => null()
    class(UserInterface), pointer :: f_userInterface => null()
  contains
    procedure :: jm_onEmailSendFailure_1 => UserEmailEventListenerModule_jm_onEmailSendFailure_1
    procedure :: jm_onEmailSendRequest_1 => UserEmailEventListenerModule_jm_onEmailSendRequest_1
  end type


contains

  function UserEmailEventListenerModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventListenerModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventListenerModule)
      jresult => object
    end select
  end function

  recursive function UserEmailEventListenerModule_jnew_1(j_userInterface) result(this)
    class(UserInterface), target, optional :: j_userInterface
    class(UserEmailEventListenerModule), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventListenerModule'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_userInterface => j_userInterface
  end function

  recursive subroutine UserEmailEventListenerModule_jm_onEmailSendFailure_1(this, j_emailEvent)
    class(UserEmailEventListenerModule), target :: this
    class(EmailEvent), target, optional :: j_emailEvent
    character(len=:), allocatable :: j_to
    class(BasicEmail), pointer :: j_email
    class(EmailQueueInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_to = this%f_userInterface%jm_getSecondaryEmail_0()
        j_email => BasicEmail_jnew_2(j_emailEvent%jm_getEmailInfo_0(), j_to)
        jtemp1 => EmailQueueFactory_jm_getInstance_0()
        jdiscardBoolean = jtemp1%jm_offer_1(EmailInterface_jcast(j_email%jm_getEmail_0()))
  end subroutine

  recursive subroutine UserEmailEventListenerModule_jm_onEmailSendRequest_1(this, j_userEmailInfoEvent)
    class(UserEmailEventListenerModule), target :: this
    class(EmailEvent), target, optional :: j_userEmailInfoEvent
    character(len=:), allocatable :: j_to
    class(BasicEmail), pointer :: j_email
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(EmailQueueInterface), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N69878 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69878%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Add Email To Que For Sending: ' // j_userEmailInfoEvent%jm_toString_0()), this, 'onEmailSendRequest')
        end if
        end associate
        j_to = this%f_userInterface%jm_getMainEmail_0()
        j_email => BasicEmail_jnew_2(j_userEmailInfoEvent%jm_getEmailInfo_0(), j_to)
        jtemp3 => EmailQueueFactory_jm_getInstance_0()
        jdiscardBoolean = jtemp3%jm_offer_1(EmailInterface_jcast(j_email%jm_getEmail_0()))
  end subroutine
end module UserEmailEventListenerModule_m

