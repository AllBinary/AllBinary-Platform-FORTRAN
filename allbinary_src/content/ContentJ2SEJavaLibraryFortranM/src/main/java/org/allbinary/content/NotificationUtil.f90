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
! package org.allbinary.content
module NotificationUtil_m
  use JR_m
  use Command_m
  use ResourceUtil_m
  use TsUtil_m
  use System_m
  use Integer_m
  use Context_m
  use NotificationManager_m
  use CommandUriAction_m
  use Intent_m
  use Notification_m
  use PendingIntent_m
  implicit none

  type, extends(JObject) :: NotificationUtil
    class(NotificationManager), pointer :: f_notificationManager => null()
  contains
    procedure :: jm_notify_3 => NotificationUtil_jm_notify_3
  end type

  class(NotificationUtil), pointer, save :: NotificationUtil_jcell_SINGLETON => null()
  logical, save :: NotificationUtil_jset_SINGLETON = .false.

contains

  function NotificationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NotificationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NotificationUtil)
      jresult => object
    end select
  end function

  function NotificationUtil_jstatic_SINGLETON() result(jresult)
    class(NotificationUtil), pointer :: jresult
    if (.not. NotificationUtil_jset_SINGLETON) then
      NotificationUtil_jset_SINGLETON = .true.
      NotificationUtil_jcell_SINGLETON => NotificationUtil_jnew_0()
    end if
    jresult => NotificationUtil_jcell_SINGLETON
  end function

  subroutine NotificationUtil_jsetstatic_SINGLETON(jvalue)
    class(NotificationUtil), target, optional :: jvalue
    NotificationUtil_jset_SINGLETON = .true.
    if (present(jvalue)) then
      NotificationUtil_jcell_SINGLETON => jvalue
    else
      NotificationUtil_jcell_SINGLETON => null()
    end if
  end subroutine

  function NotificationUtil_jnew_0() result(this)
    class(NotificationUtil), pointer :: this
    class(Context), pointer :: jtemp1
    class(ResourceUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'NotificationUtil'
    jtemp2 => ResourceUtil_jm_getInstance_0()
    jtemp1 => jtemp2%jm_getContext_0()
    this%f_notificationManager => NotificationManager_jcast(jtemp1%jm_getSystemService_1(Context_jstatic_NOTIFICATION_SERVICE()))
  end function

  recursive function NotificationUtil_jm_getInstance_0() result(jresult)
    class(NotificationUtil), pointer :: jresult
        jresult => NotificationUtil_jstatic_SINGLETON()
        return
  end function

  recursive subroutine NotificationUtil_jm_notify_3(this, j_command, j_resource, j_message)
    class(NotificationUtil), target :: this
    class(Command), target, optional :: j_command
    character(len=*), intent(in) :: j_resource
    character(len=*), intent(in) :: j_message
    class(Context), pointer :: j_context
    class(Intent), pointer :: j_intent
    integer(4) :: j_integer
    class(Notification), pointer :: j_notification
    class(PendingIntent), pointer :: j_pendingIntent
    class(ResourceUtil), pointer :: jtemp3
    class(CommandUriAction), pointer :: jtemp4
    class(ResourceUtil), pointer :: jtemp5
    class(TsUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => ResourceUtil_jm_getInstance_0()
        j_context => jtemp3%jm_getContext_0()
        jtemp4 => CommandUriAction_jm_getInstance_0()
        j_intent => jtemp4%jm_getIntent_1(j_command)
        jtemp5 => ResourceUtil_jm_getInstance_0()
        j_integer = jtemp5%jm_getResourceId_1(j_resource)
        j_notification => Notification_jnew_3(int(j_integer, 4), j_message, JR_currentTimeMillis())
        j_pendingIntent => PendingIntent_jm_getActivity_4(j_context, 0, j_intent, 0)
        call j_notification%jm_setLatestEventInfo_4(j_context, j_command%jm_getLabel_0(), j_message, j_pendingIntent)
        jtemp6 => TsUtil_jm_getInstance_0()
        call this%f_notificationManager%jm_notify_2(jtemp6%jm_hashCode_1(j_command), j_notification)
  end subroutine
end module NotificationUtil_m

