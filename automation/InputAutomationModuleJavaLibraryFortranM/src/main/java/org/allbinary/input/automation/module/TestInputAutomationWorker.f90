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
module TestInputAutomationWorker_m
  use JR_m
  use ScreenCaptureImagesWorker_m
  use ImageComparisonWorker_m
  use SaveImageComparisonWorker_m
  use MotionRectanglesWorker_m
  use SaveMotionRectanglesResultsWorker_m
  use TestInputForMotionRectanglesResultsWorker_m
  implicit none

  type, extends(JObject) :: TestInputAutomationWorker
    class(ScreenCaptureImagesWorker), pointer :: f_captureWorker => null()
    class(ImageComparisonWorker), pointer :: f_imageComparisonWorker => null()
    class(MotionRectanglesWorker), pointer :: f_motionRectanglesWorker => null()
    class(SaveImageComparisonWorker), pointer :: f_changedPixelsImageComparisonResultsWorker => null()
    class(SaveMotionRectanglesResultsWorker), pointer :: f_saveMotionRectanglesAsImagesWorker => null()
    class(TestInputForMotionRectanglesResultsWorker), pointer :: f_moveMouseToFirstMotionRectanglesResultsWorker => null()
  end type


contains

  function TestInputAutomationWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestInputAutomationWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestInputAutomationWorker)
      jresult => object
    end select
  end function

  recursive function TestInputAutomationWorker_jnew_0() result(this)
    class(TestInputAutomationWorker), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TestInputAutomationWorker'
    
    
    
    
    
    
        this%f_captureWorker => ScreenCaptureImagesWorker_jnew_0()
        this%f_changedPixelsImageComparisonResultsWorker => SaveImageComparisonWorker_jnew_0()
        this%f_saveMotionRectanglesAsImagesWorker => SaveMotionRectanglesResultsWorker_jnew_0()
        this%f_moveMouseToFirstMotionRectanglesResultsWorker => TestInputForMotionRectanglesResultsWorker_jnew_0()
        call this%f_motionRectanglesWorker%jm_addListenerInterface_1(this%f_saveMotionRectanglesAsImagesWorker)
        call this%f_motionRectanglesWorker%jm_addListenerInterface_1(this%f_moveMouseToFirstMotionRectanglesResultsWorker)
        call this%f_imageComparisonWorker%jm_addListenerInterface_1(this%f_changedPixelsImageComparisonResultsWorker)
        call this%f_imageComparisonWorker%jm_addListenerInterface_1(this%f_motionRectanglesWorker)
        call this%f_captureWorker%jm_addListenerInterface_1(this%f_imageComparisonWorker)
  end function
end module TestInputAutomationWorker_m

