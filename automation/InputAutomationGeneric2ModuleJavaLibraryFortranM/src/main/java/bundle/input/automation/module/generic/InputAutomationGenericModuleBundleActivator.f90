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
! package bundle.input.automation.module.generic
module InputAutomationGenericModuleBundleActivator_m
  use JR_m
  use InputAutomationGenericModuleServiceFactory_m
  use InputAutomationModuleBundleActivator_m
  implicit none

  type, extends(InputAutomationModuleBundleActivator) :: InputAutomationGenericModuleBundleActivator
  contains
    procedure :: jm_init_0 => InputAutomationGenericModuleBundleActivator_jm_init_0
  end type


contains

  function InputAutomationGenericModuleBundleActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationGenericModuleBundleActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationGenericModuleBundleActivator)
      jresult => object
    end select
  end function

  recursive function InputAutomationGenericModuleBundleActivator_jnew_0() result(this)
    class(InputAutomationGenericModuleBundleActivator), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationGenericModuleBundleActivator'
        continue
  end function

  recursive subroutine InputAutomationGenericModuleBundleActivator_jm_init_0(this)
    class(InputAutomationGenericModuleBundleActivator), target :: this
    class(InputAutomationGenericModuleServiceFactory), pointer :: j_inputAutomationGenericModuleServiceFactory
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputAutomationGenericModuleServiceFactory => InputAutomationGenericModuleServiceFactory_jm_getInstance_0()
        call this%jm_setInputAutomationModuleInterface_1(j_inputAutomationGenericModuleServiceFactory%jm_getInputAutomationModuleInterfaceArray_0())
        call this%jm_setServiceFactory_1(j_inputAutomationGenericModuleServiceFactory)
  end subroutine
end module InputAutomationGenericModuleBundleActivator_m

function InputAutomationGenericModuleBundleActivator_jnew_0_jext() result(this)
  use InputAutomationGenericModuleBundleActivator_m, only: JObject, InputAutomationGenericModuleBundleActivator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InputAutomationGenericModuleBundleActivator_jnew_0()
end function

