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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ProfileActionScriptOutputFactory_m
  use JR_m
  use DomSearchHelper_m
  use Node_m
  use ProfileActionScriptOutputInterface_m
  use ImageActionScriptOutputData_m
  use ImageActionScriptOutput_m
  implicit none

  type, extends(JObject) :: ProfileActionScriptOutputFactory
  end type


contains

  function ProfileActionScriptOutputFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptOutputFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptOutputFactory)
      jresult => object
    end select
  end function

  recursive function ProfileActionScriptOutputFactory_jnew_0() result(this)
    class(ProfileActionScriptOutputFactory), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptOutputFactory'
        continue
  end function

  recursive function ProfileActionScriptOutputFactory_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(ProfileActionScriptOutputInterface), pointer :: jresult
    class(ProfileActionScriptOutputInterface), pointer :: j_profileActionScriptOutputInterface
        j_profileActionScriptOutputInterface => null()
        if (associated(DomSearchHelper_jm_getNodeNoThrow_2(ImageActionScriptOutputData_jstatic_NAME(), j_node%jm_getChildNodes_0()))) then
            j_profileActionScriptOutputInterface => ImageActionScriptOutput_jnew_1(j_node)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_profileActionScriptOutputInterface
        return
  end function
end module ProfileActionScriptOutputFactory_m

