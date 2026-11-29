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
  use NotificationManager_m
  use PendingIntent_m
  use Context_m
  use Intent_m
  use AndroidInfoFactory_m
  use ResourceUtil_m
  use LogUtil_m
  use CommonStrings_m
  use Integer_m
  use NotificationBuilder_m
  use NotificationBuilderAPI23_m
  use CommandUriAction_m
  implicit none

  type, extends(JObject) :: NotificationUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(NotificationManager), pointer :: f_notificationManager => null()
    class(NotificationBuilder), pointer :: f_notificationBuilder => null()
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

  recursive function NotificationUtil_jnew_0() result(this)
    class(NotificationUtil), pointer :: this
    integer(4) :: j_SDK_VERSION
    class(AndroidInfoFactory), pointer :: jtemp3
    class(Context), pointer :: jtemp1
    class(ResourceUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'NotificationUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp2 => ResourceUtil_jm_getInstance_0()
    jtemp1 => jtemp2%jm_getContext_0()
    this%f_notificationManager => NotificationManager_jcast(jtemp1%jm_getSystemService_1(Context_jstatic_NOTIFICATION_SERVICE()))
    
        jtemp3 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp3%jm_getVersion_0()
        if ((j_SDK_VERSION > 22)) then
            this%f_notificationBuilder => NotificationBuilderAPI23_jnew_0()
        else
            this%f_notificationBuilder => NotificationBuilder_jstatic_NULL_NOTIFICATION_BUILDER()
        end if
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
    integer(4) :: j_FLAG_IMMUTABLE
    integer(4) :: j_SDK_VERSION
    class(PendingIntent), pointer :: j_pendingIntent
    class(CommonStrings), pointer :: j_commonStrings
    class(ResourceUtil), pointer :: jtemp4
    class(CommandUriAction), pointer :: jtemp5
    class(ResourceUtil), pointer :: jtemp6
    class(AndroidInfoFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => ResourceUtil_jm_getInstance_0()
        j_context => jtemp4%jm_getContext_0()
        jtemp5 => CommandUriAction_jm_getInstance_0()
        j_intent => jtemp5%jm_getIntent_1(j_command)
        jtemp6 => ResourceUtil_jm_getInstance_0()
        j_integer = jtemp6%jm_getResourceId_1(j_resource)
        j_FLAG_IMMUTABLE = shiftl(1, iand(26, 31))
        jtemp7 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp7%jm_getVersion_0()
        j_pendingIntent => PendingIntent_jm_getActivity_4(j_context, 0, j_intent, merge(j_FLAG_IMMUTABLE, 0, (j_SDK_VERSION > 22)))
        if ((.not. associated(this%f_notificationBuilder))) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_EXCEPTION, this, j_commonStrings%f_NOT_IMPLEMENTED)
            return
        end if
        jdiscardRef => this%f_notificationBuilder%jm_build_5(j_context, j_command, j_message, j_integer, j_pendingIntent)
  end subroutine
end module NotificationUtil_m

