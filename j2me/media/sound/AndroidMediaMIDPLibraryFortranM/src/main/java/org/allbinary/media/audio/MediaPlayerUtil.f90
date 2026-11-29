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
! package org.allbinary.media.audio
module MediaPlayerUtil_m
  use JR_m
  use MediaPlayer_m
  use LogUtil_m
  use Thread_m
  implicit none

  type, extends(JObject) :: MediaPlayerUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_waitForMediaPlayer_1 => MediaPlayerUtil_jm_waitForMediaPlayer_1
  end type

  class(MediaPlayerUtil), pointer, save :: MediaPlayerUtil_jcell_instance => null()
  logical, save :: MediaPlayerUtil_jset_instance = .false.

contains

  function MediaPlayerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaPlayerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaPlayerUtil)
      jresult => object
    end select
  end function

  function MediaPlayerUtil_jstatic_instance() result(jresult)
    class(MediaPlayerUtil), pointer :: jresult
    if (.not. MediaPlayerUtil_jset_instance) then
      MediaPlayerUtil_jset_instance = .true.
      MediaPlayerUtil_jcell_instance => MediaPlayerUtil_jnew_0()
    end if
    jresult => MediaPlayerUtil_jcell_instance
  end function

  subroutine MediaPlayerUtil_jsetstatic_instance(jvalue)
    class(MediaPlayerUtil), target, optional :: jvalue
    MediaPlayerUtil_jset_instance = .true.
    if (present(jvalue)) then
      MediaPlayerUtil_jcell_instance => jvalue
    else
      MediaPlayerUtil_jcell_instance => null()
    end if
  end subroutine

  function MediaPlayerUtil_jnew_0() result(this)
    class(MediaPlayerUtil), pointer :: this
    allocate(this)
    this%jclass = 'MediaPlayerUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function MediaPlayerUtil_jm_getInstance_0() result(jresult)
    class(MediaPlayerUtil), pointer :: jresult
        jresult => MediaPlayerUtil_jstatic_instance()
        return
  end function

  recursive subroutine MediaPlayerUtil_jm_waitForMediaPlayer_1(this, j_mediaPlayer)
    class(MediaPlayerUtil), target :: this
    class(MediaPlayer), target, optional :: j_mediaPlayer
    character(len=:), allocatable :: j_MESSAGE
    character(len=:), allocatable :: j_METHOD_NAME
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_MESSAGE = 'Not Stopped Waiting'
        j_METHOD_NAME = 'wait'
        j_index = 0
        do while ((j_mediaPlayer%jm_isPlaying_0() .and. (j_index < 50)))
            call this%f_logUtil%jm_putF_3(j_MESSAGE, this, j_METHOD_NAME)
            call Thread_jm_sleep_1(100)
            j_index = j_index + 1
        end do
  end subroutine
end module MediaPlayerUtil_m

