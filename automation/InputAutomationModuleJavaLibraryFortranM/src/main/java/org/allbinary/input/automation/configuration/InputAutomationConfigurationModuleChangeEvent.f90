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
module InputAutomationConfigurationModuleChangeEvent_m
  use JR_m
  use InputAutomationModuleConfiguration_m
  implicit none

  type, extends(JObject) :: InputAutomationConfigurationModuleChangeEvent
    class(InputAutomationModuleConfiguration), pointer :: f_inputAutomationModuleConfiguration => null()
  contains
    procedure :: jm_getInputAutomationModuleConfiguration_0 => InputAutomationConfigurationModuleChangeEvent_jm_getIn_c226d76a
    procedure :: jm_setInputAutomationModuleConfiguration_1 => InputAutomationConfigurationModuleChangeEvent_jm_setIn_2e326e77
  end type


contains

  function InputAutomationConfigurationModuleChangeEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationConfigurationModuleChangeEvent)
      jresult => object
    end select
  end function

  recursive function InputAutomationConfigurationModuleChangeEvent_jnew_1(j_inputAutomationModuleConfiguration) result(this)
    class(InputAutomationModuleConfiguration), target, optional :: j_inputAutomationModuleConfiguration
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationConfigurationModuleChangeEvent'
    
        call this%jm_setInputAutomationModuleConfiguration_1(j_inputAutomationModuleConfiguration)
  end function

  recursive function InputAutomationConfigurationModuleChangeEvent_jm_getIn_c226d76a(this) result(jresult)
    class(InputAutomationConfigurationModuleChangeEvent), target :: this
    class(InputAutomationModuleConfiguration), pointer :: jresult
        jresult => this%f_inputAutomationModuleConfiguration
        return
  end function

  recursive subroutine InputAutomationConfigurationModuleChangeEvent_jm_setIn_2e326e77(this, j_inputAutomationModuleConfiguration)
    class(InputAutomationConfigurationModuleChangeEvent), target :: this
    class(InputAutomationModuleConfiguration), target, optional :: j_inputAutomationModuleConfiguration
        this%f_inputAutomationModuleConfiguration => j_inputAutomationModuleConfiguration
  end subroutine
end module InputAutomationConfigurationModuleChangeEvent_m

