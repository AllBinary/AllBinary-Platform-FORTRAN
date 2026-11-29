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
! package org.allbinary.android.input.motion.api1
module GameInputMotionEventProcessorAPI1_m
  use JR_m
  use MotionEvent_m
  use BaseGameInputMotionEventProcessor_m
  use AllMotionRecognizer_m
  use MotionRecognizer_m
  use NullUtil_m
  use LogUtil_m
  implicit none

  type, extends(BaseGameInputMotionEventProcessor) :: GameInputMotionEventProcessorAPI1
    class(LogUtil), pointer :: f_logUtil => null()
    class(MotionRecognizer), pointer :: f_motionRecognizer => null()
  contains
    procedure :: jm_process_1 => GameInputMotionEventProcessorAPI1_jm_process_1
  end type

  class(JObject), pointer, save :: GameInputMotionEventProcessorAPI1_jcell_instance => null()
  logical, save :: GameInputMotionEventProcessorAPI1_jset_instance = .false.

contains

  function GameInputMotionEventProcessorAPI1_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionEventProcessorAPI1), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionEventProcessorAPI1)
      jresult => object
    end select
  end function

  function GameInputMotionEventProcessorAPI1_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. GameInputMotionEventProcessorAPI1_jset_instance) then
      GameInputMotionEventProcessorAPI1_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    GameInputMotionEventProcessorAPI1_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => GameInputMotionEventProcessorAPI1_jcell_instance
  end function

  subroutine GameInputMotionEventProcessorAPI1_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    GameInputMotionEventProcessorAPI1_jset_instance = .true.
    if (present(jvalue)) then
      GameInputMotionEventProcessorAPI1_jcell_instance => jvalue
    else
      GameInputMotionEventProcessorAPI1_jcell_instance => null()
    end if
  end subroutine

  recursive function GameInputMotionEventProcessorAPI1_jnew_0() result(this)
    class(GameInputMotionEventProcessorAPI1), pointer :: this
    allocate(this)
    this%jclass = 'GameInputMotionEventProcessorAPI1'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_motionRecognizer => AllMotionRecognizer_jnew_0()
        continue
  end function

  recursive function GameInputMotionEventProcessorAPI1_jm_getInstance_0() result(jresult)
    class(GameInputMotionEventProcessorAPI1), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(GameInputMotionEventProcessorAPI1_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call GameInputMotionEventProcessorAPI1_jsetstatic_instance(GameInputMotionEventProcessorAPI1_jnew_0())
        end if
        jresult => GameInputMotionEventProcessorAPI1_jcast(GameInputMotionEventProcessorAPI1_jstatic_instance())
        return
  end function

  recursive subroutine GameInputMotionEventProcessorAPI1_jm_process_1(this, j_motionEvent)
    class(GameInputMotionEventProcessorAPI1), target :: this
    class(MotionEvent), target, optional :: j_motionEvent
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_action
    logical :: jsc_N68703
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
            j_action = j_motionEvent%jm_getAction_0()
            if ((j_action == MotionEvent_jstatic_ACTION_DOWN())) then
                call this%f_motionRecognizer%jm_processStartMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
            else
                jsc_N68703 = (j_action == MotionEvent_jstatic_ACTION_UP())
            if (.not. jsc_N68703) then
                jsc_N68703 = (j_action == MotionEvent_jstatic_ACTION_CANCEL())
            end if
            if (jsc_N68703) then
                call this%f_motionRecognizer%jm_processEndMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
            else if ((j_action == MotionEvent_jstatic_ACTION_MOVE())) then
                call this%f_motionRecognizer%jm_processDraggedMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
            end if
            end if
  end subroutine
end module GameInputMotionEventProcessorAPI1_m

function GameInputMotionEventProcessorAPI1_jnew_0_jext() result(this)
  use GameInputMotionEventProcessorAPI1_m, only: JObject, GameInputMotionEventProcessorAPI1_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GameInputMotionEventProcessorAPI1_jnew_0()
end function

