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
module NullKeyInputViewComposite_m
  use JR_m
  use View_m
  use KeyInputViewCompositeInterface_m
  implicit none

  type, extends(KeyInputViewCompositeInterface) :: NullKeyInputViewComposite
  contains
    procedure :: jm_setKeyInputView_1 => NullKeyInputViewComposite_jm_setKeyInputView_1
    procedure :: jm_getRootView_0 => NullKeyInputViewComposite_jm_getRootView_0
    procedure :: jm_getView_0 => NullKeyInputViewComposite_jm_getView_0
    procedure :: jm_runOnUiThread_1 => NullKeyInputViewComposite_jm_runOnUiThread_1
  end type

  class(NullKeyInputViewComposite), pointer, save :: NullKeyInputViewComposite_jcell_NULL_KEY_INPUT_VIEW_COMPOSITE => null()
  logical, save :: NullKeyInputViewComposite_jset_NULL_KEY_INPUT_VIEW_COMPOSITE = .false.

contains

  function NullKeyInputViewComposite_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullKeyInputViewComposite), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullKeyInputViewComposite)
      jresult => object
    end select
  end function

  function NullKeyInputViewComposite_jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE() result(jresult)
    class(NullKeyInputViewComposite), pointer :: jresult
    if (.not. NullKeyInputViewComposite_jset_NULL_KEY_INPUT_VIEW_COMPOSITE) then
      NullKeyInputViewComposite_jset_NULL_KEY_INPUT_VIEW_COMPOSITE = .true.
      NullKeyInputViewComposite_jcell_NULL_KEY_INPUT_VIEW_COMPOSITE => NullKeyInputViewComposite_jnew_0()
    end if
    jresult => NullKeyInputViewComposite_jcell_NULL_KEY_INPUT_VIEW_COMPOSITE
  end function

  subroutine NullKeyInputViewComposite_jsetstatic_NULL_KEY_INPUT_VI_028d9630(jvalue)
    class(NullKeyInputViewComposite), target, optional :: jvalue
    NullKeyInputViewComposite_jset_NULL_KEY_INPUT_VIEW_COMPOSITE = .true.
    if (present(jvalue)) then
      NullKeyInputViewComposite_jcell_NULL_KEY_INPUT_VIEW_COMPOSITE => jvalue
    else
      NullKeyInputViewComposite_jcell_NULL_KEY_INPUT_VIEW_COMPOSITE => null()
    end if
  end subroutine

  function NullKeyInputViewComposite_jnew_0() result(this)
    class(NullKeyInputViewComposite), pointer :: this
    allocate(this)
    this%jclass = 'NullKeyInputViewComposite'
  end function

  recursive subroutine NullKeyInputViewComposite_jm_setKeyInputView_1(this, j_keyInputView)
    class(NullKeyInputViewComposite), target :: this
    class(View), target, optional :: j_keyInputView
    continue
  end subroutine

  recursive function NullKeyInputViewComposite_jm_getRootView_0(this) result(jresult)
    class(NullKeyInputViewComposite), target :: this
    class(View), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullKeyInputViewComposite_jm_getView_0(this) result(jresult)
    class(NullKeyInputViewComposite), target :: this
    class(View), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullKeyInputViewComposite_jm_runOnUiThread_1(this, j_action)
    class(NullKeyInputViewComposite), target :: this
    class(JObject), target, optional :: j_action
    continue
  end subroutine
end module NullKeyInputViewComposite_m

