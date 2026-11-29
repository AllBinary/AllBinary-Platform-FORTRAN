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
! package bundle.input.automation.module.configuration
module InputAutomationConfigurationModuleChangeListener_m
  use JR_m
  use InputAutomationConfigurationModuleChangeEvent_m
  implicit none

  type, extends(JObject) :: InputAutomationConfigurationModuleChangeListener
  contains
    procedure :: jm_onAdd_1 => InputAutomationConfigurationModuleChangeListener_jm_onAdd_1
    procedure :: jm_onRemove_1 => InputAutomationConfigurationModuleChangeListener_jm_onRemove_1
  end type


contains

  function InputAutomationConfigurationModuleChangeListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationConfigurationModuleChangeListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationConfigurationModuleChangeListener)
      jresult => object
    end select
  end function

  function InputAutomationConfigurationModuleChangeListener_jnew_0() result(this)
    class(InputAutomationConfigurationModuleChangeListener), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationConfigurationModuleChangeListener'
  end function

  recursive subroutine InputAutomationConfigurationModuleChangeListener_jm_onAdd_1(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationConfigurationModuleChangeListener), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    error stop 'AbstractMethodError: InputAutomationConfigurationModuleChangeListener.onAdd'
  end subroutine

  recursive subroutine InputAutomationConfigurationModuleChangeListener_jm_onRemove_1(this, j_inputAutomationConfigurationChangeEvent)
    class(InputAutomationConfigurationModuleChangeListener), target :: this
    class(InputAutomationConfigurationModuleChangeEvent), target, optional :: j_inputAutomationConfigurationChangeEvent
    error stop 'AbstractMethodError: InputAutomationConfigurationModuleChangeListener.onRemove'
  end subroutine
end module InputAutomationConfigurationModuleChangeListener_m

