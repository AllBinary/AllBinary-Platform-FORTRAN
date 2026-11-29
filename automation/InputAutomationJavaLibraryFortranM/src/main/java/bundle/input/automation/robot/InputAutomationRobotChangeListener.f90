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
! package bundle.input.automation.robot
module InputAutomationRobotChangeListener_m
  use JR_m
  use InputAutomationRobotChangeEvent_m
  implicit none

  type, extends(JObject) :: InputAutomationRobotChangeListener
  contains
    procedure :: jm_onAdd_1 => InputAutomationRobotChangeListener_jm_onAdd_1
    procedure :: jm_onRemove_1 => InputAutomationRobotChangeListener_jm_onRemove_1
  end type


contains

  function InputAutomationRobotChangeListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotChangeListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotChangeListener)
      jresult => object
    end select
  end function

  function InputAutomationRobotChangeListener_jnew_0() result(this)
    class(InputAutomationRobotChangeListener), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationRobotChangeListener'
  end function

  recursive subroutine InputAutomationRobotChangeListener_jm_onAdd_1(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationRobotChangeListener), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    error stop 'AbstractMethodError: InputAutomationRobotChangeListener.onAdd'
  end subroutine

  recursive subroutine InputAutomationRobotChangeListener_jm_onRemove_1(this, j_inputAutomationRobotChangeEvent)
    class(InputAutomationRobotChangeListener), target :: this
    class(InputAutomationRobotChangeEvent), target, optional :: j_inputAutomationRobotChangeEvent
    error stop 'AbstractMethodError: InputAutomationRobotChangeListener.onRemove'
  end subroutine
end module InputAutomationRobotChangeListener_m

