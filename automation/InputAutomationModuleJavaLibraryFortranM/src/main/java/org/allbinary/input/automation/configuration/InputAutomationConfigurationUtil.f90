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
! package org.allbinary.input.automation.configuration
module InputAutomationConfigurationUtil_m
  use JR_m
  use InputAutomationModuleFactoryInterface_m
  use InputAutomationModuleConfiguration_m
  use InputAutomationConfigurationModuleChangeEvent_m
  implicit none

  type, extends(JObject) :: InputAutomationConfigurationUtil
  end type


contains

  function InputAutomationConfigurationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationConfigurationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationConfigurationUtil)
      jresult => object
    end select
  end function

  recursive function InputAutomationConfigurationUtil_jnew_0() result(this)
    class(InputAutomationConfigurationUtil), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationConfigurationUtil'
        continue
  end function

  recursive function InputAutomationConfigurationUtil_jm_getChangeEvent_1(j_inputAutomationModuleInterface) result(jresult)
    class(InputAutomationModuleFactoryInterface), target, optional :: j_inputAutomationModuleInterface
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: jresult
    class(InputAutomationModuleConfiguration), pointer :: j_inputAutomationModuleConfiguration
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: j_inputAutomationConfigurationModuleChangeEvent
        j_inputAutomationModuleConfiguration => InputAutomationModuleConfiguration_jnew_1(j_inputAutomationModuleInterface)
        j_inputAutomationConfigurationModuleChangeEvent => InputAutomationConfigurationModuleChangeEvent_jnew_1(j_inputAutomationModuleConfiguration)
        jresult => j_inputAutomationConfigurationModuleChangeEvent
        return
  end function
end module InputAutomationConfigurationUtil_m

