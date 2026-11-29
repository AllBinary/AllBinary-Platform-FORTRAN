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
module MotionRectanglesWorker_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use BasicEventHandler_m
  use ImageComparisonResult_m
  use ImageComparisonResultsEvent_m
  use ImageComparisonResultsListener_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use MotionRectangleConstraintsInterface_m
  use AllMotionRectangles_m
  use AllMotionRectanglesResultsCacheSingleton_m
  use MotionRectanglesResultsFrameCacheable_m
  use ConsolidateMotionRectangles_m
  use ConsolidatedMotionRectanglesResultsCacheSingleton_m
  use ConstrainedMotionRectangles_m
  use ConstrainedMotionRectanglesResultsCacheSingleton_m
  use MotionRectanglesResultsEvent_m
  use MotionRectangles_m
  use CacheInterface_m
  implicit none

  type, extends(BasicEventHandler) :: MotionRectanglesWorker
    class(BasicArrayList), pointer :: f_imageComparisonInfoVector => null()
    class(MotionRectangleConstraintsInterface), pointer :: f_motionRectangleConstraintsInterface => null()
    integer(8) :: f_index = 0_8
    logical :: f_running = .false.
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => MotionRectanglesWorker_jm_onImageComparisonResultsEvent_1
    procedure :: jm_onEvent_1 => MotionRectanglesWorker_jm_onEvent_1
    procedure :: jm_isRunning_0 => MotionRectanglesWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => MotionRectanglesWorker_jm_setRunning_1
    procedure :: jm_run_0 => MotionRectanglesWorker_jm_run_0
  end type

  ! MotionRectanglesWorker used as a ImageComparisonResultsListener
  type, extends(ImageComparisonResultsListener) :: MotionRectanglesWorker_jas_ImageComparisonResultsListener
    class(MotionRectanglesWorker), pointer :: jtarget => null()
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => MotionRectanglesWorker_jas_ImageComparisonResultsListe_fe5e98ae
  end type


contains

  function MotionRectanglesWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectanglesWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectanglesWorker)
      jresult => object
    class is (MotionRectanglesWorker_jas_ImageComparisonResultsListener)
      jresult => object%jtarget
    end select
  end function

  function MotionRectanglesWorker_jas_ImageComparisonResultsListener_jnew(object) result(jresult)
    class(MotionRectanglesWorker), target :: object
    class(MotionRectanglesWorker_jas_ImageComparisonResultsListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MotionRectanglesWorker'
    jresult%jtarget => object
  end function

  recursive subroutine MotionRectanglesWorker_jas_ImageComparisonResultsListe_fe5e98ae(this, j_imageComparisonResultsEvent)
    class(MotionRectanglesWorker_jas_ImageComparisonResultsListener), target :: this
    class(ImageComparisonResultsEvent), target, optional :: j_imageComparisonResultsEvent
    call this%jtarget%jm_onImageComparisonResultsEvent_1(j_imageComparisonResultsEvent)
  end subroutine

  recursive function MotionRectanglesWorker_jnew_1(j_motionRectangleConstraintsInterface) result(this)
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
    class(MotionRectanglesWorker), pointer :: this
    allocate(this)
    this%jclass = 'MotionRectanglesWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageComparisonInfoVector => BasicArrayListD_jnew_0()
    
    
    
        this%f_motionRectangleConstraintsInterface => j_motionRectangleConstraintsInterface
  end function

  recursive subroutine MotionRectanglesWorker_jm_onImageComparisonResultsEvent_1(this, j_imageComparisonResultsEvent)
    class(MotionRectanglesWorker), target :: this
    class(ImageComparisonResultsEvent), target, optional :: j_imageComparisonResultsEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_imageComparisonInfoVector%jm_add_1(j_imageComparisonResultsEvent)
        call this%jm_run_0()
  end subroutine

  recursive subroutine MotionRectanglesWorker_jm_onEvent_1(this, j_allBinaryEventObject)
    class(MotionRectanglesWorker), target :: this
    class(AllBinaryEventObject), target, optional :: j_allBinaryEventObject
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onImageComparisonResultsEvent_1(ImageComparisonResultsEvent_jcast(j_allBinaryEventObject))
  end subroutine

  recursive function MotionRectanglesWorker_jm_isRunning_0(this) result(jresult)
    class(MotionRectanglesWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine MotionRectanglesWorker_jm_setRunning_1(this, j_running)
    class(MotionRectanglesWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine MotionRectanglesWorker_jm_run_0(this)
    class(MotionRectanglesWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(ImageComparisonResultsEvent), pointer :: j_imageComparisonResultsEvent
    class(ImageComparisonResult), pointer :: j_imageComparisonInfo
    class(AllMotionRectangles), pointer :: j_allMotionRectangles
    class(ConsolidateMotionRectangles), pointer :: j_consolidatedMotionRectangles
    class(ConstrainedMotionRectangles), pointer :: j_constrainedMotionRectangles
    class(CacheInterface), pointer :: jtemp1
    class(CacheInterface), pointer :: jtemp2
    class(CacheInterface), pointer :: jtemp3
    class(CommonLabels), pointer :: jtemp4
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
            j_imageComparisonResultsEvent => ImageComparisonResultsEvent_jcast(this%f_imageComparisonInfoVector%jm_get_1(0))
            j_imageComparisonInfo => ImageComparisonResult_jcast(j_imageComparisonResultsEvent%jm_getImageComparisonResult_0())
            call this%f_logUtil%jm_putF_3(j_imageComparisonInfo%jm_toString_0(), this, this%f_commonStrings%f_RUN)
            j_allMotionRectangles => AllMotionRectangles_jnew_1(j_imageComparisonInfo)
            jtemp1 => AllMotionRectanglesResultsCacheSingleton_jm_getInstance_0()
            call jtemp1%jm_add_1(MotionRectanglesResultsFrameCacheable_jnew_2(j_allMotionRectangles, j_imageComparisonInfo%jm_getFrameTwo_0()))
            j_consolidatedMotionRectangles => ConsolidateMotionRectangles_jnew_1(j_allMotionRectangles)
            jtemp2 => ConsolidatedMotionRectanglesResultsCacheSingleton_jm_g_7208c2d5()
            call jtemp2%jm_add_1(MotionRectanglesResultsFrameCacheable_jnew_2(j_consolidatedMotionRectangles, j_imageComparisonInfo%jm_getFrameTwo_0()))
            j_constrainedMotionRectangles => ConstrainedMotionRectangles_jnew_2(this%f_motionRectangleConstraintsInterface, j_consolidatedMotionRectangles)
            call j_constrainedMotionRectangles%jm_applyMotionRectangleConstraints_1(j_consolidatedMotionRectangles)
            jtemp3 => ConstrainedMotionRectanglesResultsCacheSingleton_jm_ge_b5daf6b0()
            call jtemp3%jm_add_1(MotionRectanglesResultsFrameCacheable_jnew_2(j_constrainedMotionRectangles, j_imageComparisonInfo%jm_getFrameTwo_0()))
            call this%jm_fireEvent_1(MotionRectanglesResultsEvent_jnew_3(this, j_imageComparisonInfo%jm_getFrameTwo_0(), MotionRectangles_jcast(j_constrainedMotionRectangles)))
            jdiscardBoolean = this%f_imageComparisonInfoVector%jm_remove_1(j_imageComparisonResultsEvent)
            this%f_index = this%f_index + 1
            jtemp4 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp4%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.false.)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module MotionRectanglesWorker_m

