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
module KeyboardActionScriptInputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: KeyboardActionScriptInputData
  end type

  character(len=:), allocatable, save :: KeyboardActionScriptInputData_jcell_NAME
  logical, save :: KeyboardActionScriptInputData_jset_NAME = .false.
  character(len=:), allocatable, save :: KeyboardActionScriptInputData_jcell_KEY
  logical, save :: KeyboardActionScriptInputData_jset_KEY = .false.
  character(len=:), allocatable, save :: KeyboardActionScriptInputData_jcell_DELAY_BETWEEN_KEYS
  logical, save :: KeyboardActionScriptInputData_jset_DELAY_BETWEEN_KEYS = .false.
  character(len=:), allocatable, save :: KeyboardActionScriptInputData_jcell_PRESS
  logical, save :: KeyboardActionScriptInputData_jset_PRESS = .false.
  character(len=:), allocatable, save :: KeyboardActionScriptInputData_jcell_RELEASE
  logical, save :: KeyboardActionScriptInputData_jset_RELEASE = .false.

contains

  function KeyboardActionScriptInputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyboardActionScriptInputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyboardActionScriptInputData)
      jresult => object
    end select
  end function

  function KeyboardActionScriptInputData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInputData_jset_NAME) then
      KeyboardActionScriptInputData_jset_NAME = .true.
      KeyboardActionScriptInputData_jcell_NAME = 'KEY_ACTION_INPUT_NAME'
    end if
    jresult = KeyboardActionScriptInputData_jcell_NAME
  end function

  subroutine KeyboardActionScriptInputData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInputData_jset_NAME = .true.
    KeyboardActionScriptInputData_jcell_NAME = jvalue
  end subroutine

  function KeyboardActionScriptInputData_jstatic_KEY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInputData_jset_KEY) then
      KeyboardActionScriptInputData_jset_KEY = .true.
      KeyboardActionScriptInputData_jcell_KEY = 'KEY_ACTION_INPUT_KEY'
    end if
    jresult = KeyboardActionScriptInputData_jcell_KEY
  end function

  subroutine KeyboardActionScriptInputData_jsetstatic_KEY(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInputData_jset_KEY = .true.
    KeyboardActionScriptInputData_jcell_KEY = jvalue
  end subroutine

  function KeyboardActionScriptInputData_jstatic_DELAY_BETWEEN_KEYS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInputData_jset_DELAY_BETWEEN_KEYS) then
      KeyboardActionScriptInputData_jset_DELAY_BETWEEN_KEYS = .true.
      KeyboardActionScriptInputData_jcell_DELAY_BETWEEN_KEYS = 'KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS'
    end if
    jresult = KeyboardActionScriptInputData_jcell_DELAY_BETWEEN_KEYS
  end function

  subroutine KeyboardActionScriptInputData_jsetstatic_DELAY_BETWEEN_KEYS(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInputData_jset_DELAY_BETWEEN_KEYS = .true.
    KeyboardActionScriptInputData_jcell_DELAY_BETWEEN_KEYS = jvalue
  end subroutine

  function KeyboardActionScriptInputData_jstatic_PRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInputData_jset_PRESS) then
      KeyboardActionScriptInputData_jset_PRESS = .true.
      KeyboardActionScriptInputData_jcell_PRESS = 'KEY_ACTION_INPUT_PRESS'
    end if
    jresult = KeyboardActionScriptInputData_jcell_PRESS
  end function

  subroutine KeyboardActionScriptInputData_jsetstatic_PRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInputData_jset_PRESS = .true.
    KeyboardActionScriptInputData_jcell_PRESS = jvalue
  end subroutine

  function KeyboardActionScriptInputData_jstatic_RELEASE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInputData_jset_RELEASE) then
      KeyboardActionScriptInputData_jset_RELEASE = .true.
      KeyboardActionScriptInputData_jcell_RELEASE = 'KEY_ACTION_INPUT_RELEASE'
    end if
    jresult = KeyboardActionScriptInputData_jcell_RELEASE
  end function

  subroutine KeyboardActionScriptInputData_jsetstatic_RELEASE(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInputData_jset_RELEASE = .true.
    KeyboardActionScriptInputData_jcell_RELEASE = jvalue
  end subroutine

  recursive function KeyboardActionScriptInputData_jnew_0() result(this)
    class(KeyboardActionScriptInputData), pointer :: this
    allocate(this)
    this%jclass = 'KeyboardActionScriptInputData'
        continue
  end function
end module KeyboardActionScriptInputData_m

