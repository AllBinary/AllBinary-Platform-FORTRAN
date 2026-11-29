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
! package org.allbinary.input.automation.module
module AbstractInputAutomationWorker_m
  use JR_m
  use CaptureWorkerInterface_m
  use LogUtil_m
  use ImageComparisonWorker_m
  use MotionRectanglesWorker_m
  use CommonLabels_m
  use CommonStrings_m
  use RunnableInterface_m
  use TimeDelayHelper_m
  use Thread_m
  use InputAutomationActionInterface_m
  implicit none

  type, extends(RunnableInterface) :: AbstractInputAutomationWorker
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(8) :: f_index = 0_8
    logical :: f_running = .false.
    class(InputAutomationActionInterface), pointer :: f_inputAutomationActionInterface => null()
    class(CaptureWorkerInterface), pointer :: f_captureWorkerInterface => null()
    class(ImageComparisonWorker), pointer :: f_imageComparisonWorker => null()
    class(MotionRectanglesWorker), pointer :: f_motionRectanglesWorker => null()
    class(Thread), pointer :: f_captureThread => null()
  contains
    procedure :: jm_setThread_1 => AbstractInputAutomationWorker_jm_setThread_1
    procedure :: jm_isRunning_0 => AbstractInputAutomationWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => AbstractInputAutomationWorker_jm_setRunning_1
    procedure :: jm_isAnyDataWorkerRunning_0 => AbstractInputAutomationWorker_jm_isAnyDataWorkerRunning_0
    procedure :: jm_startDataWorkers_0 => AbstractInputAutomationWorker_jm_startDataWorkers_0
    procedure :: jm_waitForDataWorkers_0 => AbstractInputAutomationWorker_jm_waitForDataWorkers_0
    procedure :: jm_stopDataWorkers_0 => AbstractInputAutomationWorker_jm_stopDataWorkers_0
    procedure :: jm_process_0 => AbstractInputAutomationWorker_jm_process_0
    procedure :: jm_run_0 => AbstractInputAutomationWorker_jm_run_0
    procedure :: jm_getInputAutomationActionInterface_0 => AbstractInputAutomationWorker_jm_getInputAutomationAct_db11e4cf
    procedure :: jm_setInputAutomationActionInterface_1 => AbstractInputAutomationWorker_jm_setInputAutomationAct_ad3ae1dc
    procedure :: jm_getCaptureWorker_0 => AbstractInputAutomationWorker_jm_getCaptureWorker_0
    procedure :: jm_setCaptureWorker_1 => AbstractInputAutomationWorker_jm_setCaptureWorker_1
    procedure :: jm_getImageComparisonWorker_0 => AbstractInputAutomationWorker_jm_getImageComparisonWorker_0
    procedure :: jm_setImageComparisonWorker_1 => AbstractInputAutomationWorker_jm_setImageComparisonWorker_1
    procedure :: jm_getMotionRectanglesWorker_0 => AbstractInputAutomationWorker_jm_getMotionRectanglesWorker_0
    procedure :: jm_setMotionRectanglesWorker_1 => AbstractInputAutomationWorker_jm_setMotionRectanglesWorker_1
  end type


