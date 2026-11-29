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
! package org.allbinary.media.image.search
module ImageComparisonSearchWorker_m
  use JR_m
  use BufferedImage_m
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
  use ImageComparisonSearchConstraintsInterface_m
  implicit none

  type, extends(BasicEventHandler) :: ImageComparisonSearchWorker
    class(BasicArrayList), pointer :: f_imageComparisonInfoVector => null()
    integer(8) :: f_index = 0_8
    logical :: f_running = .false.
    class(ImageComparisonSearchConstraintsInterface), pointer :: f_imageSearchConstraintsInterface => null()
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => ImageComparisonSearchWorker_jm_onImageComparisonResultsEvent_1
    procedure :: jm_onEvent_1 => ImageComparisonSearchWorker_jm_onEvent_1
    procedure :: jm_isRunning_0 => ImageComparisonSearchWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => ImageComparisonSearchWorker_jm_setRunning_1
    procedure :: jm_run_0 => ImageComparisonSearchWorker_jm_run_0
  end type

  ! ImageComparisonSearchWorker used as a ImageComparisonResultsListener
  type, extends(ImageComparisonResultsListener) :: ImageComparisonSearchWorker_jas_ImageComparisonResultsListener
    class(ImageComparisonSearchWorker), pointer :: jtarget => null()
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => ImageComparisonSearchWorker_jas_ImageComparisonResults_ed9042c0
  end type


contains

  function ImageComparisonSearchWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonSearchWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonSearchWorker)
      jresult => object
    class is (ImageComparisonSearchWorker_jas_ImageComparisonResultsListener)
      jresult => object%jtarget
    end select
  end function

  function ImageComparisonSearchWorker_jas_ImageComparisonResults_87f49037(object) result(jresult)
    class(ImageComparisonSearchWorker), target :: object
    class(ImageComparisonSearchWorker_jas_ImageComparisonResultsListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ImageComparisonSearchWorker'
    jresult%jtarget => object
  end function

  recursive subroutine ImageComparisonSearchWorker_jas_ImageComparisonResults_ed9042c0(this, j_imageComparisonResultsEvent)
    class(ImageComparisonSearchWorker_jas_ImageComparisonResultsListener), target :: this
    class(ImageComparisonResultsEvent), target, optional :: j_imageComparisonResultsEvent
    call this%jtarget%jm_onImageComparisonResultsEvent_1(j_imageComparisonResultsEvent)
  end subroutine

  recursive function ImageComparisonSearchWorker_jnew_1(j_imageSearchConstraintsInterface) result(this)
    class(ImageComparisonSearchConstraintsInterface), target, optional :: j_imageSearchConstraintsInterface
    class(ImageComparisonSearchWorker), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonSearchWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
        this%f_imageComparisonInfoVector => BasicArrayListD_jnew_0()
        this%f_imageSearchConstraintsInterface => j_imageSearchConstraintsInterface
  end function

  recursive subroutine ImageComparisonSearchWorker_jm_onImageComparisonResultsEvent_1(this, j_imageComparisonResultsEvent)
    class(ImageComparisonSearchWorker), target :: this
    class(ImageComparisonResultsEvent), target, optional :: j_imageComparisonResultsEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_imageComparisonInfoVector%jm_add_1(j_imageComparisonResultsEvent%jm_getImageComparisonResult_0())
        call this%jm_run_0()
  end subroutine

  recursive subroutine ImageComparisonSearchWorker_jm_onEvent_1(this, j_allBinaryEventObject)
    class(ImageComparisonSearchWorker), target :: this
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

  recursive function ImageComparisonSearchWorker_jm_isRunning_0(this) result(jresult)
    class(ImageComparisonSearchWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine ImageComparisonSearchWorker_jm_setRunning_1(this, j_running)
    class(ImageComparisonSearchWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine ImageComparisonSearchWorker_jm_run_0(this)
    class(ImageComparisonSearchWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(ImageComparisonResult), pointer :: j_imageComparisonInfo
    class(BufferedImage), pointer :: j_latestBufferedImage
    class(CommonLabels), pointer :: jtemp1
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
            j_imageComparisonInfo => ImageComparisonResult_jcast(this%f_imageComparisonInfoVector%jm_get_1(0))
            call this%f_logUtil%jm_putF_3(j_imageComparisonInfo%jm_toString_0(), this, this%f_commonStrings%f_RUN)
            associate (jstaticref1 => j_imageComparisonInfo%jm_getBufferedImages_0())
            j_latestBufferedImage => jstaticref1((1) + 1)
            end associate
            jdiscardBoolean = this%f_imageComparisonInfoVector%jm_remove_1(j_imageComparisonInfo)
            this%f_index = this%f_index + 1
            jtemp1 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp1%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.false.)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module ImageComparisonSearchWorker_m

