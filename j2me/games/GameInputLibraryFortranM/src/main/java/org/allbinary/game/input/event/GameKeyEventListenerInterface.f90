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
! package org.allbinary.game.input.event
module GameKeyEventListenerInterface_m
  use JR_m
  use DownGameKeyEventListenerInterface_m
  use UpGameKeyEventListenerInterface_m
  use PressGameKeyEventListenerInterface_m
  use GameKeyEvent_m
  implicit none

  type, extends(DownGameKeyEventListenerInterface) :: GameKeyEventListenerInterface
  contains
    procedure :: jm_onUpGameKeyEvent_1 => GameKeyEventListenerInterface_jm_onUpGameKeyEvent_1
    procedure :: jm_onPressGameKeyEvent_1 => GameKeyEventListenerInterface_jm_onPressGameKeyEvent_1
  end type

  ! GameKeyEventListenerInterface used as a UpGameKeyEventListenerInterface
  type, extends(UpGameKeyEventListenerInterface) :: GameKeyEventListenerInterface_jas_UpGameKeyEventListen_721371b3
    class(GameKeyEventListenerInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_onUpGameKeyEvent_1 => GameKeyEventListenerInterface_jas_UpGameKeyEventListen_8a103469
  end type

  ! GameKeyEventListenerInterface used as a PressGameKeyEventListenerInterface
  type, extends(PressGameKeyEventListenerInterface) :: GameKeyEventListenerInterface_jas_PressGameKeyEventLis_d9149ddf
    class(GameKeyEventListenerInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_onPressGameKeyEvent_1 => GameKeyEventListenerInterface_jas_PressGameKeyEventLis_2858c127
  end type


contains

  function GameKeyEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameKeyEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameKeyEventListenerInterface)
      jresult => object
    class is (GameKeyEventListenerInterface_jas_UpGameKeyEventListen_721371b3)
      jresult => object%jtarget
    class is (GameKeyEventListenerInterface_jas_PressGameKeyEventLis_d9149ddf)
      jresult => object%jtarget
    end select
  end function

  function GameKeyEventListenerInterface_jas_UpGameKeyEventListen_ec4b3802(object) result(jresult)
    class(GameKeyEventListenerInterface), target :: object
    class(GameKeyEventListenerInterface_jas_UpGameKeyEventListen_721371b3), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GameKeyEventListenerInterface'
    jresult%jtarget => object
  end function

  recursive subroutine GameKeyEventListenerInterface_jas_UpGameKeyEventListen_8a103469(this, j_gameKeyEvent)
    class(GameKeyEventListenerInterface_jas_UpGameKeyEventListen_721371b3), target :: this
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    call this%jtarget%jm_onUpGameKeyEvent_1(j_gameKeyEvent)
  end subroutine

  function GameKeyEventListenerInterface_jas_PressGameKeyEventLis_1e3ac756(object) result(jresult)
    class(GameKeyEventListenerInterface), target :: object
    class(GameKeyEventListenerInterface_jas_PressGameKeyEventLis_d9149ddf), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GameKeyEventListenerInterface'
    jresult%jtarget => object
  end function

  recursive subroutine GameKeyEventListenerInterface_jas_PressGameKeyEventLis_2858c127(this, j_gameKeyEvent)
    class(GameKeyEventListenerInterface_jas_PressGameKeyEventLis_d9149ddf), target :: this
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    call this%jtarget%jm_onPressGameKeyEvent_1(j_gameKeyEvent)
  end subroutine

  function GameKeyEventListenerInterface_jnew_0() result(this)
    class(GameKeyEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'GameKeyEventListenerInterface'
  end function

  recursive subroutine GameKeyEventListenerInterface_jm_onUpGameKeyEvent_1(this, j_gameKeyEvent)
    class(GameKeyEventListenerInterface), target :: this
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    error stop 'AbstractMethodError: GameKeyEventListenerInterface.onUpGameKeyEvent'
  end subroutine

  recursive subroutine GameKeyEventListenerInterface_jm_onPressGameKeyEvent_1(this, j_gameKeyEvent)
    class(GameKeyEventListenerInterface), target :: this
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    error stop 'AbstractMethodError: GameKeyEventListenerInterface.onPressGameKeyEvent'
  end subroutine
end module GameKeyEventListenerInterface_m

