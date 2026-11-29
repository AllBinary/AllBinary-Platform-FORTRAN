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
! package org.allbinary.graphics.j2me.workarea.tools
module MouseStrings_m
  use JR_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: MouseStrings
    character(len=:), allocatable :: f_MOUSE_PRESSED
    character(len=:), allocatable :: f_MOUSE_RELEASED
    character(len=:), allocatable :: f_MOUSE_CLICKED
    character(len=:), allocatable :: f_MOUSE_DRAGGED
    character(len=:), allocatable :: f_MOUSE_MOVED
    character(len=:), allocatable :: f_MOUSE_PRESSED_LABEL
    character(len=:), allocatable :: f_MOUSE_RELEASED_LABEL
    character(len=:), allocatable :: f_MOUSE_CLICKED_LABEL
    character(len=:), allocatable :: f_MOUSE_DRAGGED_LABEL
    character(len=:), allocatable :: f_MOUSE_MOVED_LABEL
  end type

  class(MouseStrings), pointer, save :: MouseStrings_jcell_instance => null()
  logical, save :: MouseStrings_jset_instance = .false.

contains

  function MouseStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseStrings)
      jresult => object
    end select
  end function

  function MouseStrings_jstatic_instance() result(jresult)
    class(MouseStrings), pointer :: jresult
    if (.not. MouseStrings_jset_instance) then
      MouseStrings_jset_instance = .true.
      MouseStrings_jcell_instance => MouseStrings_jnew_0()
    end if
    jresult => MouseStrings_jcell_instance
  end function

  subroutine MouseStrings_jsetstatic_instance(jvalue)
    class(MouseStrings), target, optional :: jvalue
    MouseStrings_jset_instance = .true.
    if (present(jvalue)) then
      MouseStrings_jcell_instance => jvalue
    else
      MouseStrings_jcell_instance => null()
    end if
  end subroutine

  function MouseStrings_jnew_0() result(this)
    class(MouseStrings), pointer :: this
    class(CommonSeps), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(CommonSeps), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    allocate(this)
    this%jclass = 'MouseStrings'
    this%f_MOUSE_PRESSED = ''
    this%f_MOUSE_RELEASED = ''
    this%f_MOUSE_CLICKED = ''
    this%f_MOUSE_DRAGGED = ''
    this%f_MOUSE_MOVED = ''
    this%f_MOUSE_PRESSED_LABEL = ''
    this%f_MOUSE_RELEASED_LABEL = ''
    this%f_MOUSE_CLICKED_LABEL = ''
    this%f_MOUSE_DRAGGED_LABEL = ''
    this%f_MOUSE_MOVED_LABEL = ''
    this%f_MOUSE_PRESSED = 'mousePressed'
    this%f_MOUSE_RELEASED = 'mouseReleased'
    this%f_MOUSE_CLICKED = 'mouseClicked'
    this%f_MOUSE_DRAGGED = 'mouseDragged'
    this%f_MOUSE_MOVED = 'mouseMoved'
    jtemp1 => CommonSeps_jm_getInstance_0()
    this%f_MOUSE_PRESSED_LABEL = ('MousePressed' // jtemp1%f_COLON_SEP)
    jtemp2 => CommonSeps_jm_getInstance_0()
    this%f_MOUSE_RELEASED_LABEL = ('MouseReleased' // jtemp2%f_COLON_SEP)
    jtemp3 => CommonSeps_jm_getInstance_0()
    this%f_MOUSE_CLICKED_LABEL = ('MouseClicked' // jtemp3%f_COLON_SEP)
    jtemp4 => CommonSeps_jm_getInstance_0()
    this%f_MOUSE_DRAGGED_LABEL = ('MouseDragged' // jtemp4%f_COLON_SEP)
    jtemp5 => CommonSeps_jm_getInstance_0()
    this%f_MOUSE_MOVED_LABEL = ('MouseMoved' // jtemp5%f_COLON_SEP)
  end function

  recursive function MouseStrings_jm_getInstance_0() result(jresult)
    class(MouseStrings), pointer :: jresult
        jresult => MouseStrings_jstatic_instance()
        return
  end function
end module MouseStrings_m

