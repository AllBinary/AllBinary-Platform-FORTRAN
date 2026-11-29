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
module GenericProfileActionScriptConditionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionScriptConditionData
  end type

  character(len=:), allocatable, save :: GenericProfileActionScriptConditionData_jcell_NAME
  logical, save :: GenericProfileActionScriptConditionData_jset_NAME = .false.

contains

  function GenericProfileActionScriptConditionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScriptConditionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScriptConditionData)
      jresult => object
    end select
  end function

  function GenericProfileActionScriptConditionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptConditionData_jset_NAME) then
      GenericProfileActionScriptConditionData_jset_NAME = .true.
      GenericProfileActionScriptConditionData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME'
    end if
    jresult = GenericProfileActionScriptConditionData_jcell_NAME
  end function

  subroutine GenericProfileActionScriptConditionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptConditionData_jset_NAME = .true.
    GenericProfileActionScriptConditionData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileActionScriptConditionData_jnew_0() result(this)
    class(GenericProfileActionScriptConditionData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionScriptConditionData'
        continue
  end function
end module GenericProfileActionScriptConditionData_m

