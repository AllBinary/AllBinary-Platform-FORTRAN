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
module InputAutomationModuleBundleActivator_m
  use JR_m
  use BundleActivator_m
  use BundleContext_m
  use ServiceFactory_m
  use ServiceReference_m
  use InputAutomationModuleServiceInterface_m
  use InputAutomationConfigurationModuleChangeListener_m
  use InputAutomationConfigurationModuleChangeEvent_m
  use InputAutomationConfigurationUtil_m
  use InputAutomationModuleFactoryInterface_m
  use LogUtil_m
  use OSGIActivatorUtil_m
  use CommonStrings_m
  implicit none

  type, extends(BundleActivator) :: InputAutomationModuleBundleActivator
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    type(JRef), allocatable :: f_inputAutomationModuleInterface(:)
    class(ServiceFactory), pointer :: f_serviceFactory => null()
  contains
    procedure :: jm_init_0 => InputAutomationModuleBundleActivator_jm_init_0
    procedure :: jm_getInputAutomationConfigurationModuleChangeListener_1 => InputAutomationModuleBundleActivator_jm_getInputAutoma_cf09a56a
    procedure :: jm_addModules_1 => InputAutomationModuleBundleActivator_jm_addModules_1
    procedure :: jm_registerAsService_1 => InputAutomationModuleBundleActivator_jm_registerAsService_1
    procedure :: jm_removeModules_1 => InputAutomationModuleBundleActivator_jm_removeModules_1
    procedure :: jm_start_1 => InputAutomationModuleBundleActivator_jm_start_1
    procedure :: jm_stop_1 => InputAutomationModuleBundleActivator_jm_stop_1
    procedure :: jm_getInputAutomationModuleInterface_0 => InputAutomationModuleBundleActivator_jm_getInputAutoma_d4ea3c30
    procedure :: jm_setInputAutomationModuleInterface_1 => InputAutomationModuleBundleActivator_jm_setInputAutoma_a713393d
    procedure :: jm_getServiceFactory_0 => InputAutomationModuleBundleActivator_jm_getServiceFactory_0
    procedure :: jm_setServiceFactory_1 => InputAutomationModuleBundleActivator_jm_setServiceFactory_1
  end type


