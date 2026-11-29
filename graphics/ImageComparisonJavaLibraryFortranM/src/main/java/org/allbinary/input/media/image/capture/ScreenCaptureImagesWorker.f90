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
module ScreenCaptureImagesWorker_m
  use JR_m
  use BufferedImage_m
  use LogUtil_m
  use BasicEventHandler_m
  use BufferedImageFrameCacheable_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use Long_m
  use Thread_m
  use CaptureWorkerInterface_m
  use ScreenScavangerRobot_m
  use ProcessingFrameIndexFactory_m
  use CapturedBufferedImagesCacheSingleton_m
  use CapturedImageWorkerResultsEvent_m
  use CacheInterface_m
  implicit none

  type, extends(BasicEventHandler) :: ScreenCaptureImagesWorker
    logical :: f_running = .false.
    class(ScreenScavangerRobot), pointer :: f_screenScavangerRobot => null()
  contains
    procedure :: jm_isRunning_0 => ScreenCaptureImagesWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => ScreenCaptureImagesWorker_jm_setRunning_1
    procedure :: jm_setThread_1 => ScreenCaptureImagesWorker_jm_setThread_1
    procedure :: jm_run_0 => ScreenCaptureImagesWorker_jm_run_0
  end type

  ! ScreenCaptureImagesWorker used as a CaptureWorkerInterface
  type, extends(CaptureWorkerInterface) :: ScreenCaptureImagesWorker_jas_CaptureWorkerInterface
    class(ScreenCaptureImagesWorker), pointer :: jtarget => null()
  end type

  integer(8), save :: ScreenCaptureImagesWorker_jcell_index
  logical, save :: ScreenCaptureImagesWorker_jset_index = .false.

contains

  function ScreenCaptureImagesWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScreenCaptureImagesWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScreenCaptureImagesWorker)
      jresult => object
    class is (ScreenCaptureImagesWorker_jas_CaptureWorkerInterface)
      jresult => object%jtarget
    end select
  end function

  function ScreenCaptureImagesWorker_jas_CaptureWorkerInterface_jnew(object) result(jresult)
    class(ScreenCaptureImagesWorker), target :: object
    class(ScreenCaptureImagesWorker_jas_CaptureWorkerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ScreenCaptureImagesWorker'
    jresult%jtarget => object
  end function

  function ScreenCaptureImagesWorker_jstatic_index() result(jresult)
    integer(8) :: jresult
    if (.not. ScreenCaptureImagesWorker_jset_index) then
      ScreenCaptureImagesWorker_jset_index = .true.
    end if
    jresult = ScreenCaptureImagesWorker_jcell_index
  end function

  subroutine ScreenCaptureImagesWorker_jsetstatic_index(jvalue)
    integer(8), value :: jvalue
    ScreenCaptureImagesWorker_jset_index = .true.
    ScreenCaptureImagesWorker_jcell_index = jvalue
  end subroutine

  recursive function ScreenCaptureImagesWorker_jnew_0() result(this)
    class(ScreenCaptureImagesWorker), pointer :: this
    allocate(this)
    this%jclass = 'ScreenCaptureImagesWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        this%f_screenScavangerRobot => ScreenScavangerRobot_jnew_0()
        call ScreenCaptureImagesWorker_jsetstatic_index(ProcessingFrameIndexFactory_jm_next_0())
  end function

  recursive function ScreenCaptureImagesWorker_jm_isRunning_0(this) result(jresult)
    class(ScreenCaptureImagesWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine ScreenCaptureImagesWorker_jm_setRunning_1(this, j_running)
    class(ScreenCaptureImagesWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine ScreenCaptureImagesWorker_jm_setThread_1(this, j_thread)
    class(ScreenCaptureImagesWorker), target :: this
    class(Thread), target, optional :: j_thread
    continue
  end subroutine

  recursive subroutine ScreenCaptureImagesWorker_jm_run_0(this)
    class(ScreenCaptureImagesWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(BufferedImage), pointer :: j_bufferedImage
    integer(8) :: j_frame
    class(CapturedImageWorkerResultsEvent), pointer :: j_capturedImageEvent
    class(CacheInterface), pointer :: jtemp1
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
            do while (this%jm_isRunning_0())
                call j_timeHelper%jm_setStartTimeTNT_0()
                associate (jstaticref1 => this%f_screenScavangerRobot%jm_getScreenAsBufferedImages_0())
                j_bufferedImage => jstaticref1((0) + 1)
                end associate
                j_frame = ScreenCaptureImagesWorker_jstatic_index()
                call ScreenCaptureImagesWorker_jsetstatic_index(ScreenCaptureImagesWorker_jstatic_index() + 1)
                jtemp1 => CapturedBufferedImagesCacheSingleton_jm_getInstance_0()
                call jtemp1%jm_add_1(BufferedImageFrameCacheable_jnew_2(j_bufferedImage, j_frame))
                j_capturedImageEvent => CapturedImageWorkerResultsEvent_jnew_3(this, j_frame, j_bufferedImage)
                call this%jm_fireEvent_1(j_capturedImageEvent)
                jtemp2 => CommonLabels_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3((jtemp2%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
                call this%jm_setRunning_1(.false.)
            end do
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module ScreenCaptureImagesWorker_m

function ScreenCaptureImagesWorker_jnew_0_jext() result(this)
  use ScreenCaptureImagesWorker_m, only: JObject, ScreenCaptureImagesWorker_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ScreenCaptureImagesWorker_jnew_0()
end function

