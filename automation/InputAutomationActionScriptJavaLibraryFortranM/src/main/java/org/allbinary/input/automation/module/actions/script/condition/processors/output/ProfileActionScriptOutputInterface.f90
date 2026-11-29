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
module ProfileActionScriptOutputInterface_m
  use JR_m
  use ProfileActionScriptProcessorInterface_m
  implicit none

  type, extends(ProfileActionScriptProcessorInterface) :: ProfileActionScriptOutputInterface
  end type


contains

  function ProfileActionScriptOutputInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptOutputInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptOutputInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptOutputInterface_jnew_0() result(this)
    class(ProfileActionScriptOutputInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptOutputInterface'
  end function
end module ProfileActionScriptOutputInterface_m

