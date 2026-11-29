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
module MotionRectanglesResultsListener_m
  use JR_m
  use BasicEventListenerInterface_m
  use MotionRectanglesResultsEvent_m
  implicit none

  type, extends(BasicEventListenerInterface) :: MotionRectanglesResultsListener
  contains
    procedure :: jm_onMotionRectanglesImageComparisonResultsEvent_1 => MotionRectanglesResultsListener_jm_onMotionRectanglesI_321008b4
  end type


contains

  function MotionRectanglesResultsListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectanglesResultsListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectanglesResultsListener)
      jresult => object
    end select
  end function

  function MotionRectanglesResultsListener_jnew_0() result(this)
    class(MotionRectanglesResultsListener), pointer :: this
    allocate(this)
    this%jclass = 'MotionRectanglesResultsListener'
  end function

  recursive subroutine MotionRectanglesResultsListener_jm_onMotionRectanglesI_321008b4(this, j_motionRectanglesImageComparisonResultsEvent)
    class(MotionRectanglesResultsListener), target :: this
    class(MotionRectanglesResultsEvent), target, optional :: j_motionRectanglesImageComparisonResultsEvent
    error stop 'AbstractMethodError: MotionRectanglesResultsListener.onMotionRectanglesImageComparisonResultsEvent'
  end subroutine
end module MotionRectanglesResultsListener_m

