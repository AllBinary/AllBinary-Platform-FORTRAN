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
! package org.allbinary.media.image.comparison
module ImageComparisonWorker_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CapturedImageWorkerResultsEvent_m
  use CapturedImageWorkerResultsListener_m
  use LogUtil_m
  use StringMaker_m
  use AllBinaryEventObject_m
  use BasicEventHandler_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use Long_m
  use ImageComparatorConstraintsInterface_m
  use ImageComparator_m
  use ImageComparisonResult_m
  use ImageComparisonResultFrameCacheable_m
  use ImageComparisonResultCacheSingleton_m
  use ImageComparisonResultsEvent_m
  use CacheInterface_m
  implicit none

  type, extends(BasicEventHandler) :: ImageComparisonWorker
    class(BasicArrayList), pointer :: f_bufferedImageVector => null()
    class(ImageComparatorConstraintsInterface), pointer :: f_imageComparatorConstraintsInterface => null()
    class(ImageComparator), pointer :: f_imageComparator => null()
    logical :: f_running = .false.
    integer(4) :: f_index2 = 0
  contains
    procedure :: jm_isRunning_0 => ImageComparisonWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => ImageComparisonWorker_jm_setRunning_1
    procedure :: jm_onCaptureEvent_1 => ImageComparisonWorker_jm_onCaptureEvent_1
    procedure :: jm_onEvent_1 => ImageComparisonWorker_jm_onEvent_1
    procedure :: jm_run_0 => ImageComparisonWorker_jm_run_0
  end type

  ! ImageComparisonWorker used as a CapturedImageWorkerResultsListener
  type, extends(CapturedImageWorkerResultsListener) :: ImageComparisonWorker_jas_CapturedImageWorkerResultsListener
    class(ImageComparisonWorker), pointer :: jtarget => null()
  contains
    procedure :: jm_onCaptureEvent_1 => ImageComparisonWorker_jas_CapturedImageWorkerResultsLi_784001b1
  end type


