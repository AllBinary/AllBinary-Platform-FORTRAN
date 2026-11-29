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
! package org.allbinary.input.automation.module.generic
module SavedCaptureImagesWorker_m
  use JR_m
  use BufferedImage_m
  use File_m
  use SavedCaptureGenericProfileDataWorkerType_m
  use CaptureWorkerInterface_m
  use CapturedBufferedImagesCacheSingleton_m
  use CapturedImageWorkerResultsEvent_m
  use ProcessingFrameIndexFactory_m
  use ScreenScavangerRobot_m
  use LogUtil_m
  use LongUtil_m
  use StringMaker_m
  use BasicEventHandler_m
  use MediaDataFactory_m
  use BufferedImageFrameCacheable_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use Long_m
  use Thread_m
  use CacheInterface_m
  implicit none

  type, extends(BasicEventHandler) :: SavedCaptureImagesWorker
    logical :: f_running = .false.
    class(ScreenScavangerRobot), pointer :: f_screenScavangerRobot => null()
    class(SavedCaptureGenericProfileDataWorkerType), pointer :: f_savedCaptureGenericProfileDataWorkerType => null()
  contains
    procedure :: jm_setThread_1 => SavedCaptureImagesWorker_jm_setThread_1
    procedure :: jm_isRunning_0 => SavedCaptureImagesWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => SavedCaptureImagesWorker_jm_setRunning_1
    procedure :: jm_run_0 => SavedCaptureImagesWorker_jm_run_0
  end type

  ! SavedCaptureImagesWorker used as a CaptureWorkerInterface
  type, extends(CaptureWorkerInterface) :: SavedCaptureImagesWorker_jas_CaptureWorkerInterface
    class(SavedCaptureImagesWorker), pointer :: jtarget => null()
  end type

  integer(8), save :: SavedCaptureImagesWorker_jcell_index
  logical, save :: SavedCaptureImagesWorker_jset_index = .false.

contains

  function SavedCaptureImagesWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SavedCaptureImagesWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SavedCaptureImagesWorker)
      jresult => object
    class is (SavedCaptureImagesWorker_jas_CaptureWorkerInterface)
      jresult => object%jtarget
    end select
  end function

  function SavedCaptureImagesWorker_jas_CaptureWorkerInterface_jnew(object) result(jresult)
    class(SavedCaptureImagesWorker), target :: object
    class(SavedCaptureImagesWorker_jas_CaptureWorkerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SavedCaptureImagesWorker'
    jresult%jtarget => object
  end function

  function SavedCaptureImagesWorker_jstatic_index() result(jresult)
    integer(8) :: jresult
    if (.not. SavedCaptureImagesWorker_jset_index) then
      SavedCaptureImagesWorker_jset_index = .true.
    end if
    jresult = SavedCaptureImagesWorker_jcell_index
  end function

  subroutine SavedCaptureImagesWorker_jsetstatic_index(jvalue)
    integer(8), value :: jvalue
    SavedCaptureImagesWorker_jset_index = .true.
    SavedCaptureImagesWorker_jcell_index = jvalue
  end subroutine

  recursive function SavedCaptureImagesWorker_jnew_1(j_savedCaptureGenericProfileDataWorkerType) result(this)
    class(SavedCaptureGenericProfileDataWorkerType), target, optional :: j_savedCaptureGenericProfileDataWorkerType
    class(SavedCaptureImagesWorker), pointer :: this
    allocate(this)
    this%jclass = 'SavedCaptureImagesWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_savedCaptureGenericProfileDataWorkerType => j_savedCaptureGenericProfileDataWorkerType
        this%f_screenScavangerRobot => ScreenScavangerRobot_jnew_0()
        call SavedCaptureImagesWorker_jsetstatic_index(ProcessingFrameIndexFactory_jm_next_0())
  end function

  recursive subroutine SavedCaptureImagesWorker_jm_setThread_1(this, j_thread)
    class(SavedCaptureImagesWorker), target :: this
    class(Thread), target, optional :: j_thread
    continue
  end subroutine

  recursive function SavedCaptureImagesWorker_jm_isRunning_0(this) result(jresult)
    class(SavedCaptureImagesWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine SavedCaptureImagesWorker_jm_setRunning_1(this, j_running)
    class(SavedCaptureImagesWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine SavedCaptureImagesWorker_jm_run_0(this)
    class(SavedCaptureImagesWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    integer(8) :: j_frame
    class(StringMaker), pointer :: j_filePathStringBuffer
    character(len=:), allocatable :: j_filePath
    class(File), pointer :: j_file
    class(BufferedImage), pointer :: j_bufferedImage
    class(CapturedImageWorkerResultsEvent), pointer :: j_capturedImageEvent
    class(MediaDataFactory), pointer :: jtemp1
    class(CacheInterface), pointer :: jtemp2
    class(CommonLabels), pointer :: jtemp3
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
                j_frame = SavedCaptureImagesWorker_jstatic_index()
                j_filePathStringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_filePathStringBuffer%jm_append_1(this%f_savedCaptureGenericProfileDataWorkerType%jm_getPath_0())
                jdiscardRef => j_filePathStringBuffer%jm_append_1(LongUtil_jm_fillIn_1(JR_toString(j_frame)))
                jtemp1 => MediaDataFactory_jm_getInstance_0()
                jdiscardRef => j_filePathStringBuffer%jm_append_1(jtemp1%f_JPG%jm_getExtension_0())
                j_filePath = j_filePathStringBuffer%jm_toString_0()
                call this%f_logUtil%jm_putF_3(('Loading Image File Path: ' // j_filePath), this, this%f_commonStrings%f_RUN)
                j_file => File_jnew_1(j_filePath)
                if (j_file%jm_isFile_0()) then
                    j_bufferedImage => ImageIO_jm_read_1(j_file)
                    call SavedCaptureImagesWorker_jsetstatic_index(SavedCaptureImagesWorker_jstatic_index() + 1)
                    jtemp2 => CapturedBufferedImagesCacheSingleton_jm_getInstance_0()
                    call jtemp2%jm_add_1(BufferedImageFrameCacheable_jnew_2(j_bufferedImage, j_frame))
                    j_capturedImageEvent => CapturedImageWorkerResultsEvent_jnew_3(this, j_frame, j_bufferedImage)
                    call this%jm_fireEvent_1(j_capturedImageEvent)
                else
                    call this%f_logUtil%jm_putF_3(('Could Not Load File: ' // j_filePath), this, this%f_commonStrings%f_RUN)
                end if
                jtemp3 => CommonLabels_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3((jtemp3%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
                call this%jm_setRunning_1(.false.)
            end do
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module SavedCaptureImagesWorker_m

