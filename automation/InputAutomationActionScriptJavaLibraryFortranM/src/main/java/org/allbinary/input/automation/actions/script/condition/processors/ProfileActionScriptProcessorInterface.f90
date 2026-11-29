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
! package org.allbinary.input.automation.actions.script.condition.processors
module ProfileActionScriptProcessorInterface_m
  use JR_m
  use DomNodeInterface_m
  use ProfileActionScriptItemInterface_m
  use CustomTreeNodeInterface_m
  implicit none

  type, extends(CustomTreeNodeInterface) :: ProfileActionScriptProcessorInterface
  end type


contains

  function ProfileActionScriptProcessorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptProcessorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptProcessorInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptProcessorInterface_jnew_0() result(this)
    class(ProfileActionScriptProcessorInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptProcessorInterface'
  end function
end module ProfileActionScriptProcessorInterface_m

