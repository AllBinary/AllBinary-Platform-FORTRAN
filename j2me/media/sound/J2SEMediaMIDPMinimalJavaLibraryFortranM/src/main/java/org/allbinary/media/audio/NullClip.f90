! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module NullClip_m
  use JR_m
  use IOException_m
  use NullJ2SEControl_m
  use NullAudioFormat_m
  implicit none

  type, extends(Clip) :: NullClip
  contains
    procedure :: jm_open_4 => NullClip_jm_open_4
    procedure :: jm_open_1 => NullClip_jm_open_1
    procedure :: jm_getFrameLength_0 => NullClip_jm_getFrameLength_0
    procedure :: jm_getMicrosecondLength_0 => NullClip_jm_getMicrosecondLength_0
    procedure :: jm_setFramePosition_1 => NullClip_jm_setFramePosition_1
    procedure :: jm_setMicrosecondPosition_1 => NullClip_jm_setMicrosecondPosition_1
    procedure :: jm_setLoopPoints_2 => NullClip_jm_setLoopPoints_2
    procedure :: jm_loop_1 => NullClip_jm_loop_1
    procedure :: jm_drain_0 => NullClip_jm_drain_0
    procedure :: jm_flush_0 => NullClip_jm_flush_0
    procedure :: jm_start_0 => NullClip_jm_start_0
    procedure :: jm_stop_0 => NullClip_jm_stop_0
    procedure :: jm_isRunning_0 => NullClip_jm_isRunning_0
    procedure :: jm_isActive_0 => NullClip_jm_isActive_0
    procedure :: jm_getFormat_0 => NullClip_jm_getFormat_0
    procedure :: jm_getBufferSize_0 => NullClip_jm_getBufferSize_0
    procedure :: jm_available_0 => NullClip_jm_available_0
    procedure :: jm_getFramePosition_0 => NullClip_jm_getFramePosition_0
    procedure :: jm_getLongFramePosition_0 => NullClip_jm_getLongFramePosition_0
    procedure :: jm_getMicrosecondPosition_0 => NullClip_jm_getMicrosecondPosition_0
    procedure :: jm_getLevel_0 => NullClip_jm_getLevel_0
    procedure :: jm_getLineInfo_0 => NullClip_jm_getLineInfo_0
    procedure :: jm_open_0 => NullClip_jm_open_0
    procedure :: jm_close_0 => NullClip_jm_close_0
    procedure :: jm_isOpen_0 => NullClip_jm_isOpen_0
    procedure :: jm_getControls_0 => NullClip_jm_getControls_0
    procedure :: jm_isControlSupported_1 => NullClip_jm_isControlSupported_1
    procedure :: jm_getControl_1 => NullClip_jm_getControl_1
    procedure :: jm_addLineListener_1 => NullClip_jm_addLineListener_1
    procedure :: jm_removeLineListener_1 => NullClip_jm_removeLineListener_1
  end type

  class(NullJ2SEControl), pointer, save :: NullClip_jcell_NULL_CONTROL => null()
  logical, save :: NullClip_jset_NULL_CONTROL = .false.

