! Generated Code Do Not Modify
! package org.allbinary.view
module AllBinaryMidletViewInterface_m
  use JR_m
  use GameInitializedListenerInterface_m
  use DemoGameMidletEventListener_m
  use MidletCompositeInterface_m
  use EmulatorViewInterface_m
  use Displayable_m
  use MIDlet_m
  use DemoGameMidletEvent_m
  use AllBinaryEventObject_m
  use GameInitializedEvent_m
  implicit none

  type, extends(MidletCompositeInterface) :: AllBinaryMidletViewInterface
  contains
    procedure :: jm_onResume_0 => AllBinaryMidletViewInterface_jm_onResume_0
    procedure :: jm_onPause_0 => AllBinaryMidletViewInterface_jm_onPause_0
    procedure :: jm_onDestroy_0 => AllBinaryMidletViewInterface_jm_onDestroy_0
    procedure :: jm_onEmulatorInitComplete_1 => AllBinaryMidletViewInterface_jm_onEmulatorInitComplete_1
    procedure :: jm_onSetDisplayable_1 => AllBinaryMidletViewInterface_jm_onSetDisplayable_1
    procedure :: jm_setMidlet_1 => AllBinaryMidletViewInterface_jm_setMidlet_1
    procedure :: jm_onDemoGameMidletEvent_1 => AllBinaryMidletViewInterface_jm_onDemoGameMidletEvent_1
    procedure :: jm_onDemoStart_0 => AllBinaryMidletViewInterface_jm_onDemoStart_0
    procedure :: jm_onGameStart_0 => AllBinaryMidletViewInterface_jm_onGameStart_0
    procedure :: jm_onEvent_1 => AllBinaryMidletViewInterface_jm_onEvent_1
    procedure :: jm_onGameInitialized_1 => AllBinaryMidletViewInterface_jm_onGameInitialized_1
  end type

  ! AllBinaryMidletViewInterface used as a EmulatorViewInterface
  type, extends(EmulatorViewInterface) :: AllBinaryMidletViewInterface_jas_EmulatorViewInterface
    class(AllBinaryMidletViewInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_onEmulatorInitComplete_1 => AllBinaryMidletViewInterface_jas_EmulatorViewInterface_f1dd4148
    procedure :: jm_onSetDisplayable_1 => AllBinaryMidletViewInterface_jas_EmulatorViewInterface_3846b984
    procedure :: jm_setMidlet_1 => AllBinaryMidletViewInterface_jas_EmulatorViewInterface_87913d6e
  end type

  ! AllBinaryMidletViewInterface used as a DemoGameMidletEventListener
  type, extends(DemoGameMidletEventListener) :: AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener
    class(AllBinaryMidletViewInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_onDemoGameMidletEvent_1 => AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_97efdac5
    procedure :: jm_onDemoStart_0 => AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_eb5a8d31
    procedure :: jm_onGameStart_0 => AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_ca172042
  end type

  ! AllBinaryMidletViewInterface used as a GameInitializedListenerInterface
  type, extends(GameInitializedListenerInterface) :: AllBinaryMidletViewInterface_jas_GameInitializedListen_e27ad1e6
    class(AllBinaryMidletViewInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_onGameInitialized_1 => AllBinaryMidletViewInterface_jas_GameInitializedListen_57831c12
  end type


contains

  function AllBinaryMidletViewInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryMidletViewInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryMidletViewInterface)
      jresult => object
    class is (AllBinaryMidletViewInterface_jas_EmulatorViewInterface)
      jresult => object%jtarget
    class is (AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener)
      jresult => object%jtarget
    class is (AllBinaryMidletViewInterface_jas_GameInitializedListen_e27ad1e6)
      jresult => object%jtarget
    end select
  end function

  function AllBinaryMidletViewInterface_jas_EmulatorViewInterface_jnew(object) result(jresult)
    class(AllBinaryMidletViewInterface), target :: object
    class(AllBinaryMidletViewInterface_jas_EmulatorViewInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AllBinaryMidletViewInterface'
    jresult%jtarget => object
  end function

  recursive subroutine AllBinaryMidletViewInterface_jas_EmulatorViewInterface_f1dd4148(this, j_midletActivity)
    class(AllBinaryMidletViewInterface_jas_EmulatorViewInterface), target :: this
    class(JObject), target, optional :: j_midletActivity
    call this%jtarget%jm_onEmulatorInitComplete_1(j_midletActivity)
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jas_EmulatorViewInterface_3846b984(this, j_displayable)
    class(AllBinaryMidletViewInterface_jas_EmulatorViewInterface), target :: this
    class(Displayable), target, optional :: j_displayable
    call this%jtarget%jm_onSetDisplayable_1(j_displayable)
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jas_EmulatorViewInterface_87913d6e(this, j_midlet)
    class(AllBinaryMidletViewInterface_jas_EmulatorViewInterface), target :: this
    class(MIDlet), target, optional :: j_midlet
    call this%jtarget%jm_setMidlet_1(j_midlet)
  end subroutine

  function AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_6dc89552(object) result(jresult)
    class(AllBinaryMidletViewInterface), target :: object
    class(AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AllBinaryMidletViewInterface'
    jresult%jtarget => object
  end function

  recursive subroutine AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_97efdac5(this, j_demoGameMidletEvent)
    class(AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener), target :: this
    class(DemoGameMidletEvent), target, optional :: j_demoGameMidletEvent
    call this%jtarget%jm_onDemoGameMidletEvent_1(j_demoGameMidletEvent)
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_eb5a8d31(this)
    class(AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener), target :: this
    call this%jtarget%jm_onDemoStart_0()
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jas_DemoGameMidletEventLi_ca172042(this)
    class(AllBinaryMidletViewInterface_jas_DemoGameMidletEventListener), target :: this
    call this%jtarget%jm_onGameStart_0()
  end subroutine

  function AllBinaryMidletViewInterface_jas_GameInitializedListen_cc86ffaf(object) result(jresult)
    class(AllBinaryMidletViewInterface), target :: object
    class(AllBinaryMidletViewInterface_jas_GameInitializedListen_e27ad1e6), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AllBinaryMidletViewInterface'
    jresult%jtarget => object
  end function

  recursive subroutine AllBinaryMidletViewInterface_jas_GameInitializedListen_57831c12(this, j_gameInitializedEvent)
    class(AllBinaryMidletViewInterface_jas_GameInitializedListen_e27ad1e6), target :: this
    class(GameInitializedEvent), target, optional :: j_gameInitializedEvent
    call this%jtarget%jm_onGameInitialized_1(j_gameInitializedEvent)
  end subroutine

  function AllBinaryMidletViewInterface_jnew_0() result(this)
    class(AllBinaryMidletViewInterface), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryMidletViewInterface'
  end function

  recursive subroutine AllBinaryMidletViewInterface_jm_onResume_0(this)
    class(AllBinaryMidletViewInterface), target :: this
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onResume'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onPause_0(this)
    class(AllBinaryMidletViewInterface), target :: this
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onPause'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onDestroy_0(this)
    class(AllBinaryMidletViewInterface), target :: this
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onDestroy'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onEmulatorInitComplete_1(this, j_midletActivity)
    class(AllBinaryMidletViewInterface), target :: this
    class(JObject), target, optional :: j_midletActivity
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onEmulatorInitComplete'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onSetDisplayable_1(this, j_displayable)
    class(AllBinaryMidletViewInterface), target :: this
    class(Displayable), target, optional :: j_displayable
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onSetDisplayable'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_setMidlet_1(this, j_midlet)
    class(AllBinaryMidletViewInterface), target :: this
    class(MIDlet), target, optional :: j_midlet
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.setMidlet'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onDemoGameMidletEvent_1(this, j_demoGameMidletEvent)
    class(AllBinaryMidletViewInterface), target :: this
    class(DemoGameMidletEvent), target, optional :: j_demoGameMidletEvent
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onDemoGameMidletEvent'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onDemoStart_0(this)
    class(AllBinaryMidletViewInterface), target :: this
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onDemoStart'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onGameStart_0(this)
    class(AllBinaryMidletViewInterface), target :: this
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onGameStart'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onEvent_1(this, j_eventObject)
    class(AllBinaryMidletViewInterface), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onEvent'
  end subroutine

  recursive subroutine AllBinaryMidletViewInterface_jm_onGameInitialized_1(this, j_gameInitializedEvent)
    class(AllBinaryMidletViewInterface), target :: this
    class(GameInitializedEvent), target, optional :: j_gameInitializedEvent
    error stop 'AbstractMethodError: AllBinaryMidletViewInterface.onGameInitialized'
  end subroutine
end module AllBinaryMidletViewInterface_m

