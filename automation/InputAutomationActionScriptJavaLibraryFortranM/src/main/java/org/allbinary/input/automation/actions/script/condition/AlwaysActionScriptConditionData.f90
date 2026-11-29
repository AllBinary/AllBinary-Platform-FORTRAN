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
module AlwaysActionScriptConditionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AlwaysActionScriptConditionData
  end type

  character(len=:), allocatable, save :: AlwaysActionScriptConditionData_jcell_NAME
  logical, save :: AlwaysActionScriptConditionData_jset_NAME = .false.
  character(len=:), allocatable, save :: AlwaysActionScriptConditionData_jcell_IS_ON
  logical, save :: AlwaysActionScriptConditionData_jset_IS_ON = .false.

contains

  function AlwaysActionScriptConditionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlwaysActionScriptConditionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlwaysActionScriptConditionData)
      jresult => object
    end select
  end function

  function AlwaysActionScriptConditionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AlwaysActionScriptConditionData_jset_NAME) then
      AlwaysActionScriptConditionData_jset_NAME = .true.
      AlwaysActionScriptConditionData_jcell_NAME = 'ALWAYS_ACTION_CONDITION_NAME'
    end if
    jresult = AlwaysActionScriptConditionData_jcell_NAME
  end function

  subroutine AlwaysActionScriptConditionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AlwaysActionScriptConditionData_jset_NAME = .true.
    AlwaysActionScriptConditionData_jcell_NAME = jvalue
  end subroutine

  function AlwaysActionScriptConditionData_jstatic_IS_ON() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AlwaysActionScriptConditionData_jset_IS_ON) then
      AlwaysActionScriptConditionData_jset_IS_ON = .true.
      AlwaysActionScriptConditionData_jcell_IS_ON = 'ALWAYS_ACTION_CONDITION_IS_ON'
    end if
    jresult = AlwaysActionScriptConditionData_jcell_IS_ON
  end function

  subroutine AlwaysActionScriptConditionData_jsetstatic_IS_ON(jvalue)
    character(len=*), intent(in) :: jvalue
    AlwaysActionScriptConditionData_jset_IS_ON = .true.
    AlwaysActionScriptConditionData_jcell_IS_ON = jvalue
  end subroutine

  recursive function AlwaysActionScriptConditionData_jnew_0() result(this)
    class(AlwaysActionScriptConditionData), pointer :: this
    allocate(this)
    this%jclass = 'AlwaysActionScriptConditionData'
        continue
  end function
end module AlwaysActionScriptConditionData_m