contains

  function AbstractInputAutomationWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbstractInputAutomationWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbstractInputAutomationWorker)
      jresult => object
    end select
  end function

  recursive function AbstractInputAutomationWorker_jnew_1(j_inputAutomationActionInterface) result(this)
    class(InputAutomationActionInterface), target, optional :: j_inputAutomationActionInterface
    class(AbstractInputAutomationWorker), pointer :: this
    allocate(this)
    this%jclass = 'AbstractInputAutomationWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        continue
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setThread_1(this, j_thread)
    class(AbstractInputAutomationWorker), target :: this
    class(Thread), target, optional :: j_thread
    continue
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_isRunning_0(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setRunning_1(this, j_isRunning)
    class(AbstractInputAutomationWorker), target :: this
    logical, value :: j_isRunning
        this%f_running = j_isRunning
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_isAnyDataWorkerRunning_0(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    logical :: jresult
    class(CaptureWorkerInterface), pointer :: jtemp1
    class(MotionRectanglesWorker), pointer :: jtemp2
    class(ImageComparisonWorker), pointer :: jtemp3
    logical :: jsc_N70603
    logical :: jsc_N70629
    logical :: jsc_N70633
    logical :: jsc_N70637
        jsc_N70603 = associated(this%f_captureThread)
        if (jsc_N70603) then
            jsc_N70637 = this%f_captureThread%jm_isAlive_0()
            if (.not. jsc_N70637) then
                jtemp1 => this%jm_getCaptureWorker_0()
                jsc_N70637 = jtemp1%jm_isRunning_0()
            end if
            jsc_N70633 = jsc_N70637
            if (.not. jsc_N70633) then
                jtemp2 => this%jm_getMotionRectanglesWorker_0()
                jsc_N70633 = jtemp2%jm_isRunning_0()
            end if
            jsc_N70629 = jsc_N70633
            if (.not. jsc_N70629) then
                jtemp3 => this%jm_getImageComparisonWorker_0()
                jsc_N70629 = jtemp3%jm_isRunning_0()
            end if
            jsc_N70603 = (jsc_N70629)
        end if
        if (jsc_N70603) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_startDataWorkers_0(this)
    class(AbstractInputAutomationWorker), target :: this
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%jm_isAnyDataWorkerRunning_0())) then
            this%f_captureThread => Thread_jnew_1(this%jm_getCaptureWorker_0())
            jtemp4 => this%f_captureThread%jm_getState_0()
            call this%f_logUtil%jm_putF_3(('Starting CaptureWorkers - Need more images - Thread State: ' // JR_toString(jtemp4)), this, 'startCaptureWorkers')
            call this%f_captureThread%jm_start_0()
        end if
  end subroutine

  recursive subroutine AbstractInputAutomationWorker_jm_waitForDataWorkers_0(this)
    class(AbstractInputAutomationWorker), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        do while (this%jm_isAnyDataWorkerRunning_0())
            call this%f_logUtil%jm_putF_3('Waiting', this, this%f_commonStrings%f_RUN)
            call Thread_jm_sleep_1(250)
        end do
  end subroutine

  recursive subroutine AbstractInputAutomationWorker_jm_stopDataWorkers_0(this)
    class(AbstractInputAutomationWorker), target :: this
    class(CaptureWorkerInterface), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => this%jm_getCaptureWorker_0()
        call jtemp5%jm_setRunning_1(.false.)
  end subroutine

  recursive subroutine AbstractInputAutomationWorker_jm_process_0(this)
    class(AbstractInputAutomationWorker), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine AbstractInputAutomationWorker_jm_run_0(this)
    class(AbstractInputAutomationWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(CommonLabels), pointer :: jtemp6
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
            do while (this%jm_isRunning_0())
                call j_timeHelper%jm_setStartTimeTNT_0()
                call this%jm_process_0()
                this%f_index = this%f_index + 1
                jtemp6 => CommonLabels_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3((((jtemp6%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())) // ' Index: ') // JR_longString(this%f_index)), this, this%f_commonStrings%f_RUN)
            end do
            call this%jm_stopDataWorkers_0()
            call this%jm_waitForDataWorkers_0()
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_getInputAutomationAct_db11e4cf(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    class(InputAutomationActionInterface), pointer :: jresult
        jresult => this%f_inputAutomationActionInterface
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setInputAutomationAct_ad3ae1dc(this, j_inputAutomationActionInterface)
    class(AbstractInputAutomationWorker), target :: this
    class(InputAutomationActionInterface), target, optional :: j_inputAutomationActionInterface
        this%f_inputAutomationActionInterface => j_inputAutomationActionInterface
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_getCaptureWorker_0(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    class(CaptureWorkerInterface), pointer :: jresult
        jresult => this%f_captureWorkerInterface
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setCaptureWorker_1(this, j_captureWorkerInterface)
    class(AbstractInputAutomationWorker), target :: this
    class(CaptureWorkerInterface), target, optional :: j_captureWorkerInterface
        this%f_captureWorkerInterface => j_captureWorkerInterface
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_getImageComparisonWorker_0(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    class(ImageComparisonWorker), pointer :: jresult
        jresult => this%f_imageComparisonWorker
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setImageComparisonWorker_1(this, j_imageComparisonWorker)
    class(AbstractInputAutomationWorker), target :: this
    class(ImageComparisonWorker), target, optional :: j_imageComparisonWorker
        this%f_imageComparisonWorker => j_imageComparisonWorker
  end subroutine

  recursive function AbstractInputAutomationWorker_jm_getMotionRectanglesWorker_0(this) result(jresult)
    class(AbstractInputAutomationWorker), target :: this
    class(MotionRectanglesWorker), pointer :: jresult
        jresult => this%f_motionRectanglesWorker
        return
  end function

  recursive subroutine AbstractInputAutomationWorker_jm_setMotionRectanglesWorker_1(this, j_motionRectanglesWorker)
    class(AbstractInputAutomationWorker), target :: this
    class(MotionRectanglesWorker), target, optional :: j_motionRectanglesWorker
        this%f_motionRectanglesWorker => j_motionRectanglesWorker
  end subroutine
end module AbstractInputAutomationWorker_m

