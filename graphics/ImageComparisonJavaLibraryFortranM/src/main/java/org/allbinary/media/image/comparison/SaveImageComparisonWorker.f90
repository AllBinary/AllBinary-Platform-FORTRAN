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
module SaveImageComparisonWorker_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use ImageComparisonResultsListener_m
  use ImageComparisonResultsEvent_m
  use ImageComparisonResult_m
  use ComparisonImageInputOutput_m
  implicit none

  type, extends(ImageComparisonResultsListener) :: SaveImageComparisonWorker
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    logical :: f_running = .false.
    class(BasicArrayList), pointer :: f_imageComparisonInfoVector => null()
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => SaveImageComparisonWorker_jm_onImageComparisonResultsEvent_1
    procedure :: jm_onEvent_1 => SaveImageComparisonWorker_jm_onEvent_1
    procedure :: jm_isRunning_0 => SaveImageComparisonWorker_jm_isRunning_0
    procedure :: jm_setRunning_1 => SaveImageComparisonWorker_jm_setRunning_1
    procedure :: jm_run_0 => SaveImageComparisonWorker_jm_run_0
  end type


contains

  function SaveImageComparisonWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SaveImageComparisonWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SaveImageComparisonWorker)
      jresult => object
    end select
  end function

  recursive function SaveImageComparisonWorker_jnew_0() result(this)
    class(SaveImageComparisonWorker), pointer :: this
    allocate(this)
    this%jclass = 'SaveImageComparisonWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_imageComparisonInfoVector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive subroutine SaveImageComparisonWorker_jm_onImageComparisonResultsEvent_1(this, j_imageComparisonResultsEvent)
    class(SaveImageComparisonWorker), target :: this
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

  recursive subroutine SaveImageComparisonWorker_jm_onEvent_1(this, j_eventObject)
    class(SaveImageComparisonWorker), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onImageComparisonResultsEvent_1(ImageComparisonResultsEvent_jcast(j_eventObject))
  end subroutine

  recursive function SaveImageComparisonWorker_jm_isRunning_0(this) result(jresult)
    class(SaveImageComparisonWorker), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine SaveImageComparisonWorker_jm_setRunning_1(this, j_running)
    class(SaveImageComparisonWorker), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive subroutine SaveImageComparisonWorker_jm_run_0(this)
    class(SaveImageComparisonWorker), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(ImageComparisonResultsEvent), pointer :: j_imageComparisonResultsEvent
    class(ImageComparisonResult), pointer :: j_imageComparisonInfo
    class(ComparisonImageInputOutput), pointer :: jtemp1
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
            j_imageComparisonResultsEvent => ImageComparisonResultsEvent_jcast(this%f_imageComparisonInfoVector%jm_get_1(0))
            j_imageComparisonInfo => j_imageComparisonResultsEvent%jm_getImageComparisonResult_0()
            call this%f_logUtil%jm_putF_3(j_imageComparisonInfo%jm_toString_0(), this, this%f_commonStrings%f_RUN)
            jtemp1 => ComparisonImageInputOutput_jnew_0()
            call jtemp1%jm_save_2(j_imageComparisonInfo, j_imageComparisonInfo%jm_getFrameTwo_0())
            jdiscardBoolean = this%f_imageComparisonInfoVector%jm_remove_1(j_imageComparisonInfo)
            jtemp2 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp2%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module SaveImageComparisonWorker_m

