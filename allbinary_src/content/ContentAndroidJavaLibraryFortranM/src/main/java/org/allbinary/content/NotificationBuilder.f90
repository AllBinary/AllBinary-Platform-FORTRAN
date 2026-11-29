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
module NotificationBuilder_m
  use JR_m
  use NullParcelable_m
  use Command_m
  use PendingIntent_m
  use Context_m
  use Parcelable_m
  use Integer_m
  implicit none

  type, extends(JObject) :: NotificationBuilder
  contains
    procedure :: jm_build_5 => NotificationBuilder_jm_build_5
  end type

  class(NotificationBuilder), pointer, save :: NotificationBuilder_jcell_NULL_NOTIFICATION_BUILDER => null()
  logical, save :: NotificationBuilder_jset_NULL_NOTIFICATION_BUILDER = .false.

contains

  function NotificationBuilder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NotificationBuilder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NotificationBuilder)
      jresult => object
    end select
  end function

  function NotificationBuilder_jstatic_NULL_NOTIFICATION_BUILDER() result(jresult)
    class(NotificationBuilder), pointer :: jresult
    if (.not. NotificationBuilder_jset_NULL_NOTIFICATION_BUILDER) then
      NotificationBuilder_jset_NULL_NOTIFICATION_BUILDER = .true.
      NotificationBuilder_jcell_NULL_NOTIFICATION_BUILDER => NotificationBuilder_jnew_0()
    end if
    jresult => NotificationBuilder_jcell_NULL_NOTIFICATION_BUILDER
  end function

  subroutine NotificationBuilder_jsetstatic_NULL_NOTIFICATION_BUILDER(jvalue)
    class(NotificationBuilder), target, optional :: jvalue
    NotificationBuilder_jset_NULL_NOTIFICATION_BUILDER = .true.
    if (present(jvalue)) then
      NotificationBuilder_jcell_NULL_NOTIFICATION_BUILDER => jvalue
    else
      NotificationBuilder_jcell_NULL_NOTIFICATION_BUILDER => null()
    end if
  end subroutine

  function NotificationBuilder_jnew_0() result(this)
    class(NotificationBuilder), pointer :: this
    allocate(this)
    this%jclass = 'NotificationBuilder'
  end function

  recursive function NotificationBuilder_jm_build_5(this, j_context, j_command, j_message, j_integer, j_pendingIntent) result(jresult)
    class(NotificationBuilder), target :: this
    class(Context), target, optional :: j_context
    class(Command), target, optional :: j_command
    character(len=*), intent(in) :: j_message
    integer(4), value :: j_integer
    class(PendingIntent), target, optional :: j_pendingIntent
    class(Parcelable), pointer :: jresult
        jresult => NullParcelable_jstatic_NULL_PARCELABLE()
        return
  end function
end module NotificationBuilder_m

