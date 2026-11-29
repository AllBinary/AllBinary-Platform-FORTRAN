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
! package org.allbinary.input.automation.module.game
module BasicGameInputAutomationActionInterface_m
  use JR_m
  use InputAutomationActionInterface_m
  use Rectangle_m
  implicit none

  type, extends(InputAutomationActionInterface) :: BasicGameInputAutomationActionInterface
  contains
    procedure :: jm_attack_1 => BasicGameInputAutomationActionInterface_jm_attack_1
    procedure :: jm_target_1 => BasicGameInputAutomationActionInterface_jm_target_1
  end type


contains

  function BasicGameInputAutomationActionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGameInputAutomationActionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGameInputAutomationActionInterface)
      jresult => object
    end select
  end function

  function BasicGameInputAutomationActionInterface_jnew_0() result(this)
    class(BasicGameInputAutomationActionInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicGameInputAutomationActionInterface'
  end function

  recursive subroutine BasicGameInputAutomationActionInterface_jm_attack_1(this, j_rectangle)
    class(BasicGameInputAutomationActionInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    error stop 'AbstractMethodError: BasicGameInputAutomationActionInterface.attack'
  end subroutine

  recursive subroutine BasicGameInputAutomationActionInterface_jm_target_1(this, j_rectangle)
    class(BasicGameInputAutomationActionInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    error stop 'AbstractMethodError: BasicGameInputAutomationActionInterface.target'
  end subroutine
end module BasicGameInputAutomationActionInterface_m

