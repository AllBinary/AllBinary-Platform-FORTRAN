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
module BaseGameInputMotionEventProcessor_m
  use JR_m
  use MotionEvent_m
  use BasicMotionGesturesHandler_m
  use GameMotionGestureListener_m
  use MotionGestureReceiveInterfaceFactory_m
  use CommonStrings_m
  use MotionEventProcessor_m
  implicit none

  type, extends(MotionEventProcessor) :: BaseGameInputMotionEventProcessor
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GameMotionGestureListener), pointer :: f_gameMotionGestureListener => null()
  contains
    procedure :: jm_process_1 => BaseGameInputMotionEventProcessor_jm_process_1
    procedure :: jm_addListener_0 => BaseGameInputMotionEventProcessor_jm_addListener_0
  end type


contains

  function BaseGameInputMotionEventProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseGameInputMotionEventProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseGameInputMotionEventProcessor)
      jresult => object
    end select
  end function

  recursive function BaseGameInputMotionEventProcessor_jnew_0() result(this)
    class(BaseGameInputMotionEventProcessor), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BaseGameInputMotionEventProcessor'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_gameMotionGestureListener => GameMotionGestureListener_jnew_1(MotionGestureReceiveInterfaceFactory_jm_getInstance_0())
        call this%jm_addListener_0()
  end function

  recursive subroutine BaseGameInputMotionEventProcessor_jm_process_1(this, j_motionEvent)
    class(BaseGameInputMotionEventProcessor), target :: this
    class(MotionEvent), target, optional :: j_motionEvent
    continue
  end subroutine

  recursive subroutine BaseGameInputMotionEventProcessor_jm_addListener_0(this)
    class(BaseGameInputMotionEventProcessor), target :: this
    class(BasicMotionGesturesHandler), pointer :: j_motionGesturesHandler
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_motionGesturesHandler => BasicMotionGesturesHandler_jm_getInstance_0()
        call j_motionGesturesHandler%jm_addListenerInterface_1(this%f_gameMotionGestureListener)
  end subroutine
end module BaseGameInputMotionEventProcessor_m

function BaseGameInputMotionEventProcessor_jnew_0_jext() result(this)
  use BaseGameInputMotionEventProcessor_m, only: JObject, BaseGameInputMotionEventProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BaseGameInputMotionEventProcessor_jnew_0()
end function

