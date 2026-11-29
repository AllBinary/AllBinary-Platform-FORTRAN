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
module ProfileActionScriptConditionInterface_m
  use JR_m
  use ProfileActionScriptItemInterface_m
  use ProfileActionScriptNodeInterface_m
  use ProfileActionScriptProcessorInterface_m
  use Long_m
  use CustomTreeNodeInterface_m
  implicit none

  type, extends(ProfileActionScriptNodeInterface) :: ProfileActionScriptConditionInterface
  contains
    procedure :: jm_addProcessor_1 => ProfileActionScriptConditionInterface_jm_addProcessor_1
    procedure :: jm_removeProcessor_1 => ProfileActionScriptConditionInterface_jm_removeProcessor_1
    procedure :: jm_shouldProcess_1 => ProfileActionScriptConditionInterface_jm_shouldProcess_1
  end type


contains

  function ProfileActionScriptConditionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptConditionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptConditionInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptConditionInterface_jnew_0() result(this)
    class(ProfileActionScriptConditionInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptConditionInterface'
  end function

  recursive subroutine ProfileActionScriptConditionInterface_jm_addProcessor_1(this, j_profileActionProcessorInterface)
    class(ProfileActionScriptConditionInterface), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    error stop 'AbstractMethodError: ProfileActionScriptConditionInterface.addProcessor'
  end subroutine

  recursive subroutine ProfileActionScriptConditionInterface_jm_removeProcessor_1(this, j_profileActionProcessorInterface)
    class(ProfileActionScriptConditionInterface), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    error stop 'AbstractMethodError: ProfileActionScriptConditionInterface.removeProcessor'
  end subroutine

  recursive function ProfileActionScriptConditionInterface_jm_shouldProcess_1(this, j_frame) result(jresult)
    class(ProfileActionScriptConditionInterface), target :: this
    integer(8), value :: j_frame
    logical :: jresult
    error stop 'AbstractMethodError: ProfileActionScriptConditionInterface.shouldProcess'
  end function
end module ProfileActionScriptConditionInterface_m

