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
module PCClipWavPlayer_m
  use JR_m
  use ARunnable_m
  use ByteArrayInputStream_m
  use InputStream_m
  use Control_m
  use MediaException_m
  use PlayerListener_m
  use NullUtil_m
  use LogUtil_m
  use PreLogUtil_m
  use StringUtil_m
  use MusicThreadPool_m
  use BasicPlayer_m
  use NullAudioFormat_m
  use NullClip_m
  use NullControl_m
  use ThreadPool_m
  implicit none

  type, extends(BasicPlayer) :: PCClipWavPlayer
    class(LogUtil), pointer :: f_logUtil => null()
    class(AudioInputStream), pointer :: f_audioInputStream => null()
    class(Clip), pointer :: f_clip => null()
  contains
    procedure :: jm_close_0 => PCClipWavPlayer_jm_close_0
    procedure :: jm_close2_0 => PCClipWavPlayer_jm_close2_0
    procedure :: jm_getContentType_0 => PCClipWavPlayer_jm_getContentType_0
    procedure :: jm_start_0 => PCClipWavPlayer_jm_start_0
    procedure :: jm_start2_0 => PCClipWavPlayer_jm_start2_0
    procedure :: jm_create_1 => PCClipWavPlayer_jm_create_1
    procedure :: jm_stop_0 => PCClipWavPlayer_jm_stop_0
    procedure :: jm_stop2_0 => PCClipWavPlayer_jm_stop2_0
    procedure :: jm_getControl_1 => PCClipWavPlayer_jm_getControl_1
    procedure :: jm_getControls_0 => PCClipWavPlayer_jm_getControls_0
    procedure :: jm_setVolume_2 => PCClipWavPlayer_jm_setVolume_2
    procedure :: jm_getVolume_0 => PCClipWavPlayer_jm_getVolume_0
    procedure :: jm_setVolumeF_1 => PCClipWavPlayer_jm_setVolumeF_1
    procedure :: jm_getDuration_0 => PCClipWavPlayer_jm_getDuration_0
    procedure :: jm_update_1 => PCClipWavPlayer_jm_update_1
  end type


