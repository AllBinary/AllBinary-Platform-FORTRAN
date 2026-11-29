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
module ProfileActionScriptConditionFactory_m
  use JR_m
  use DomSearchHelper_m
  use Node_m
  use ProfileActionScriptConditionInterface_m
  use ColorAtActionScriptConditionData_m
  use TimeIntervalActionScriptConditionData_m
  use AlwaysActionScriptConditionData_m
  use AlwaysActionScriptCondition_m
  use TimeIntervalActionScriptCondition_m
  use ColorAtActionScriptCondition_m
  implicit none

  type, extends(JObject) :: ProfileActionScriptConditionFactory
  end type


contains

  function ProfileActionScriptConditionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptConditionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptConditionFactory)
      jresult => object
    end select
  end function

  recursive function ProfileActionScriptConditionFactory_jnew_0() result(this)
    class(ProfileActionScriptConditionFactory), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptConditionFactory'
        continue
  end function

  recursive function ProfileActionScriptConditionFactory_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(ProfileActionScriptConditionInterface), pointer :: jresult
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionScriptConditionInterface
        j_profileActionScriptConditionInterface => null()
        if (associated(DomSearchHelper_jm_getNodeNoThrow_2(ColorAtActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptConditionInterface => ColorAtActionScriptCondition_jnew_1(j_node)
        else if (associated(DomSearchHelper_jm_getNodeNoThrow_2(TimeIntervalActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptConditionInterface => TimeIntervalActionScriptCondition_jnew_1(j_node)
        else if (associated(DomSearchHelper_jm_getNodeNoThrow_2(AlwaysActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptConditionInterface => AlwaysActionScriptCondition_jnew_1(j_node)
        end if
        jresult => j_profileActionScriptConditionInterface
        return
  end function
end module ProfileActionScriptConditionFactory_m

