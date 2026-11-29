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
! package org.allbinary.android.input.motion.api5
module GameInputMotionEventProcessorAPI5_m
  use JR_m
  use MotionEvent_m
  use BaseGameInputMotionEventProcessor_m
  use DisplayInfoSingleton_m
  use ScalableListener_m
  use AllMotionRecognizer_m
  use MotionRecognizer_m
  use NullUtil_m
  use ForcedLogUtil_m
  use LogUtil_m
  use GameInputMotionInfoAPI5_m
  implicit none

  type, extends(BaseGameInputMotionEventProcessor) :: GameInputMotionEventProcessorAPI5
    class(LogUtil), pointer :: f_logUtil => null()
    class(DisplayInfoSingleton), pointer :: f_displayInfo => null()
    type(JRef), allocatable :: f_motionRecognizerArray(:)
    integer(4) :: f_TOTAL_MINUS_ONE = 0
  contains
    procedure :: jm_isValid_1 => GameInputMotionEventProcessorAPI5_jm_isValid_1
    procedure :: jm_process_1 => GameInputMotionEventProcessorAPI5_jm_process_1
  end type

  class(JObject), pointer, save :: GameInputMotionEventProcessorAPI5_jcell_instance => null()
  logical, save :: GameInputMotionEventProcessorAPI5_jset_instance = .false.

