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
module MotionRectanglesResultsEvent_m
  use JR_m
  use AllBinaryEventObject_m
  use Long_m
  use MotionRectangles_m
  implicit none

  type, extends(AllBinaryEventObject) :: MotionRectanglesResultsEvent
    integer(8) :: f_frame = 0_8
    class(MotionRectangles), pointer :: f_motionRectangles => null()
  contains
    procedure :: jm_getMotionRectangles_0 => MotionRectanglesResultsEvent_jm_getMotionRectangles_0
    procedure :: jm_setMotionRectangles_1 => MotionRectanglesResultsEvent_jm_setMotionRectangles_1
    procedure :: jm_getFrame_0 => MotionRectanglesResultsEvent_jm_getFrame_0
  end type


contains

  function MotionRectanglesResultsEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectanglesResultsEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectanglesResultsEvent)
      jresult => object
    end select
  end function

  recursive function MotionRectanglesResultsEvent_jnew_3(j_anyType, j_frame, j_motionRectangles) result(this)
    class(JObject), target, optional :: j_anyType
    integer(8), value :: j_frame
    class(MotionRectangles), target, optional :: j_motionRectangles
    class(MotionRectanglesResultsEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MotionRectanglesResultsEvent'
    
    
        continue ! super()
        this%f_frame = j_frame
        call this%jm_setMotionRectangles_1(j_motionRectangles)
  end function

  recursive function MotionRectanglesResultsEvent_jm_getMotionRectangles_0(this) result(jresult)
    class(MotionRectanglesResultsEvent), target :: this
    class(MotionRectangles), pointer :: jresult
        jresult => this%f_motionRectangles
        return
  end function

  recursive subroutine MotionRectanglesResultsEvent_jm_setMotionRectangles_1(this, j_motionRectangles)
    class(MotionRectanglesResultsEvent), target :: this
    class(MotionRectangles), target, optional :: j_motionRectangles
        this%f_motionRectangles => j_motionRectangles
  end subroutine

  recursive function MotionRectanglesResultsEvent_jm_getFrame_0(this) result(jresult)
    class(MotionRectanglesResultsEvent), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function
end module MotionRectanglesResultsEvent_m