contains

  function NullClip_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullClip), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullClip)
      jresult => object
    end select
  end function

  function NullClip_jstatic_NULL_CONTROL() result(jresult)
    class(NullJ2SEControl), pointer :: jresult
    if (.not. NullClip_jset_NULL_CONTROL) then
      NullClip_jset_NULL_CONTROL = .true.
      NullClip_jcell_NULL_CONTROL => NullJ2SEControl_jnew_1(jstatic_N80308%f_MUTE)
    end if
    jresult => NullClip_jcell_NULL_CONTROL
  end function

  subroutine NullClip_jsetstatic_NULL_CONTROL(jvalue)
    class(NullJ2SEControl), target, optional :: jvalue
    NullClip_jset_NULL_CONTROL = .true.
    if (present(jvalue)) then
      NullClip_jcell_NULL_CONTROL => jvalue
    else
      NullClip_jcell_NULL_CONTROL => null()
    end if
  end subroutine

  function NullClip_jnew_0() result(this)
    class(NullClip), pointer :: this
    allocate(this)
    this%jclass = 'NullClip'
  end function

  recursive subroutine NullClip_jm_open_4(this, j_format, j_data, j_offset, j_bufferSize)
    class(NullClip), target :: this
    class(AudioFormat), target, optional :: j_format
    integer(4) :: j_data(:)
    integer(4), value :: j_offset
    integer(4), value :: j_bufferSize
    continue
  end subroutine

  recursive subroutine NullClip_jm_open_1(this, j_stream)
    class(NullClip), target :: this
    class(AudioInputStream), target, optional :: j_stream
    continue
  end subroutine

  recursive function NullClip_jm_getFrameLength_0(this) result(jresult)
    class(NullClip), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function NullClip_jm_getMicrosecondLength_0(this) result(jresult)
    class(NullClip), target :: this
    integer(8) :: jresult
        jresult = 0_8
        return
  end function

  recursive subroutine NullClip_jm_setFramePosition_1(this, j_frames)
    class(NullClip), target :: this
    integer(4), value :: j_frames
    continue
  end subroutine

  recursive subroutine NullClip_jm_setMicrosecondPosition_1(this, j_microseconds)
    class(NullClip), target :: this
    integer(8), value :: j_microseconds
    continue
  end subroutine

  recursive subroutine NullClip_jm_setLoopPoints_2(this, j_start, j_end)
    class(NullClip), target :: this
    integer(4), value :: j_start
    integer(4), value :: j_end
    continue
  end subroutine

  recursive subroutine NullClip_jm_loop_1(this, j_count)
    class(NullClip), target :: this
    integer(4), value :: j_count
    continue
  end subroutine

  recursive subroutine NullClip_jm_drain_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive subroutine NullClip_jm_flush_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive subroutine NullClip_jm_start_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive subroutine NullClip_jm_stop_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive function NullClip_jm_isRunning_0(this) result(jresult)
    class(NullClip), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function NullClip_jm_isActive_0(this) result(jresult)
    class(NullClip), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function NullClip_jm_getFormat_0(this) result(jresult)
    class(NullClip), target :: this
    class(AudioFormat), pointer :: jresult
        jresult => NullAudioFormat_jstatic_NULL_AUDIO_FORMAT()
        return
  end function

  recursive function NullClip_jm_getBufferSize_0(this) result(jresult)
    class(NullClip), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function NullClip_jm_available_0(this) result(jresult)
    class(NullClip), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function NullClip_jm_getFramePosition_0(this) result(jresult)
    class(NullClip), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function NullClip_jm_getLongFramePosition_0(this) result(jresult)
    class(NullClip), target :: this
    integer(8) :: jresult
        jresult = 0_8
        return
  end function

  recursive function NullClip_jm_getMicrosecondPosition_0(this) result(jresult)
    class(NullClip), target :: this
    integer(8) :: jresult
        jresult = 0_8
        return
  end function

  recursive function NullClip_jm_getLevel_0(this) result(jresult)
    class(NullClip), target :: this
    real(4) :: jresult
        jresult = 0.0
        return
  end function

  recursive function NullClip_jm_getLineInfo_0(this) result(jresult)
    class(NullClip), target :: this
    class(Info), pointer :: jresult
        jresult => Info_jnew_2(JR_className(this), NullAudioFormat_jstatic_NULL_AUDIO_FORMAT())
        return
  end function

  recursive subroutine NullClip_jm_open_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive subroutine NullClip_jm_close_0(this)
    class(NullClip), target :: this
    continue
  end subroutine

  recursive function NullClip_jm_isOpen_0(this) result(jresult)
    class(NullClip), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function NullClip_jm_getControls_0(this) result(jresult)
    class(NullClip), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = JR_newRefArray(0)
        return
  end function

  recursive function NullClip_jm_isControlSupported_1(this, j_control) result(jresult)
    class(NullClip), target :: this
    class(Type), target, optional :: j_control
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function NullClip_jm_getControl_1(this, j_control) result(jresult)
    class(NullClip), target :: this
    class(Type), target, optional :: j_control
    class(Control), pointer :: jresult
        jresult => NullClip_jstatic_NULL_CONTROL()
        return
  end function

  recursive subroutine NullClip_jm_addLineListener_1(this, j_listener)
    class(NullClip), target :: this
    class(LineListener), target, optional :: j_listener
    continue
  end subroutine

  recursive subroutine NullClip_jm_removeLineListener_1(this, j_listener)
    class(NullClip), target :: this
    class(LineListener), target, optional :: j_listener
    continue
  end subroutine
end module NullClip_m

