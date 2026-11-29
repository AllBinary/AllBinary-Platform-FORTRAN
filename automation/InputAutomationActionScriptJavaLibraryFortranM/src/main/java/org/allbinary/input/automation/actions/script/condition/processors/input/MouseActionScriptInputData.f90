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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module MouseActionScriptInputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: MouseActionScriptInputData
  end type

  character(len=:), allocatable, save :: MouseActionScriptInputData_jcell_NAME
  logical, save :: MouseActionScriptInputData_jset_NAME = .false.
  character(len=:), allocatable, save :: MouseActionScriptInputData_jcell_BUTTONS
  logical, save :: MouseActionScriptInputData_jset_BUTTONS = .false.
  character(len=:), allocatable, save :: MouseActionScriptInputData_jcell_MOVE
  logical, save :: MouseActionScriptInputData_jset_MOVE = .false.
  character(len=:), allocatable, save :: MouseActionScriptInputData_jcell_MOVE_X
  logical, save :: MouseActionScriptInputData_jset_MOVE_X = .false.
  character(len=:), allocatable, save :: MouseActionScriptInputData_jcell_MOVE_Y
  logical, save :: MouseActionScriptInputData_jset_MOVE_Y = .false.

contains

  function MouseActionScriptInputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseActionScriptInputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseActionScriptInputData)
      jresult => object
    end select
  end function

  function MouseActionScriptInputData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInputData_jset_NAME) then
      MouseActionScriptInputData_jset_NAME = .true.
      MouseActionScriptInputData_jcell_NAME = 'MOUSE_ACTION_INPUT_NAME'
    end if
    jresult = MouseActionScriptInputData_jcell_NAME
  end function

  subroutine MouseActionScriptInputData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInputData_jset_NAME = .true.
    MouseActionScriptInputData_jcell_NAME = jvalue
  end subroutine

  function MouseActionScriptInputData_jstatic_BUTTONS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInputData_jset_BUTTONS) then
      MouseActionScriptInputData_jset_BUTTONS = .true.
      MouseActionScriptInputData_jcell_BUTTONS = 'MOUSE_ACTION_INPUT_BUTTONS'
    end if
    jresult = MouseActionScriptInputData_jcell_BUTTONS
  end function

  subroutine MouseActionScriptInputData_jsetstatic_BUTTONS(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInputData_jset_BUTTONS = .true.
    MouseActionScriptInputData_jcell_BUTTONS = jvalue
  end subroutine

  function MouseActionScriptInputData_jstatic_MOVE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInputData_jset_MOVE) then
      MouseActionScriptInputData_jset_MOVE = .true.
      MouseActionScriptInputData_jcell_MOVE = 'MOUSE_ACTION_INPUT_MOVE'
    end if
    jresult = MouseActionScriptInputData_jcell_MOVE
  end function

  subroutine MouseActionScriptInputData_jsetstatic_MOVE(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInputData_jset_MOVE = .true.
    MouseActionScriptInputData_jcell_MOVE = jvalue
  end subroutine

  function MouseActionScriptInputData_jstatic_MOVE_X() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInputData_jset_MOVE_X) then
      MouseActionScriptInputData_jset_MOVE_X = .true.
      MouseActionScriptInputData_jcell_MOVE_X = 'MOUSE_ACTION_INPUT_MOVE_X'
    end if
    jresult = MouseActionScriptInputData_jcell_MOVE_X
  end function

  subroutine MouseActionScriptInputData_jsetstatic_MOVE_X(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInputData_jset_MOVE_X = .true.
    MouseActionScriptInputData_jcell_MOVE_X = jvalue
  end subroutine

  function MouseActionScriptInputData_jstatic_MOVE_Y() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInputData_jset_MOVE_Y) then
      MouseActionScriptInputData_jset_MOVE_Y = .true.
      MouseActionScriptInputData_jcell_MOVE_Y = 'MOUSE_ACTION_INPUT_MOVE_Y'
    end if
    jresult = MouseActionScriptInputData_jcell_MOVE_Y
  end function

  subroutine MouseActionScriptInputData_jsetstatic_MOVE_Y(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInputData_jset_MOVE_Y = .true.
    MouseActionScriptInputData_jcell_MOVE_Y = jvalue
  end subroutine

  recursive function MouseActionScriptInputData_jnew_0() result(this)
    class(MouseActionScriptInputData), pointer :: this
    allocate(this)
    this%jclass = 'MouseActionScriptInputData'
        continue
  end function
end module MouseActionScriptInputData_m

