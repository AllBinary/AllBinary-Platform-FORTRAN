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
! package org.allbinary.graphics.j2me.workarea.tools.event
module MyGraphicItemEventListener_m
  use JR_m
  use MyGraphicItemEvent_m
  implicit none

  type, extends(JObject) :: MyGraphicItemEventListener
  contains
    procedure :: jm_delete_1 => MyGraphicItemEventListener_jm_delete_1
    procedure :: jm_duplicate_1 => MyGraphicItemEventListener_jm_duplicate_1
    procedure :: jm_rotate_1 => MyGraphicItemEventListener_jm_rotate_1
    procedure :: jm_highlight_1 => MyGraphicItemEventListener_jm_highlight_1
    procedure :: jm_deselect_1 => MyGraphicItemEventListener_jm_deselect_1
  end type


contains

  function MyGraphicItemEventListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyGraphicItemEventListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyGraphicItemEventListener)
      jresult => object
    end select
  end function

  function MyGraphicItemEventListener_jnew_0() result(this)
    class(MyGraphicItemEventListener), pointer :: this
    allocate(this)
    this%jclass = 'MyGraphicItemEventListener'
  end function

  recursive subroutine MyGraphicItemEventListener_jm_delete_1(this, j_evt)
    class(MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyGraphicItemEventListener.delete'
  end subroutine

  recursive subroutine MyGraphicItemEventListener_jm_duplicate_1(this, j_evt)
    class(MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyGraphicItemEventListener.duplicate'
  end subroutine

  recursive subroutine MyGraphicItemEventListener_jm_rotate_1(this, j_evt)
    class(MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyGraphicItemEventListener.rotate'
  end subroutine

  recursive subroutine MyGraphicItemEventListener_jm_highlight_1(this, j_evt)
    class(MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyGraphicItemEventListener.highlight'
  end subroutine

  recursive subroutine MyGraphicItemEventListener_jm_deselect_1(this, j_evt)
    class(MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    error stop 'AbstractMethodError: MyGraphicItemEventListener.deselect'
  end subroutine
end module MyGraphicItemEventListener_m

