! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.android.activity
module MidletActivityBase_m
  use JR_m
  use Activity_m
  use MotionEvent_m
  use View_m
  use GenericMotionEventVerifyInterface_m
  use GameFeatureEvent_m
  use GameFeatureListenerInterface_m
  use GameInitializedEvent_m
  use GameInitializedListenerInterface_m
  use AllBinaryEventObject_m
  use SimpleProgressActivityInterface_m
  use KeyInputViewCompositeInterface_m
  implicit none

  type, extends(Activity) :: MidletActivityBase
  contains
    procedure :: jm_onGameFeatureChange_1 => MidletActivityBase_jm_onGameFeatureChange_1
    procedure :: jm_onEvent_1 => MidletActivityBase_jm_onEvent_1
    procedure :: jm_onGameInitialized_1 => MidletActivityBase_jm_onGameInitialized_1
    procedure :: jm_onSetProgress_2 => MidletActivityBase_jm_onSetProgress_2
    procedure :: jm_onDismissProgress_1 => MidletActivityBase_jm_onDismissProgress_1
    procedure :: jm_onShowProgress_2 => MidletActivityBase_jm_onShowProgress_2
    procedure :: jm_getRootView_0 => MidletActivityBase_jm_getRootView_0
    procedure :: jm_getView_0 => MidletActivityBase_jm_getView_0
    procedure :: jm_setKeyInputView_1 => MidletActivityBase_jm_setKeyInputView_1
    procedure :: jm_onGenericMotionEvent_1 => MidletActivityBase_jm_onGenericMotionEvent_1
  end type

  ! MidletActivityBase used as a GameFeatureListenerInterface
  type, extends(GameFeatureListenerInterface) :: MidletActivityBase_jas_GameFeatureListenerInterface
    class(MidletActivityBase), pointer :: jtarget => null()
  contains
    procedure :: jm_onGameFeatureChange_1 => MidletActivityBase_jas_GameFeatureListenerInterface_jm_2ee1b77a
  end type

  ! MidletActivityBase used as a GameInitializedListenerInterface
  type, extends(GameInitializedListenerInterface) :: MidletActivityBase_jas_GameInitializedListenerInterface
    class(MidletActivityBase), pointer :: jtarget => null()
  contains
    procedure :: jm_onGameInitialized_1 => MidletActivityBase_jas_GameInitializedListenerInterfac_cb84df66
  end type

  ! MidletActivityBase used as a SimpleProgressActivityInterface
  type, extends(SimpleProgressActivityInterface) :: MidletActivityBase_jas_SimpleProgressActivityInterface
    class(MidletActivityBase), pointer :: jtarget => null()
  contains
    procedure :: jm_onSetProgress_2 => MidletActivityBase_jas_SimpleProgressActivityInterface_dd3aabea
    procedure :: jm_onDismissProgress_1 => MidletActivityBase_jas_SimpleProgressActivityInterface_05242c11
    procedure :: jm_onShowProgress_2 => MidletActivityBase_jas_SimpleProgressActivityInterface_779e0f35
  end type

  ! MidletActivityBase used as a KeyInputViewCompositeInterface
  type, extends(KeyInputViewCompositeInterface) :: MidletActivityBase_jas_KeyInputViewCompositeInterface
    class(MidletActivityBase), pointer :: jtarget => null()
  contains
    procedure :: jm_setKeyInputView_1 => MidletActivityBase_jas_KeyInputViewCompositeInterface__9a3f4056
  end type

  ! MidletActivityBase used as a GenericMotionEventVerifyInterface
  type, extends(GenericMotionEventVerifyInterface) :: MidletActivityBase_jas_GenericMotionEventVerifyInterface
    class(MidletActivityBase), pointer :: jtarget => null()
  contains
    procedure :: jm_onGenericMotionEvent_1 => MidletActivityBase_jas_GenericMotionEventVerifyInterfa_1ec7143f
  end type


