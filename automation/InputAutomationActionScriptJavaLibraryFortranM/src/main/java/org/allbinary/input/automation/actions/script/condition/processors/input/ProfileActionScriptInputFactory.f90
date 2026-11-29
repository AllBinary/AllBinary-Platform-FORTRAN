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
module ProfileActionScriptInputFactory_m
  use JR_m
  use DomSearchHelper_m
  use Node_m
  use ProfileActionScriptInputInterface_m
  use KeyboardActionScriptInputData_m
  use MouseActionScriptInputData_m
  use MouseActionScriptInput_m
  use KeyboardActionScriptInput_m
  implicit none

  type, extends(JObject) :: ProfileActionScriptInputFactory
  end type


contains

  function ProfileActionScriptInputFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptInputFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptInputFactory)
      jresult => object
    end select
  end function

  recursive function ProfileActionScriptInputFactory_jnew_0() result(this)
    class(ProfileActionScriptInputFactory), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptInputFactory'
        continue
  end function

  recursive function ProfileActionScriptInputFactory_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(ProfileActionScriptInputInterface), pointer :: jresult
    class(ProfileActionScriptInputInterface), pointer :: j_profileActionScriptInputInterface
        j_profileActionScriptInputInterface => null()
        if (associated(DomSearchHelper_jm_getNodeNoThrow_2(KeyboardActionScriptInputData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptInputInterface => KeyboardActionScriptInput_jnew_1(j_node)
        else if (associated(DomSearchHelper_jm_getNodeNoThrow_2(MouseActionScriptInputData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptInputInterface => MouseActionScriptInput_jnew_1(j_node)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_profileActionScriptInputInterface
        return
  end function
end module ProfileActionScriptInputFactory_m

