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
module SimpleProgressActivityInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: SimpleProgressActivityInterface
  contains
    procedure :: jm_runOnUiThread_1 => SimpleProgressActivityInterface_jm_runOnUiThread_1
    procedure :: jm_onSetProgress_2 => SimpleProgressActivityInterface_jm_onSetProgress_2
    procedure :: jm_onDismissProgress_1 => SimpleProgressActivityInterface_jm_onDismissProgress_1
    procedure :: jm_onShowProgress_2 => SimpleProgressActivityInterface_jm_onShowProgress_2
  end type


contains

  function SimpleProgressActivityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimpleProgressActivityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimpleProgressActivityInterface)
      jresult => object
    end select
  end function

  function SimpleProgressActivityInterface_jnew_0() result(this)
    class(SimpleProgressActivityInterface), pointer :: this
    allocate(this)
    this%jclass = 'SimpleProgressActivityInterface'
  end function

  recursive subroutine SimpleProgressActivityInterface_jm_runOnUiThread_1(this, j_action)
    class(SimpleProgressActivityInterface), target :: this
    class(JObject), target, optional :: j_action
    error stop 'AbstractMethodError: SimpleProgressActivityInterface.runOnUiThread'
  end subroutine

  recursive subroutine SimpleProgressActivityInterface_jm_onSetProgress_2(this, j_value, j_text)
    class(SimpleProgressActivityInterface), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    error stop 'AbstractMethodError: SimpleProgressActivityInterface.onSetProgress'
  end subroutine

  recursive subroutine SimpleProgressActivityInterface_jm_onDismissProgress_1(this, j_animationSequence)
    class(SimpleProgressActivityInterface), target :: this
    integer(4) :: j_animationSequence(:)
    error stop 'AbstractMethodError: SimpleProgressActivityInterface.onDismissProgress'
  end subroutine

  recursive subroutine SimpleProgressActivityInterface_jm_onShowProgress_2(this, j_indeterminate, j_animationSequence)
    class(SimpleProgressActivityInterface), target :: this
    logical, value :: j_indeterminate
    integer(4) :: j_animationSequence(:)
    error stop 'AbstractMethodError: SimpleProgressActivityInterface.onShowProgress'
  end subroutine
end module SimpleProgressActivityInterface_m

