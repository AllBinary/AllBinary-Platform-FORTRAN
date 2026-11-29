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
module TimeIntervalActionScriptConditionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TimeIntervalActionScriptConditionData
  end type

  character(len=:), allocatable, save :: TimeIntervalActionScriptConditionData_jcell_NAME
  logical, save :: TimeIntervalActionScriptConditionData_jset_NAME = .false.
  character(len=:), allocatable, save :: TimeIntervalActionScriptConditionData_jcell_TIME
  logical, save :: TimeIntervalActionScriptConditionData_jset_TIME = .false.

contains

  function TimeIntervalActionScriptConditionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeIntervalActionScriptConditionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeIntervalActionScriptConditionData)
      jresult => object
    end select
  end function

  function TimeIntervalActionScriptConditionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TimeIntervalActionScriptConditionData_jset_NAME) then
      TimeIntervalActionScriptConditionData_jset_NAME = .true.
      TimeIntervalActionScriptConditionData_jcell_NAME = 'TIME_INTERVAL_ACTION_CONDITION_NAME'
    end if
    jresult = TimeIntervalActionScriptConditionData_jcell_NAME
  end function

  subroutine TimeIntervalActionScriptConditionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TimeIntervalActionScriptConditionData_jset_NAME = .true.
    TimeIntervalActionScriptConditionData_jcell_NAME = jvalue
  end subroutine

  function TimeIntervalActionScriptConditionData_jstatic_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TimeIntervalActionScriptConditionData_jset_TIME) then
      TimeIntervalActionScriptConditionData_jset_TIME = .true.
      TimeIntervalActionScriptConditionData_jcell_TIME = 'TIME_INTERVAL_ACTION_CONDITION_TIME'
    end if
    jresult = TimeIntervalActionScriptConditionData_jcell_TIME
  end function

  subroutine TimeIntervalActionScriptConditionData_jsetstatic_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    TimeIntervalActionScriptConditionData_jset_TIME = .true.
    TimeIntervalActionScriptConditionData_jcell_TIME = jvalue
  end subroutine

  recursive function TimeIntervalActionScriptConditionData_jnew_0() result(this)
    class(TimeIntervalActionScriptConditionData), pointer :: this
    allocate(this)
    this%jclass = 'TimeIntervalActionScriptConditionData'
        continue
  end function
end module TimeIntervalActionScriptConditionData_m

