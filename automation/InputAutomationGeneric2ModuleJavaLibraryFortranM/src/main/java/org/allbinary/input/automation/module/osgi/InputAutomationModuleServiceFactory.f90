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
! package org.allbinary.input.automation.module.osgi
module InputAutomationModuleServiceFactory_m
  use JR_m
  use Bundle_m
  use ServiceFactory_m
  use ServiceRegistration_m
  use InputAutomationModuleService_m
  use InputAutomationModuleFactoryInterface_m
  use LogUtil_m
  use CommonStrings_m
  implicit none

  type, extends(ServiceFactory) :: InputAutomationModuleServiceFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    type(JRef), allocatable :: f_inputAutomationModuleInterfaceArray(:)
  contains
    procedure :: jm_getService_2 => InputAutomationModuleServiceFactory_jm_getService_2
    procedure :: jm_ungetService_3 => InputAutomationModuleServiceFactory_jm_ungetService_3
    procedure :: jm_getInputAutomationModuleInterfaceArray_0 => InputAutomationModuleServiceFactory_jm_getInputAutomat_e79f85e7
    procedure :: jm_setInputAutomationModuleInterfaceArray_1 => InputAutomationModuleServiceFactory_jm_setInputAutomat_fd06d05c
  end type


contains

  function InputAutomationModuleServiceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleServiceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleServiceFactory)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleServiceFactory_jnew_0() result(this)
    class(InputAutomationModuleServiceFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleServiceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        continue
  end function

  recursive function InputAutomationModuleServiceFactory_jm_getService_2(this, j_bundle, j_registration) result(jresult)
    class(InputAutomationModuleServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getService')
        jresult => InputAutomationModuleService_jnew_1(this%jm_getInputAutomationModuleInterfaceArray_0())
        return
  end function

  recursive subroutine InputAutomationModuleServiceFactory_jm_ungetService_3(this, j_bundle, j_registration, j_service)
    class(InputAutomationModuleServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), target, optional :: j_service
    continue
  end subroutine

  recursive function InputAutomationModuleServiceFactory_jm_getInputAutomat_e79f85e7(this) result(jresult)
    class(InputAutomationModuleServiceFactory), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_inputAutomationModuleInterfaceArray
        return
  end function

  recursive subroutine InputAutomationModuleServiceFactory_jm_setInputAutomat_fd06d05c(this, j_inputAutomationModuleInterfaceArray)
    class(InputAutomationModuleServiceFactory), target :: this
    type(JRef) :: j_inputAutomationModuleInterfaceArray(:)
        this%f_inputAutomationModuleInterfaceArray = j_inputAutomationModuleInterfaceArray
  end subroutine
end module InputAutomationModuleServiceFactory_m