contains

  function MidletActivityBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MidletActivityBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MidletActivityBase)
      jresult => object
    class is (MidletActivityBase_jas_GameFeatureListenerInterface)
      jresult => object%jtarget
    class is (MidletActivityBase_jas_GameInitializedListenerInterface)
      jresult => object%jtarget
    class is (MidletActivityBase_jas_SimpleProgressActivityInterface)
      jresult => object%jtarget
    class is (MidletActivityBase_jas_KeyInputViewCompositeInterface)
      jresult => object%jtarget
    class is (MidletActivityBase_jas_GenericMotionEventVerifyInterface)
      jresult => object%jtarget
    end select
  end function

  function MidletActivityBase_jas_GameFeatureListenerInterface_jnew(object) result(jresult)
    class(MidletActivityBase), target :: object
    class(MidletActivityBase_jas_GameFeatureListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MidletActivityBase'
    jresult%jtarget => object
  end function

  recursive subroutine MidletActivityBase_jas_GameFeatureListenerInterface_jm_2ee1b77a(this, j_gameFeatureEvent)
    class(MidletActivityBase_jas_GameFeatureListenerInterface), target :: this
    class(GameFeatureEvent), target, optional :: j_gameFeatureEvent
    call this%jtarget%jm_onGameFeatureChange_1(j_gameFeatureEvent)
  end subroutine

  function MidletActivityBase_jas_GameInitializedListenerInterface_jnew(object) result(jresult)
    class(MidletActivityBase), target :: object
    class(MidletActivityBase_jas_GameInitializedListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MidletActivityBase'
    jresult%jtarget => object
  end function

  recursive subroutine MidletActivityBase_jas_GameInitializedListenerInterfac_cb84df66(this, j_gameInitializedEvent)
    class(MidletActivityBase_jas_GameInitializedListenerInterface), target :: this
    class(GameInitializedEvent), target, optional :: j_gameInitializedEvent
    call this%jtarget%jm_onGameInitialized_1(j_gameInitializedEvent)
  end subroutine

  function MidletActivityBase_jas_SimpleProgressActivityInterface_jnew(object) result(jresult)
    class(MidletActivityBase), target :: object
    class(MidletActivityBase_jas_SimpleProgressActivityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MidletActivityBase'
    jresult%jtarget => object
  end function

  recursive subroutine MidletActivityBase_jas_SimpleProgressActivityInterface_dd3aabea(this, j_value, j_text)
    class(MidletActivityBase_jas_SimpleProgressActivityInterface), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    call this%jtarget%jm_onSetProgress_2(j_value, j_text)
  end subroutine

  recursive subroutine MidletActivityBase_jas_SimpleProgressActivityInterface_05242c11(this, j_animationSequence)
    class(MidletActivityBase_jas_SimpleProgressActivityInterface), target :: this
    integer(4) :: j_animationSequence(:)
    call this%jtarget%jm_onDismissProgress_1(j_animationSequence)
  end subroutine

  recursive subroutine MidletActivityBase_jas_SimpleProgressActivityInterface_779e0f35(this, j_indeterminate, j_animationSequence)
    class(MidletActivityBase_jas_SimpleProgressActivityInterface), target :: this
    logical, value :: j_indeterminate
    integer(4) :: j_animationSequence(:)
    call this%jtarget%jm_onShowProgress_2(j_indeterminate, j_animationSequence)
  end subroutine

  function MidletActivityBase_jas_KeyInputViewCompositeInterface_jnew(object) result(jresult)
    class(MidletActivityBase), target :: object
    class(MidletActivityBase_jas_KeyInputViewCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MidletActivityBase'
    jresult%jtarget => object
  end function

  recursive subroutine MidletActivityBase_jas_KeyInputViewCompositeInterface__9a3f4056(this, j_keyInputView)
    class(MidletActivityBase_jas_KeyInputViewCompositeInterface), target :: this
    class(View), target, optional :: j_keyInputView
    call this%jtarget%jm_setKeyInputView_1(j_keyInputView)
  end subroutine

  function MidletActivityBase_jas_GenericMotionEventVerifyInterface_jnew(object) result(jresult)
    class(MidletActivityBase), target :: object
    class(MidletActivityBase_jas_GenericMotionEventVerifyInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MidletActivityBase'
    jresult%jtarget => object
  end function

  recursive function MidletActivityBase_jas_GenericMotionEventVerifyInterfa_1ec7143f(this, j_event) result(jresult)
    class(MidletActivityBase_jas_GenericMotionEventVerifyInterface), target :: this
    class(MotionEvent), target, optional :: j_event
    logical :: jresult
    jresult = this%jtarget%jm_onGenericMotionEvent_1(j_event)
  end function

  function MidletActivityBase_jnew_0() result(this)
    class(MidletActivityBase), pointer :: this
    allocate(this)
    this%jclass = 'MidletActivityBase'
  end function

  recursive subroutine MidletActivityBase_jm_onGameFeatureChange_1(this, j_gameFeatureEvent)
    class(MidletActivityBase), target :: this
    class(GameFeatureEvent), target, optional :: j_gameFeatureEvent
    continue
  end subroutine

  recursive subroutine MidletActivityBase_jm_onEvent_1(this, j_eventObject)
    class(MidletActivityBase), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    continue
  end subroutine

  recursive subroutine MidletActivityBase_jm_onGameInitialized_1(this, j_gameInitializedEvent)
    class(MidletActivityBase), target :: this
    class(GameInitializedEvent), target, optional :: j_gameInitializedEvent
    continue
  end subroutine

  recursive subroutine MidletActivityBase_jm_onSetProgress_2(this, j_value, j_text)
    class(MidletActivityBase), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    continue
  end subroutine

  recursive subroutine MidletActivityBase_jm_onDismissProgress_1(this, j_animationSequence)
    class(MidletActivityBase), target :: this
    integer(4) :: j_animationSequence(:)
    continue
  end subroutine

  recursive subroutine MidletActivityBase_jm_onShowProgress_2(this, j_indeterminate, j_animationSequence)
    class(MidletActivityBase), target :: this
    logical, value :: j_indeterminate
    integer(4) :: j_animationSequence(:)
    continue
  end subroutine

  recursive function MidletActivityBase_jm_getRootView_0(this) result(jresult)
    class(MidletActivityBase), target :: this
    class(View), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function MidletActivityBase_jm_getView_0(this) result(jresult)
    class(MidletActivityBase), target :: this
    class(View), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine MidletActivityBase_jm_setKeyInputView_1(this, j_keyInputView)
    class(MidletActivityBase), target :: this
    class(View), target, optional :: j_keyInputView
    continue
  end subroutine

  recursive function MidletActivityBase_jm_onGenericMotionEvent_1(this, j_event) result(jresult)
    class(MidletActivityBase), target :: this
    class(MotionEvent), target, optional :: j_event
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module MidletActivityBase_m

function MidletActivityBase_jnew_0_jext() result(this)
  use MidletActivityBase_m, only: JObject, MidletActivityBase_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MidletActivityBase_jnew_0()
end function