contains

  function InputAutomationModuleBundleActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleBundleActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleBundleActivator)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleBundleActivator_jnew_0() result(this)
    class(InputAutomationModuleBundleActivator), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleBundleActivator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        call this%jm_init_0()
  end function

  recursive subroutine InputAutomationModuleBundleActivator_jm_init_0(this)
    class(InputAutomationModuleBundleActivator), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function InputAutomationModuleBundleActivator_jm_getInputAutoma_cf09a56a(this, j_context) result(jresult)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationConfigurationModuleChangeListener), pointer :: jresult
    class(ServiceReference), pointer :: j_serviceReference
    class(InputAutomationConfigurationModuleChangeListener), pointer :: j_inputAutomationConfigurationModuleChangeListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_serviceReference => j_context%jm_getServiceReference_1('InputAutomationConfigurationModuleChangeListener'%jm_getName_0())
        if (associated(j_serviceReference)) then
            j_inputAutomationConfigurationModuleChangeListener => InputAutomationConfigurationModuleChangeListener_jcast(j_context%jm_getService_1(j_serviceReference))
            if ((.not. associated(j_inputAutomationConfigurationModuleChangeListener))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult => j_inputAutomationConfigurationModuleChangeListener
            return
        else
            call this%f_logUtil%jm_putF_3(('No ServiceReference: ' // 'InputAutomationConfigurationModuleChangeListener'%jm_getName_0()), this, 'addModules')
            jresult => null()
            return
        end if
  end function

  recursive subroutine InputAutomationModuleBundleActivator_jm_addModules_1(this, j_context)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationConfigurationModuleChangeListener), pointer :: j_inputAutomationConfigurationModuleChangeListener
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: j_inputAutomationConfigurationModuleChangeEvent
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'addModules')
            j_inputAutomationConfigurationModuleChangeListener => this%jm_getInputAutomationConfigurationModuleChangeListener_1(j_context)
            if (associated(j_inputAutomationConfigurationModuleChangeListener)) then
                j_index = 0
                do
                    jtemp1 => this%jm_getInputAutomationModuleInterface_0()
                    if (.not. ((j_index < size(jtemp1, 1)))) exit
                    associate (jstaticref1 => this%jm_getInputAutomationModuleInterface_0())
                    j_inputAutomationConfigurationModuleChangeEvent => InputAutomationConfigurationUtil_jm_getChangeEvent_1(jstaticref1((j_index) + 1))
                    end associate
                    call j_inputAutomationConfigurationModuleChangeListener%jm_onAdd_1(j_inputAutomationConfigurationModuleChangeEvent)
                    j_index = j_index + 1
                end do
            end if
  end subroutine

  recursive subroutine InputAutomationModuleBundleActivator_jm_registerAsService_1(this, j_bundleContext)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_bundleContext
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call OSGIActivatorUtil_jm_registerAsService_3(j_bundleContext, this%jm_getServiceFactory_0(), 'InputAutomationModuleServiceInterface'%jm_getName_0())
  end subroutine

  recursive subroutine InputAutomationModuleBundleActivator_jm_removeModules_1(this, j_context)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationConfigurationModuleChangeListener), pointer :: j_inputAutomationConfigurationModuleChangeListener
    class(InputAutomationConfigurationModuleChangeEvent), pointer :: j_inputAutomationConfigurationModuleChangeEvent
    integer(4) :: j_index
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'removeModules')
            j_inputAutomationConfigurationModuleChangeListener => this%jm_getInputAutomationConfigurationModuleChangeListener_1(j_context)
            if (associated(j_inputAutomationConfigurationModuleChangeListener)) then
                j_index = 0
                do
                    jtemp2 => this%jm_getInputAutomationModuleInterface_0()
                    if (.not. ((j_index < size(jtemp2, 1)))) exit
                    associate (jstaticref2 => this%jm_getInputAutomationModuleInterface_0())
                    j_inputAutomationConfigurationModuleChangeEvent => InputAutomationConfigurationUtil_jm_getChangeEvent_1(jstaticref2((j_index) + 1))
                    end associate
                    call j_inputAutomationConfigurationModuleChangeListener%jm_onRemove_1(j_inputAutomationConfigurationModuleChangeEvent)
                    j_index = j_index + 1
                end do
            end if
  end subroutine

  recursive subroutine InputAutomationModuleBundleActivator_jm_start_1(this, j_context)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_START)
        call this%jm_addModules_1(j_context)
        call this%jm_registerAsService_1(j_context)
  end subroutine

  recursive subroutine InputAutomationModuleBundleActivator_jm_stop_1(this, j_context)
    class(InputAutomationModuleBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'stop')
        call this%jm_removeModules_1(j_context)
  end subroutine

  recursive function InputAutomationModuleBundleActivator_jm_getInputAutoma_d4ea3c30(this) result(jresult)
    class(InputAutomationModuleBundleActivator), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_inputAutomationModuleInterface
        return
  end function

  recursive subroutine InputAutomationModuleBundleActivator_jm_setInputAutoma_a713393d(this, j_inputAutomationModuleInterface)
    class(InputAutomationModuleBundleActivator), target :: this
    type(JRef) :: j_inputAutomationModuleInterface(:)
        this%f_inputAutomationModuleInterface = j_inputAutomationModuleInterface
  end subroutine

  recursive function InputAutomationModuleBundleActivator_jm_getServiceFactory_0(this) result(jresult)
    class(InputAutomationModuleBundleActivator), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_serviceFactory
        return
  end function

  recursive subroutine InputAutomationModuleBundleActivator_jm_setServiceFactory_1(this, j_serviceObject)
    class(InputAutomationModuleBundleActivator), target :: this
    class(ServiceFactory), target, optional :: j_serviceObject
        this%f_serviceFactory => j_serviceObject
  end subroutine
end module InputAutomationModuleBundleActivator_m