contains

  function PCClipWavPlayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PCClipWavPlayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PCClipWavPlayer)
      jresult => object
    end select
  end function

  recursive function PCClipWavPlayer_jnew_1(j_inputStream) result(this)
    class(InputStream), target, optional :: j_inputStream
    class(PCClipWavPlayer), pointer :: this
    class(AudioInputStream), pointer :: j_audioInputStream
    class(Clip), pointer :: j_clip
    class(NullUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PCClipWavPlayer'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        jtemp1 => NullUtil_jm_getInstance_0()
        j_audioInputStream => AudioInputStream_jnew_3(ByteArrayInputStream_jnew_1(jtemp1%f_NULL_BYTE_ARRAY), NullAudioFormat_jstatic_NULL_AUDIO_FORMAT(), 0)
        j_clip => NullClip_jnew_0()
        continue ! try
            j_audioInputStream => AudioSystem_jm_getAudioInputStream_1(j_inputStream)
            j_clip => this%jm_create_1(j_audioInputStream)
            if ((.not. associated(j_clip))) then
                call this%f_logUtil%jm_put_4('Clip was null', this, this%f_commonStrings%f_CONSTRUCTOR, JR_newJObject('Exception'))
                error stop JR_toString(JR_newJObject('RuntimeException'))
            end if
        this%f_audioInputStream => j_audioInputStream
        this%f_clip => j_clip
  end function

  recursive subroutine PCClipWavPlayer_jm_close_0(this)
    class(PCClipWavPlayer), target :: this
    class(ThreadPool), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => MusicThreadPool_jm_getInstance_0()
        call jtemp2%jm_runTask_1(ARunnable_jnew_0())
  end subroutine

  recursive subroutine PCClipWavPlayer_jm_close2_0(this)
    class(PCClipWavPlayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_clip%jm_drain_0()
        call this%f_clip%jm_flush_0()
        call this%f_clip%jm_close_0()
  end subroutine

  recursive function PCClipWavPlayer_jm_getContentType_0(this) result(jresult)
    class(PCClipWavPlayer), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp3
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult = jtemp3%f_EMPTY_STRING
        return
  end function

  recursive subroutine PCClipWavPlayer_jm_start_0(this)
    class(PCClipWavPlayer), target :: this
    class(ThreadPool), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => MusicThreadPool_jm_getInstance_0()
        call jtemp4%jm_runTask_1(ARunnable_jnew_0())
  end subroutine

  recursive subroutine PCClipWavPlayer_jm_start2_0(this)
    class(PCClipWavPlayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_clip%jm_setFramePosition_1(0)
        call this%f_clip%jm_loop_1(this%jm_getLoopCount_0())
        call this%f_clip%jm_start_0()
        call this%BasicPlayer%jm_start_0()
  end subroutine

  recursive function PCClipWavPlayer_jm_create_1(this, j_audioInputStream) result(jresult)
    class(PCClipWavPlayer), target :: this
    class(AudioInputStream), target, optional :: j_audioInputStream
    class(Clip), pointer :: jresult
    class(Clip), pointer :: j_clip
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_clip => AudioSystem_jm_getClip_0()
        call j_clip%jm_addLineListener_1(this)
        call j_clip%jm_open_1(j_audioInputStream)
        jresult => j_clip
        return
  end function

  recursive subroutine PCClipWavPlayer_jm_stop_0(this)
    class(PCClipWavPlayer), target :: this
    class(ThreadPool), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => MusicThreadPool_jm_getInstance_0()
        call jtemp5%jm_runTask_1(ARunnable_jnew_0())
  end subroutine

  recursive subroutine PCClipWavPlayer_jm_stop2_0(this)
    class(PCClipWavPlayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_clip%jm_stop_0()
        call this%BasicPlayer%jm_stop_0()
  end subroutine

  recursive function PCClipWavPlayer_jm_getControl_1(this, j_controlType) result(jresult)
    class(PCClipWavPlayer), target :: this
    character(len=*), intent(in) :: j_controlType
    class(Control), pointer :: jresult
        jresult => NullControl_jnew_0()
        return
  end function

  recursive function PCClipWavPlayer_jm_getControls_0(this) result(jresult)
    class(PCClipWavPlayer), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = JR_newRefArray(0)
        return
  end function

  recursive subroutine PCClipWavPlayer_jm_setVolume_2(this, j_leftVolume, j_rightVolume)
    class(PCClipWavPlayer), target :: this
    integer(4), value :: j_leftVolume
    integer(4), value :: j_rightVolume
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setVolumeF_1(((real(j_leftVolume, 4)) / 100.0))
  end subroutine

  recursive function PCClipWavPlayer_jm_getVolume_0(this) result(jresult)
    class(PCClipWavPlayer), target :: this
    real(4) :: jresult
    class(FloatControl), pointer :: j_masterGainFloatControl
        associate (jstatic_N85098 => FloatControl_jstatic_Type())
        j_masterGainFloatControl => FloatControl_jcast(this%f_clip%jm_getControl_1(jstatic_N85098%f_MASTER_GAIN))
        end associate
        jresult = real(pow(10.0, (j_masterGainFloatControl%jm_getValue_0() / 20.0)), 4)
        return
  end function

  recursive subroutine PCClipWavPlayer_jm_setVolumeF_1(this, j_volume)
    class(PCClipWavPlayer), target :: this
    real(4), value :: j_volume
    class(FloatControl), pointer :: j_masterGainFloatControl
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (((j_volume < 0.0) .or. (j_volume > 1.0))) then
            error stop JR_toString(JR_newJObject('IllegalArgumentException'))
        end if
        associate (jstatic_N85362 => FloatControl_jstatic_Type())
        j_masterGainFloatControl => FloatControl_jcast(this%f_clip%jm_getControl_1(jstatic_N85362%f_MASTER_GAIN))
        end associate
        call j_masterGainFloatControl%jm_setValue_1((20.0 * real(log10(j_volume), 4)))
  end subroutine

  recursive function PCClipWavPlayer_jm_getDuration_0(this) result(jresult)
    class(PCClipWavPlayer), target :: this
    integer(8) :: jresult
        jresult = (this%f_clip%jm_getMicrosecondLength_0() / 1000_8)
        return
  end function

  recursive subroutine PCClipWavPlayer_jm_update_1(this, j_event)
    class(PCClipWavPlayer), target :: this
    class(LineEvent), target, optional :: j_event
    integer(4) :: j_size
    class(PlayerListener), pointer :: j_listener
    integer(4) :: j_index
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N85625 => LineEvent_jstatic_Type())
        jtemp6 => j_event%jm_getType_0()
        if (JR_same(jtemp6, jstatic_N85625%f_STOP)) then
            j_size = this%f_listenersList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_listener => PlayerListener_jcast(this%f_listenersList%jm_get_1(j_size))
                call j_listener%jm_playerUpdate_3(this, PlayerListener_jstatic_END_OF_MEDIA(), null())
                j_index = j_index + 1
            end do
        end if
        end associate
  end subroutine
end module PCClipWavPlayer_m

