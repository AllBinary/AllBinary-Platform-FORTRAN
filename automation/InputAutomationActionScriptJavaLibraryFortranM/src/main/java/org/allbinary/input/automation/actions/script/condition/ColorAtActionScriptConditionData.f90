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
! package org.allbinary.input.automation.actions.script.condition
module ColorAtActionScriptConditionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ColorAtActionScriptConditionData
  end type

  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_NAME
  logical, save :: ColorAtActionScriptConditionData_jset_NAME = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_LOCATION_X
  logical, save :: ColorAtActionScriptConditionData_jset_LOCATION_X = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_LOCATION_Y
  logical, save :: ColorAtActionScriptConditionData_jset_LOCATION_Y = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MIN_RED
  logical, save :: ColorAtActionScriptConditionData_jset_MIN_RED = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MAX_RED
  logical, save :: ColorAtActionScriptConditionData_jset_MAX_RED = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MIN_GREEN
  logical, save :: ColorAtActionScriptConditionData_jset_MIN_GREEN = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MAX_GREEN
  logical, save :: ColorAtActionScriptConditionData_jset_MAX_GREEN = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MIN_BLUE
  logical, save :: ColorAtActionScriptConditionData_jset_MIN_BLUE = .false.
  character(len=:), allocatable, save :: ColorAtActionScriptConditionData_jcell_MAX_BLUE
  logical, save :: ColorAtActionScriptConditionData_jset_MAX_BLUE = .false.

contains

  function ColorAtActionScriptConditionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAtActionScriptConditionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAtActionScriptConditionData)
      jresult => object
    end select
  end function

  function ColorAtActionScriptConditionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_NAME) then
      ColorAtActionScriptConditionData_jset_NAME = .true.
      ColorAtActionScriptConditionData_jcell_NAME = 'COLOR_AT_ACTION_CONDITION_NAME'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_NAME
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_NAME = .true.
    ColorAtActionScriptConditionData_jcell_NAME = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_LOCATION_X() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_LOCATION_X) then
      ColorAtActionScriptConditionData_jset_LOCATION_X = .true.
      ColorAtActionScriptConditionData_jcell_LOCATION_X = 'COLOR_AT_ACTION_CONDITION_LOCATION_X'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_LOCATION_X
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_LOCATION_X(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_LOCATION_X = .true.
    ColorAtActionScriptConditionData_jcell_LOCATION_X = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_LOCATION_Y() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_LOCATION_Y) then
      ColorAtActionScriptConditionData_jset_LOCATION_Y = .true.
      ColorAtActionScriptConditionData_jcell_LOCATION_Y = 'COLOR_AT_ACTION_CONDITION_LOCATION_Y'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_LOCATION_Y
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_LOCATION_Y(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_LOCATION_Y = .true.
    ColorAtActionScriptConditionData_jcell_LOCATION_Y = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MIN_RED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MIN_RED) then
      ColorAtActionScriptConditionData_jset_MIN_RED = .true.
      ColorAtActionScriptConditionData_jcell_MIN_RED = 'COLOR_AT_ACTION_CONDITION_MIN_RED'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MIN_RED
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MIN_RED(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MIN_RED = .true.
    ColorAtActionScriptConditionData_jcell_MIN_RED = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MAX_RED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MAX_RED) then
      ColorAtActionScriptConditionData_jset_MAX_RED = .true.
      ColorAtActionScriptConditionData_jcell_MAX_RED = 'COLOR_AT_ACTION_CONDITION_MAX_RED'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MAX_RED
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MAX_RED(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MAX_RED = .true.
    ColorAtActionScriptConditionData_jcell_MAX_RED = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MIN_GREEN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MIN_GREEN) then
      ColorAtActionScriptConditionData_jset_MIN_GREEN = .true.
      ColorAtActionScriptConditionData_jcell_MIN_GREEN = 'COLOR_AT_ACTION_CONDITION_MIN_GREEN'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MIN_GREEN
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MIN_GREEN(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MIN_GREEN = .true.
    ColorAtActionScriptConditionData_jcell_MIN_GREEN = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MAX_GREEN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MAX_GREEN) then
      ColorAtActionScriptConditionData_jset_MAX_GREEN = .true.
      ColorAtActionScriptConditionData_jcell_MAX_GREEN = 'COLOR_AT_ACTION_CONDITION_MAX_GREEN'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MAX_GREEN
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MAX_GREEN(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MAX_GREEN = .true.
    ColorAtActionScriptConditionData_jcell_MAX_GREEN = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MIN_BLUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MIN_BLUE) then
      ColorAtActionScriptConditionData_jset_MIN_BLUE = .true.
      ColorAtActionScriptConditionData_jcell_MIN_BLUE = 'COLOR_AT_ACTION_CONDITION_MIN_BLUE'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MIN_BLUE
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MIN_BLUE(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MIN_BLUE = .true.
    ColorAtActionScriptConditionData_jcell_MIN_BLUE = jvalue
  end subroutine

  function ColorAtActionScriptConditionData_jstatic_MAX_BLUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptConditionData_jset_MAX_BLUE) then
      ColorAtActionScriptConditionData_jset_MAX_BLUE = .true.
      ColorAtActionScriptConditionData_jcell_MAX_BLUE = 'COLOR_AT_ACTION_CONDITION_MAX_BLUE'
    end if
    jresult = ColorAtActionScriptConditionData_jcell_MAX_BLUE
  end function

  subroutine ColorAtActionScriptConditionData_jsetstatic_MAX_BLUE(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptConditionData_jset_MAX_BLUE = .true.
    ColorAtActionScriptConditionData_jcell_MAX_BLUE = jvalue
  end subroutine

  recursive function ColorAtActionScriptConditionData_jnew_0() result(this)
    class(ColorAtActionScriptConditionData), pointer :: this
    allocate(this)
    this%jclass = 'ColorAtActionScriptConditionData'
        continue
  end function
end module ColorAtActionScriptConditionData_m

