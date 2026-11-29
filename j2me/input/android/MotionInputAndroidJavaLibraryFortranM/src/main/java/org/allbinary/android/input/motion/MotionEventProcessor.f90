!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion
module MotionEventProcessor_m
  use JR_m
  use MotionEvent_m
  implicit none

  type, extends(JObject) :: MotionEventProcessor
  contains
    procedure :: jm_process_1 => MotionEventProcessor_jm_process_1
  end type


contains

  function MotionEventProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionEventProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionEventProcessor)
      jresult => object
    end select
  end function

  recursive function MotionEventProcessor_jnew_0() result(this)
    class(MotionEventProcessor), pointer :: this
    allocate(this)
    this%jclass = 'MotionEventProcessor'
        continue
  end function

  recursive subroutine MotionEventProcessor_jm_process_1(this, j_motionEvent)
    class(MotionEventProcessor), target :: this
    class(MotionEvent), target, optional :: j_motionEvent
    continue
  end subroutine
end module MotionEventProcessor_m

