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
module SaveMotionRectanglesResultsWorker_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use MotionRectanglesResultsListener_m
  use MotionRectanglesResultsEvent_m
  use MotionRectangles_m
  use MotionRectanglesImageInputOutput_m
  implicit none

  type, extends(MotionRectanglesResultsListener) :: SaveMotionRectanglesResultsWorker
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    logical :: f_running = .false.
    class(BasicArrayList), pointer :: f_motionRectanglesVector => null()
  contains
    procedure :: jm_getMotionRectanglesVector_0 => SaveMotionRectanglesResultsWorker_jm_getMotionRectangl_7bc49d2a
    procedure :: jm_onMotionRectanglesImageComparisonResultsEvent_1 => SaveMotionRectanglesResultsWorker_jm_onMotionRectangle_8a657647
    procedure :: jm_onEvent_1 => SaveMotionRectanglesResultsWorker_jm_onEvent_1
    procedure :: jm_isRunning_0 => SaveMotionRectanglesResultsWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => SaveMotionRectanglesResultsWorker_jm_setRunning_1
    procedure :: jm_run_0 => SaveMotionRectanglesResultsWorker_jm_run_0
  end type


contains

  function SaveMotionRectanglesResultsWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SaveMotionRectanglesResultsWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SaveMotionRectanglesResultsWorker)
      jresult => object
    end select
  end function

  recursive function SaveMotionRectanglesResultsWorker_jnew_0() result(this)
    class(SaveMotionRectanglesResultsWorker), pointer :: this
    allocate(this)
    this%jclass = 'SaveMotionRectanglesResultsWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        this%f_motionRectanglesVector => BasicArrayListD_jnew_0()
  end function

  recursive function SaveMotionRectanglesResultsWorker_jm_getMotionRectangl_7bc49d2a(this) result(jresult)
    class(SaveMotionRectanglesResultsWorker), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_motionRectanglesVector
        return
  end function

  recursive subroutine SaveMotionRectanglesResultsWorker_jm_onMotionRectangle_8a657647(this, j_motionRectanglesImageComparisonResultsEvent)
    class(SaveMotionRectanglesResultsWorker), target :: this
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
        jdiscardBoolean = jtemp1%jm_add_1(j_motionRectanglesImageComparisonResultsEvent)
        call this%jm_run_0()
  end subroutine

  recursive subroutine SaveMotionRectanglesResultsWorker_jm_onEvent_1(this, j_eventObject)
    class(SaveMotionRectanglesResultsWorker), target :: this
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

  recursive function SaveMotionRectanglesResultsWorker_jm_isRunning_0(this) result(jresult)
    class(SaveMotionRectanglesResultsWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine SaveMotionRectanglesResultsWorker_jm_setRunning_1(this, j_running)
    class(SaveMotionRectanglesResultsWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine SaveMotionRectanglesResultsWorker_jm_run_0(this)
    class(SaveMotionRectanglesResultsWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(MotionRectanglesResultsEvent), pointer :: j_motionRectanglesResultsEvent
    class(MotionRectangles), pointer :: j_motionRectangles
    class(BasicArrayList), pointer :: jtemp2
    class(MotionRectanglesImageInputOutput), pointer :: jtemp3
    class(BasicArrayList), pointer :: jtemp4
    class(CommonLabels), pointer :: jtemp5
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
            j_motionRectanglesResultsEvent => MotionRectanglesResultsEvent_jcast(jtemp2%jm_get_1(0))
            j_motionRectangles => j_motionRectanglesResultsEvent%jm_getMotionRectangles_0()
            jtemp3 => MotionRectanglesImageInputOutput_jnew_0()
            call jtemp3%jm_save_2(j_motionRectangles, j_motionRectanglesResultsEvent%jm_getFrame_0())
            jtemp4 => this%jm_getMotionRectanglesVector_0()
            jdiscardBoolean = jtemp4%jm_remove_1(j_motionRectangles)
            jtemp5 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp5%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module SaveMotionRectanglesResultsWorker_m

