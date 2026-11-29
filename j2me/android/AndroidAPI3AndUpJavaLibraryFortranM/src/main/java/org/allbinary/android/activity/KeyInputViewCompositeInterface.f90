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
! package org.allbinary.android.activity
module KeyInputViewCompositeInterface_m
  use JR_m
  use View_m
  use ViewCompositeInterface_m
  implicit none

  type, extends(ViewCompositeInterface) :: KeyInputViewCompositeInterface
  contains
    procedure :: jm_setKeyInputView_1 => KeyInputViewCompositeInterface_jm_setKeyInputView_1
  end type


contains

  function KeyInputViewCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyInputViewCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyInputViewCompositeInterface)
      jresult => object
    end select
  end function

  function KeyInputViewCompositeInterface_jnew_0() result(this)
    class(KeyInputViewCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'KeyInputViewCompositeInterface'
  end function

  recursive subroutine KeyInputViewCompositeInterface_jm_setKeyInputView_1(this, j_keyInputView)
    class(KeyInputViewCompositeInterface), target :: this
    class(View), target, optional :: j_keyInputView
    error stop 'AbstractMethodError: KeyInputViewCompositeInterface.setKeyInputView'
  end subroutine
end module KeyInputViewCompositeInterface_m

