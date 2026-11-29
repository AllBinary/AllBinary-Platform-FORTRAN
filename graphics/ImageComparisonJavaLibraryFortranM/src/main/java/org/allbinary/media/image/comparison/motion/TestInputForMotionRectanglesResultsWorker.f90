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
! package org.allbinary.media.image.comparison.motion
module TestInputForMotionRectanglesResultsWorker_m
  use JR_m
  use Rectangle_m
  use InputEvent_m
  use KeyEvent_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use InputRobotFactory_m
  use InputRobotInterface_m
  use TempInputRobotNames_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use ABHashtable_m
  use Thread_m
  use MotionRectanglesResultsListener_m
  use MotionRectanglesResultsEvent_m
  use MotionRectangles_m
  use String_m
  implicit none

  type, extends(MotionRectanglesResultsListener) :: TestInputForMotionRectanglesResultsWorker
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(8) :: f_index = 0_8
    logical :: f_running = .false.
    class(BasicArrayList), pointer :: f_motionRectanglesVector => null()
  contains
    procedure :: jm_getMotionRectanglesVector_0 => TestInputForMotionRectanglesResultsWorker_jm_getMotion_ccb64cfe
    procedure :: jm_onMotionRectanglesImageComparisonResultsEvent_1 => TestInputForMotionRectanglesResultsWorker_jm_onMotionR_f754f41b
    procedure :: jm_onEvent_1 => TestInputForMotionRectanglesResultsWorker_jm_onEvent_1
    procedure :: jm_isRunning_0 => TestInputForMotionRectanglesResultsWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => TestInputForMotionRectanglesResultsWorker_jm_setRunning_1
    procedure :: jm_run_0 => TestInputForMotionRectanglesResultsWorker_jm_run_0
  end type


contains

  function TestInputForMotionRectanglesResultsWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestInputForMotionRectanglesResultsWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestInputForMotionRectanglesResultsWorker)
      jresult => object
    end select
  end function

  recursive function TestInputForMotionRectanglesResultsWorker_jnew_0() result(this)
    class(TestInputForMotionRectanglesResultsWorker), pointer :: this
    allocate(this)
    this%jclass = 'TestInputForMotionRectanglesResultsWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_motionRectanglesVector => BasicArrayListD_jnew_0()
  end function

  recursive function TestInputForMotionRectanglesResultsWorker_jm_getMotion_ccb64cfe(this) result(jresult)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_motionRectanglesVector
        return
  end function

  recursive subroutine TestInputForMotionRectanglesResultsWorker_jm_onMotionR_f754f41b(this, j_motionRectanglesImageComparisonResultsEvent)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    class(MotionRectanglesResultsEvent), target, optional :: j_motionRectanglesImageComparisonResultsEvent
    class(BasicArrayList), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%jm_getMotionRectanglesVector_0()
        jdiscardBoolean = jtemp1%jm_add_1(j_motionRectanglesImageComparisonResultsEvent%jm_getMotionRectangles_0())
        call this%jm_run_0()
  end subroutine

  recursive subroutine TestInputForMotionRectanglesResultsWorker_jm_onEvent_1(this, j_eventObject)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onMotionRectanglesImageComparisonResultsEvent_1(MotionRectanglesResultsEvent_jcast(j_eventObject))
  end subroutine

  recursive function TestInputForMotionRectanglesResultsWorker_jm_isRunning_0(this) result(jresult)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine TestInputForMotionRectanglesResultsWorker_jm_setRunning_1(this, j_running)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine TestInputForMotionRectanglesResultsWorker_jm_run_0(this)
    class(TestInputForMotionRectanglesResultsWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(MotionRectangles), pointer :: j_motionRectangles
    class(BasicArrayList), pointer :: j_motionRectangleVector
    class(Rectangle), pointer :: j_rectangle
    class(ABHashtable), pointer :: j_robotHashtable
    type(JRef), allocatable :: j_inputTypeNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_inputTypeNameString
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp2
    class(InputRobotFactory), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(BasicArrayList), pointer :: jtemp6
    class(CommonLabels), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.true.)
            j_timeHelper => TimeDelayHelper_jnew_1(1000)
            call j_timeHelper%jm_setStartTimeTNT_0()
            jtemp2 => this%jm_getMotionRectanglesVector_0()
            j_motionRectangles => MotionRectangles_jcast(jtemp2%jm_get_1(0))
            j_motionRectangleVector => j_motionRectangles%jm_getVector_0()
            if ((j_motionRectangleVector%jm_size_0() > 0)) then
                j_rectangle => Rectangle_jcast(j_motionRectangleVector%jm_get_1(0))
                jtemp3 => InputRobotFactory_jm_getInstance_0()
                j_robotHashtable => jtemp3%jm_get_0()
                jtemp4 => j_robotHashtable%jm_keySet_0()
                j_inputTypeNameArray = jtemp4%jm_toArray_0()
                j_size = size(j_inputTypeNameArray, 1)
                j_index = 0
                do while ((j_index < j_size))
                    j_inputTypeNameString = JR_toString(j_inputTypeNameArray((j_index) + 1)%v)
                    j_inputRobotInterface => InputRobotInterface_jcast(j_robotHashtable%jm_get_1(JR_boxString(j_inputTypeNameString)))
                    call j_inputRobotInterface%jm_mouseMoveToTarget_1(j_rectangle)
                    jtemp5 = j_inputRobotInterface%jm_getName_0()
                    if ((JR_compareTo(jtemp5, TempInputRobotNames_jstatic_DX_NAME()) == 0)) then
                        call j_inputRobotInterface%jm_mousePress_1(InputEvent_jstatic_BUTTON1_MASK())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_mouseRelease_1(InputEvent_jstatic_BUTTON1_MASK())
                        call j_inputRobotInterface%jm_mousePress_1(InputEvent_jstatic_BUTTON2_MASK())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_mouseRelease_1(InputEvent_jstatic_BUTTON2_MASK())
                        call j_inputRobotInterface%jm_mousePress_1(InputEvent_jstatic_BUTTON3_MASK())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_mouseRelease_1(InputEvent_jstatic_BUTTON3_MASK())
                        call j_inputRobotInterface%jm_keyPress_1(KeyEvent_jstatic_VK_1())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_keyRelease_1(KeyEvent_jstatic_VK_1())
                        call j_inputRobotInterface%jm_keyPress_1(KeyEvent_jstatic_VK_2())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_keyRelease_1(KeyEvent_jstatic_VK_2())
                        call j_inputRobotInterface%jm_keyPress_1(KeyEvent_jstatic_VK_3())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_keyRelease_1(KeyEvent_jstatic_VK_3())
                        call j_inputRobotInterface%jm_keyPress_1(KeyEvent_jstatic_VK_4())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_keyRelease_1(KeyEvent_jstatic_VK_4())
                        call j_inputRobotInterface%jm_keyPress_1(KeyEvent_jstatic_VK_F1())
                        call Thread_jm_sleep_1(300)
                        call j_inputRobotInterface%jm_keyRelease_1(KeyEvent_jstatic_VK_F1())
                    end if
                    j_index = j_index + 1
                end do
            end if
            this%f_index = this%f_index + 1
            jtemp6 => this%jm_getMotionRectanglesVector_0()
            jdiscardBoolean = jtemp6%jm_remove_1(j_motionRectangles)
            jtemp7 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp7%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module TestInputForMotionRectanglesResultsWorker_m