contains

  function ImageComparisonWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonWorker)
      jresult => object
    class is (ImageComparisonWorker_jas_CapturedImageWorkerResultsListener)
      jresult => object%jtarget
    end select
  end function

  function ImageComparisonWorker_jas_CapturedImageWorkerResultsLi_47b49226(object) result(jresult)
    class(ImageComparisonWorker), target :: object
    class(ImageComparisonWorker_jas_CapturedImageWorkerResultsListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ImageComparisonWorker'
    jresult%jtarget => object
  end function

  recursive subroutine ImageComparisonWorker_jas_CapturedImageWorkerResultsLi_784001b1(this, j_capturedimageworkerresultsevent)
    class(ImageComparisonWorker_jas_CapturedImageWorkerResultsListener), target :: this
    class(CapturedImageWorkerResultsEvent), target, optional :: j_capturedimageworkerresultsevent
    call this%jtarget%jm_onCaptureEvent_1(j_capturedimageworkerresultsevent)
  end subroutine

  recursive function ImageComparisonWorker_jnew_1(j_imageComparatorConstraintsInterface) result(this)
    class(ImageComparatorConstraintsInterface), target, optional :: j_imageComparatorConstraintsInterface
    class(ImageComparisonWorker), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_bufferedImageVector => BasicArrayListD_jnew_0()
    
    
    
    
        this%f_imageComparatorConstraintsInterface => j_imageComparatorConstraintsInterface
        this%f_imageComparator => ImageComparator_jnew_1(j_imageComparatorConstraintsInterface)
  end function

  recursive function ImageComparisonWorker_jm_isRunning_0(this) result(jresult)
    class(ImageComparisonWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine ImageComparisonWorker_jm_setRunning_1(this, j_running)
    class(ImageComparisonWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine ImageComparisonWorker_jm_onCaptureEvent_1(this, j_capturedImageWorkerResultsEvent)
    class(ImageComparisonWorker), target :: this
    class(CapturedImageWorkerResultsEvent), target, optional :: j_capturedImageWorkerResultsEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_bufferedImageVector%jm_add_1(j_capturedImageWorkerResultsEvent)
        if ((this%f_bufferedImageVector%jm_size_0() > 1)) then
            call this%jm_run_0()
        end if
  end subroutine

  recursive subroutine ImageComparisonWorker_jm_onEvent_1(this, j_allBinaryEventObject)
    class(ImageComparisonWorker), target :: this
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

  recursive subroutine ImageComparisonWorker_jm_run_0(this)
    class(ImageComparisonWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    type(JRef), allocatable :: j_capturedImageWorkerResultsEvent(:)
    class(ImageComparisonResult), pointer :: j_imageComparisonResult
    integer(8) :: j_frame
    class(ImageComparisonResultFrameCacheable), pointer :: j_imageComparisonResultFrameCacheable
    character(len=:), allocatable :: j_message
    class(CacheInterface), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(CommonLabels), pointer :: jtemp12
    logical :: jsc_N70927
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
            if (this%f_imageComparatorConstraintsInterface%jm_isFrameAllowed_1(this%f_index2)) then
                j_capturedImageWorkerResultsEvent = JR_newRefArray(2)
                j_capturedImageWorkerResultsEvent((0) + 1)%v => CapturedImageWorkerResultsEvent_jcast(this%f_bufferedImageVector%jm_get_1(0))
                j_capturedImageWorkerResultsEvent((1) + 1)%v => CapturedImageWorkerResultsEvent_jcast(this%f_bufferedImageVector%jm_get_1(1))
                associate (jstaticref1 => CapturedImageWorkerResultsEvent_jcast(j_capturedImageWorkerResultsEvent((0) + 1)%v))
                jsc_N70927 = this%f_imageComparatorConstraintsInterface%jm_isImageValid_1(jstaticref1%jm_getBufferedImage_0())
                end associate
                if (jsc_N70927) then
                    associate (jstaticref2 => CapturedImageWorkerResultsEvent_jcast(j_capturedImageWorkerResultsEvent((1) + 1)%v))
                    jsc_N70927 = this%f_imageComparatorConstraintsInterface%jm_isImageValid_1(jstaticref2%jm_getBufferedImage_0())
                    end associate
                end if
                if (jsc_N70927) then
                    associate (jstaticref3 => CapturedImageWorkerResultsEvent_jcast(j_capturedImageWorkerResultsEvent((0) + 1)%v))
                    associate (jstaticref4 => CapturedImageWorkerResultsEvent_jcast(j_capturedImageWorkerResultsEvent((1) + 1)%v))
                    j_imageComparisonResult => this%f_imageComparator%jm_compare_5(jstaticref3%jm_getBufferedImage_0(), jstaticref4%jm_getBufferedImage_0(), jstaticref3%jm_getFrame_0(), jstaticref4%jm_getFrame_0(), 0)
                    end associate
                    end associate
                    associate (jstaticref5 => CapturedImageWorkerResultsEvent_jcast(j_capturedImageWorkerResultsEvent((1) + 1)%v))
                    j_frame = jstaticref5%jm_getFrame_0()
                    end associate
                    j_imageComparisonResultFrameCacheable => ImageComparisonResultFrameCacheable_jnew_2(j_imageComparisonResult, j_frame)
                    jtemp1 => ImageComparisonResultCacheSingleton_jm_getInstance_0()
                    call jtemp1%jm_add_1(j_imageComparisonResultFrameCacheable)
                    call this%jm_fireEvent_1(ImageComparisonResultsEvent_jnew_2(this, j_imageComparisonResult))
                    jtemp6 => StringMaker_jnew_0()
                    jtemp5 => jtemp6%jm_append_1('Image Comparison Result: ')
                    jtemp4 => jtemp5%jm_append_1(j_imageComparisonResult%jm_toString_0())
                    jtemp3 => jtemp4%jm_append_1(' for frame: ')
                    jtemp2 => jtemp3%jm_appendlong_1(j_frame)
                    call this%f_logUtil%jm_putF_3(jtemp2%jm_toString_0(), this, this%f_commonStrings%f_RUN)
                else
                    call this%f_logUtil%jm_putF_3('An Image Was Not Valid: Image Worker Event Processing terminated', this, this%f_commonStrings%f_RUN)
                end if
            end if
            jdiscardBoolean = this%f_bufferedImageVector%jm_remove_1(0)
            this%f_index2 = this%f_index2 + 1
            jtemp11 => StringMaker_jnew_0()
            jtemp12 => CommonLabels_jm_getInstance_0()
            jtemp10 => jtemp11%jm_append_1('Frame: ')
            jtemp9 => jtemp10%jm_appendint_1(this%f_index2)
            jtemp8 => jtemp9%jm_append_1(jtemp12%f_ELAPSED)
            jtemp7 => jtemp8%jm_appendlong_1(j_timeHelper%jm_getElapsedTNT_0())
            j_message = jtemp7%jm_toString_0()
            call this%f_logUtil%jm_putF_3(j_message, this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.false.)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module ImageComparisonWorker_m

