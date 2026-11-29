!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion
module TrackballGameInputMotionEventProcessor_m
  use JR_m
  use MotionEvent_m
  use SingleKeyPressGameKeyFromMotionGestureEventListener_m
  use DownTrackballInputToGameKeyEventAction_m
  use LeftTrackballInputToGameKeyEventAction_m
  use RightTrackballInputToGameKeyEventAction_m
  use UpTrackballInputToGameKeyEventAction_m
  use LogUtil_m
  use CommonStrings_m
  use MotionEventProcessor_m
  implicit none

  type, extends(MotionEventProcessor) :: TrackballGameInputMotionEventProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(SingleKeyPressGameKeyFromMotionGestureEventListener), pointer :: f_listener => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_process_1 => TrackballGameInputMotionEventProcessor_jm_process_1
  end type

  class(TrackballGameInputMotionEventProcessor), pointer, save :: TrackballGameInputMotionEventProcessor_jcell_PROCESSOR => null()
  logical, save :: TrackballGameInputMotionEventProcessor_jset_PROCESSOR = .false.

contains

  function TrackballGameInputMotionEventProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TrackballGameInputMotionEventProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TrackballGameInputMotionEventProcessor)
      jresult => object
    end select
  end function

  function TrackballGameInputMotionEventProcessor_jstatic_PROCESSOR() result(jresult)
    class(TrackballGameInputMotionEventProcessor), pointer :: jresult
    if (.not. TrackballGameInputMotionEventProcessor_jset_PROCESSOR) then
      TrackballGameInputMotionEventProcessor_jset_PROCESSOR = .true.
      TrackballGameInputMotionEventProcessor_jcell_PROCESSOR => TrackballGameInputMotionEventProcessor_jnew_0()
    end if
    jresult => TrackballGameInputMotionEventProcessor_jcell_PROCESSOR
  end function

  subroutine TrackballGameInputMotionEventProcessor_jsetstatic_PROCESSOR(jvalue)
    class(TrackballGameInputMotionEventProcessor), target, optional :: jvalue
    TrackballGameInputMotionEventProcessor_jset_PROCESSOR = .true.
    if (present(jvalue)) then
      TrackballGameInputMotionEventProcessor_jcell_PROCESSOR => jvalue
    else
      TrackballGameInputMotionEventProcessor_jcell_PROCESSOR => null()
    end if
  end subroutine

  recursive function TrackballGameInputMotionEventProcessor_jnew_0() result(this)
    class(TrackballGameInputMotionEventProcessor), pointer :: this
    allocate(this)
    this%jclass = 'TrackballGameInputMotionEventProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_listener => SingleKeyPressGameKeyFromMotionGestureEventListener_jnew_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function TrackballGameInputMotionEventProcessor_jm_getInstance_0() result(jresult)
    class(TrackballGameInputMotionEventProcessor), pointer :: jresult
        jresult => TrackballGameInputMotionEventProcessor_jstatic_PROCESSOR()
        return
  end function

  recursive subroutine TrackballGameInputMotionEventProcessor_jm_process_1(this, j_motionEvent)
    class(TrackballGameInputMotionEventProcessor), target :: this
    class(MotionEvent), target, optional :: j_motionEvent
    real(4) :: j_x
    real(4) :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_x = j_motionEvent%jm_getX_0()
            j_y = j_motionEvent%jm_getY_0()
            if ((j_x < 0.0)) then
                call this%f_listener%jm_onCompleteMotionGestureInputEvent_1(LeftTrackballInputToGameKeyEventAction_jm_getInstance_0())
            else if ((j_x > 0.0)) then
                call this%f_listener%jm_onCompleteMotionGestureInputEvent_1(RightTrackballInputToGameKeyEventAction_jm_getInstance_0())
            end if
            if ((j_y < 0.0)) then
                call this%f_listener%jm_onCompleteMotionGestureInputEvent_1(UpTrackballInputToGameKeyEventAction_jm_getInstance_0())
            else if ((j_y > 0.0)) then
                call this%f_listener%jm_onCompleteMotionGestureInputEvent_1(DownTrackballInputToGameKeyEventAction_jm_getInstance_0())
            end if
  end subroutine
end module TrackballGameInputMotionEventProcessor_m

function TrackballGameInputMotionEventProcessor_jnew_0_jext() result(this)
  use TrackballGameInputMotionEventProcessor_m, only: JObject, TrackballGameInputMotionEventProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TrackballGameInputMotionEventProcessor_jnew_0()
end function

