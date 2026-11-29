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
! package org.allbinary.input.media.image.capture
module SaveCapturedImageWorker_m
  use JR_m
  use BufferedImage_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use BasicEventHandler_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use CapturedImageWorkerResultsListener_m
  use CapturedImageWorkerResultsEvent_m
  use CapturedImageInputOutput_m
  implicit none

  type, extends(BasicEventHandler) :: SaveCapturedImageWorker
    logical :: f_running = .false.
    class(BasicArrayList), pointer :: f_capturedImageWorkerResultsEventVector => null()
  contains
    procedure :: jm_isRunning_0 => SaveCapturedImageWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => SaveCapturedImageWorker_jm_setRunning_1
    procedure :: jm_onCaptureEvent_1 => SaveCapturedImageWorker_jm_onCaptureEvent_1
    procedure :: jm_onEvent_1 => SaveCapturedImageWorker_jm_onEvent_1
    procedure :: jm_run_0 => SaveCapturedImageWorker_jm_run_0
  end type

  ! SaveCapturedImageWorker used as a CapturedImageWorkerResultsListener
  type, extends(CapturedImageWorkerResultsListener) :: SaveCapturedImageWorker_jas_CapturedImageWorkerResultsListener
    class(SaveCapturedImageWorker), pointer :: jtarget => null()
  contains
    procedure :: jm_onCaptureEvent_1 => SaveCapturedImageWorker_jas_CapturedImageWorkerResults_dea97d55
  end type


contains

  function SaveCapturedImageWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SaveCapturedImageWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SaveCapturedImageWorker)
      jresult => object
    class is (SaveCapturedImageWorker_jas_CapturedImageWorkerResultsListener)
      jresult => object%jtarget
    end select
  end function

  function SaveCapturedImageWorker_jas_CapturedImageWorkerResults_38dfc302(object) result(jresult)
    class(SaveCapturedImageWorker), target :: object
    class(SaveCapturedImageWorker_jas_CapturedImageWorkerResultsListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SaveCapturedImageWorker'
    jresult%jtarget => object
  end function

  recursive subroutine SaveCapturedImageWorker_jas_CapturedImageWorkerResults_dea97d55(this, j_capturedimageworkerresultsevent)
    class(SaveCapturedImageWorker_jas_CapturedImageWorkerResultsListener), target :: this
    class(CapturedImageWorkerResultsEvent), target, optional :: j_capturedimageworkerresultsevent
    call this%jtarget%jm_onCaptureEvent_1(j_capturedimageworkerresultsevent)
  end subroutine

  recursive function SaveCapturedImageWorker_jnew_0() result(this)
    class(SaveCapturedImageWorker), pointer :: this
    allocate(this)
    this%jclass = 'SaveCapturedImageWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_capturedImageWorkerResultsEventVector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function SaveCapturedImageWorker_jm_isRunning_0(this) result(jresult)
    class(SaveCapturedImageWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine SaveCapturedImageWorker_jm_setRunning_1(this, j_running)
    class(SaveCapturedImageWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine SaveCapturedImageWorker_jm_onCaptureEvent_1(this, j_capturedImageEvent)
    class(SaveCapturedImageWorker), target :: this
    class(CapturedImageWorkerResultsEvent), target, optional :: j_capturedImageEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_capturedImageWorkerResultsEventVector%jm_add_1(j_capturedImageEvent)
        call this%jm_run_0()
  end subroutine

  recursive subroutine SaveCapturedImageWorker_jm_onEvent_1(this, j_allBinaryEventObject)
    class(SaveCapturedImageWorker), target :: this
    class(AllBinaryEventObject), target, optional :: j_allBinaryEventObject
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onCaptureEvent_1(CapturedImageWorkerResultsEvent_jcast(j_allBinaryEventObject))
  end subroutine

  recursive subroutine SaveCapturedImageWorker_jm_run_0(this)
    class(SaveCapturedImageWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(CapturedImageWorkerResultsEvent), pointer :: j_capturedImageWorkerResultsEvent
    class(BufferedImage), pointer :: j_screenBufferedImage
    class(CapturedImageInputOutput), pointer :: jtemp1
    class(CommonLabels), pointer :: jtemp2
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
            j_capturedImageWorkerResultsEvent => CapturedImageWorkerResultsEvent_jcast(this%f_capturedImageWorkerResultsEventVector%jm_get_1(0))
            j_screenBufferedImage => j_capturedImageWorkerResultsEvent%jm_getBufferedImage_0()
            jtemp1 => CapturedImageInputOutput_jnew_0()
            call jtemp1%jm_save_2(j_screenBufferedImage, j_capturedImageWorkerResultsEvent%jm_getFrame_0())
            jdiscardBoolean = this%f_capturedImageWorkerResultsEventVector%jm_remove_1(j_capturedImageWorkerResultsEvent)
            jtemp2 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp2%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.false.)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module SaveCapturedImageWorker_m

function SaveCapturedImageWorker_jnew_0_jext() result(this)
  use SaveCapturedImageWorker_m, only: JObject, SaveCapturedImageWorker_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SaveCapturedImageWorker_jnew_0()
end function

