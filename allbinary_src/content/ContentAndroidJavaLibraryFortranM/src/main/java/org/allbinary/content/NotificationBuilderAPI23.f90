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
module NotificationBuilderAPI23_m
  use JR_m
  use Command_m
  use Notification_m
  use Builder_m
  use PendingIntent_m
  use Context_m
  use Parcelable_m
  use System_m
  use Integer_m
  use NotificationBuilder_m
  implicit none

  type, extends(NotificationBuilder) :: NotificationBuilderAPI23
  contains
    procedure :: jm_build_5 => NotificationBuilderAPI23_jm_build_5
  end type


contains

  function NotificationBuilderAPI23_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NotificationBuilderAPI23), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NotificationBuilderAPI23)
      jresult => object
    end select
  end function

  function NotificationBuilderAPI23_jnew_0() result(this)
    class(NotificationBuilderAPI23), pointer :: this
    allocate(this)
    this%jclass = 'NotificationBuilderAPI23'
  end function

  recursive function NotificationBuilderAPI23_jm_build_5(this, j_context, j_command, j_message, j_integer, j_pendingIntent) result(jresult)
    class(NotificationBuilderAPI23), target :: this
    class(Context), target, optional :: j_context
    class(Command), target, optional :: j_command
    character(len=*), intent(in) :: j_message
    integer(4), value :: j_integer
    class(PendingIntent), target, optional :: j_pendingIntent
    class(Parcelable), pointer :: jresult
    class(Notification), pointer :: j_notification
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(Builder), pointer :: jtemp7
        jtemp7 => Builder_jnew_1(j_context)
        jtemp6 => jtemp7%jm_setSmallIcon_1(int(j_integer, 4))
        jtemp5 => jtemp6%jm_setTicker_1(j_message)
        jtemp4 => jtemp5%jm_setWhen_1(JR_currentTimeMillis())
        jtemp3 => jtemp4%jm_setContentTitle_1(j_command%jm_getLabel_0())
        jtemp2 => jtemp3%jm_setContentText_1(j_message)
        jtemp1 => jtemp2%jm_setContentIntent_1(j_pendingIntent)
        j_notification => jtemp1%jm_build_0()
        jresult => j_notification
        return
  end function
end module NotificationBuilderAPI23_m

function NotificationBuilderAPI23_jnew_0_jext() result(this)
  use NotificationBuilderAPI23_m, only: JObject, NotificationBuilderAPI23_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NotificationBuilderAPI23_jnew_0()
end function

