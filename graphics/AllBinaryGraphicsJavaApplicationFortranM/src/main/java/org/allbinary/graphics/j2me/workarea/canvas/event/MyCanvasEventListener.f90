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
! package org.allbinary.graphics.j2me.workarea.canvas.event
module MyCanvasEventListener_m
  use JR_m
  use MyCanvasEvent_m
  implicit none

  type, extends(JObject) :: MyCanvasEventListener
  contains
    procedure :: jm_delete_1 => MyCanvasEventListener_jm_delete_1
    procedure :: jm_duplicate_1 => MyCanvasEventListener_jm_duplicate_1
    procedure :: jm_select_1 => MyCanvasEventListener_jm_select_1
    procedure :: jm_rotate_1 => MyCanvasEventListener_jm_rotate_1
    procedure :: jm_explode_1 => MyCanvasEventListener_jm_explode_1
    procedure :: jm_autoExplode_1 => MyCanvasEventListener_jm_autoExplode_1
    procedure :: jm_center_1 => MyCanvasEventListener_jm_center_1
  end type


contains

  function MyCanvasEventListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyCanvasEventListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyCanvasEventListener)
      jresult => object
    end select
  end function

  function MyCanvasEventListener_jnew_0() result(this)
    class(MyCanvasEventListener), pointer :: this
    allocate(this)
    this%jclass = 'MyCanvasEventListener'
  end function

  recursive subroutine MyCanvasEventListener_jm_delete_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.delete'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_duplicate_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.duplicate'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_select_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.select'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_rotate_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.rotate'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_explode_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.explode'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_autoExplode_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.autoExplode'
  end subroutine

  recursive subroutine MyCanvasEventListener_jm_center_1(this, j_evt)
    class(MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyCanvasEventListener.center'
  end subroutine
end module MyCanvasEventListener_m

