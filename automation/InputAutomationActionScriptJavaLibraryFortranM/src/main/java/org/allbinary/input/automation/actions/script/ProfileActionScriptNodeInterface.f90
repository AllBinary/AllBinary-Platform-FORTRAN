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
! package org.allbinary.input.automation.actions.script
module ProfileActionScriptNodeInterface_m
  use JR_m
  use DomNodeInterface_m
  implicit none

  type, extends(DomNodeInterface) :: ProfileActionScriptNodeInterface
  contains
    procedure :: jm_addCondition_1 => ProfileActionScriptNodeInterface_jm_addCondition_1
    procedure :: jm_removeCondition_1 => ProfileActionScriptNodeInterface_jm_removeCondition_1
  end type


contains

  function ProfileActionScriptNodeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptNodeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptNodeInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptNodeInterface_jnew_0() result(this)
    class(ProfileActionScriptNodeInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptNodeInterface'
  end function

  recursive subroutine ProfileActionScriptNodeInterface_jm_addCondition_1(this, j_profileActionConditionInterface)
    class(ProfileActionScriptNodeInterface), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionConditionInterface
    error stop 'AbstractMethodError: ProfileActionScriptNodeInterface.addCondition'
  end subroutine

  recursive subroutine ProfileActionScriptNodeInterface_jm_removeCondition_1(this, j_profileActionConditionInterface)
    class(ProfileActionScriptNodeInterface), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionConditionInterface
    error stop 'AbstractMethodError: ProfileActionScriptNodeInterface.removeCondition'
  end subroutine
end module ProfileActionScriptNodeInterface_m