contains

  function GameInputMotionEventProcessorAPI5_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionEventProcessorAPI5), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionEventProcessorAPI5)
      jresult => object
    end select
  end function

  function GameInputMotionEventProcessorAPI5_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. GameInputMotionEventProcessorAPI5_jset_instance) then
      GameInputMotionEventProcessorAPI5_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    GameInputMotionEventProcessorAPI5_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => GameInputMotionEventProcessorAPI5_jcell_instance
  end function

  subroutine GameInputMotionEventProcessorAPI5_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    GameInputMotionEventProcessorAPI5_jset_instance = .true.
    if (present(jvalue)) then
      GameInputMotionEventProcessorAPI5_jcell_instance => jvalue
    else
      GameInputMotionEventProcessorAPI5_jcell_instance => null()
    end if
  end subroutine

  recursive function GameInputMotionEventProcessorAPI5_jnew_0() result(this)
    class(GameInputMotionEventProcessorAPI5), pointer :: this
    integer(4) :: j_size
    integer(4) :: j_index
    class(GameInputMotionInfoAPI5), pointer :: jtemp3
    allocate(this)
    this%jclass = 'GameInputMotionEventProcessorAPI5'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
    
    
        jtemp3 => GameInputMotionInfoAPI5_jm_getInstance_0()
        j_size = jtemp3%f_MAX_POINTERS
        this%f_motionRecognizerArray = JR_newRefArray(j_size)
        this%f_TOTAL_MINUS_ONE = j_size
        j_index = 0
        do while ((j_index < j_size))
            this%f_motionRecognizerArray((j_index) + 1)%v => AllMotionRecognizer_jnew_0()
            j_index = j_index + 1
        end do
  end function

  recursive function GameInputMotionEventProcessorAPI5_jm_getInstance_0() result(jresult)
    class(GameInputMotionEventProcessorAPI5), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(GameInputMotionEventProcessorAPI5_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call GameInputMotionEventProcessorAPI5_jsetstatic_instance(GameInputMotionEventProcessorAPI5_jnew_0())
        end if
        jresult => GameInputMotionEventProcessorAPI5_jcast(GameInputMotionEventProcessorAPI5_jstatic_instance())
        return
  end function

  recursive function GameInputMotionEventProcessorAPI5_jm_isValid_1(this, j_pointerId) result(jresult)
    class(GameInputMotionEventProcessorAPI5), target :: this
    integer(4), value :: j_pointerId
    logical :: jresult
    character(len=:), allocatable :: j_message
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((j_pointerId > this%f_TOTAL_MINUS_ONE)) then
            j_message = 'Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: '
            call ForcedLogUtil_jm_log_2((j_message // JR_intString(j_pointerId)), this)
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive subroutine GameInputMotionEventProcessorAPI5_jm_process_1(this, j_motionEvent)
    class(GameInputMotionEventProcessorAPI5), target :: this
    class(MotionEvent), target, optional :: j_motionEvent
    integer(4) :: j_action
    integer(4) :: j_total
    character(len=:), allocatable :: j_message
    integer(4) :: j_totalMinusOne
    integer(4) :: j_pointerId
    class(ScalableListener), pointer :: j_scalableListener
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_pointerIndex
    logical :: jsc_N70327
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_action = j_motionEvent%jm_getAction_0()
            j_total = size(this%f_motionRecognizerArray, 1)
            if ((j_total > j_motionEvent%jm_getPointerCount_0())) then
                j_total = j_motionEvent%jm_getPointerCount_0()
            else
                j_message = 'Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): '
                call ForcedLogUtil_jm_log_2((j_message // j_motionEvent%jm_getPointerCount_0()), this)
            end if
            j_totalMinusOne = (j_total - 1)
            if ((j_action == MotionEvent_jstatic_ACTION_DOWN())) then
                j_pointerIndex = j_totalMinusOne
                do while ((j_pointerIndex >= 0))
                    j_pointerId = j_motionEvent%jm_getPointerId_1(j_pointerIndex)
                    if (this%jm_isValid_1(j_pointerId)) then
                        j_scalableListener => this%f_displayInfo%jm_getScalableListener_0()
                        j_x = ((((j_motionEvent%jm_getX_1(j_pointerIndex) - this%f_displayInfo%jm_getLeft_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        j_y = ((((j_motionEvent%jm_getY_1(j_pointerIndex) - this%f_displayInfo%jm_getTop_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        associate (jstaticref1 => MotionRecognizer_jcast(this%f_motionRecognizerArray((j_pointerId) + 1)%v))
                        call jstaticref1%jm_processStartMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
                        end associate
                    end if
                    j_pointerIndex = j_pointerIndex - 1
                end do
            else
                jsc_N70327 = (j_action == MotionEvent_jstatic_ACTION_UP())
            if (.not. jsc_N70327) then
                jsc_N70327 = (j_action == MotionEvent_jstatic_ACTION_CANCEL())
            end if
            if (jsc_N70327) then
                j_pointerIndex = j_totalMinusOne
                do while ((j_pointerIndex >= 0))
                    j_pointerId = j_motionEvent%jm_getPointerId_1(j_pointerIndex)
                    if (this%jm_isValid_1(j_pointerId)) then
                        j_scalableListener => this%f_displayInfo%jm_getScalableListener_0()
                        j_x = ((((j_motionEvent%jm_getX_1(j_pointerIndex) - this%f_displayInfo%jm_getLeft_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        j_y = ((((j_motionEvent%jm_getY_1(j_pointerIndex) - this%f_displayInfo%jm_getTop_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        associate (jstaticref2 => MotionRecognizer_jcast(this%f_motionRecognizerArray((j_pointerId) + 1)%v))
                        call jstaticref2%jm_processEndMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
                        end associate
                    end if
                    j_pointerIndex = j_pointerIndex - 1
                end do
            else if ((j_action == MotionEvent_jstatic_ACTION_MOVE())) then
                j_pointerIndex = j_totalMinusOne
                do while ((j_pointerIndex >= 0))
                    j_pointerId = j_motionEvent%jm_getPointerId_1(j_pointerIndex)
                    if (this%jm_isValid_1(j_pointerId)) then
                        j_scalableListener => this%f_displayInfo%jm_getScalableListener_0()
                        j_x = ((((j_motionEvent%jm_getX_1(j_pointerIndex) - this%f_displayInfo%jm_getLeft_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        j_y = ((((j_motionEvent%jm_getY_1(j_pointerIndex) - this%f_displayInfo%jm_getTop_0())) / j_scalableListener%jm_getRatio_1(this%f_displayInfo%jm_getRatio_0())))
                        associate (jstaticref3 => MotionRecognizer_jcast(this%f_motionRecognizerArray((j_pointerId) + 1)%v))
                        call jstaticref3%jm_processDraggedMotionEvent_4(j_x, j_y, j_motionEvent%jm_getDeviceId_0(), 0)
                        end associate
                    end if
                    j_pointerIndex = j_pointerIndex - 1
                end do
            end if
            end if
  end subroutine
end module GameInputMotionEventProcessorAPI5_m

function GameInputMotionEventProcessorAPI5_jnew_0_jext() result(this)
  use GameInputMotionEventProcessorAPI5_m, only: JObject, GameInputMotionEventProcessorAPI5_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GameInputMotionEventProcessorAPI5_jnew_0()
end function

