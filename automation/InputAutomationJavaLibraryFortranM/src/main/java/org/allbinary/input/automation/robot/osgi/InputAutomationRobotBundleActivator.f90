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
! package org.allbinary.input.automation.robot.osgi
module InputAutomationRobotBundleActivator_m
  use JR_m
  use BundleActivator_m
  use BundleContext_m
  use ServiceFactory_m
  use ServiceReference_m
  use InputAutomationRobotChangeListener_m
  use InputAutomationRobotServiceInterface_m
  use InputRobotInterface_m
  use LogUtil_m
  use OSGIActivatorUtil_m
  use CommonStrings_m
  use InputAutomationRobotUtil_m
  use InputAutomationRobotChangeEvent_m
  implicit none

  type, extends(BundleActivator) :: InputAutomationRobotBundleActivator
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    type(JRef), allocatable :: f_inputRobotInterface(:)
    class(ServiceFactory), pointer :: f_serviceFactory => null()
  contains
    procedure :: jm_init_0 => InputAutomationRobotBundleActivator_jm_init_0
    procedure :: jm_registerAsService_1 => InputAutomationRobotBundleActivator_jm_registerAsService_1
    procedure :: jm_getInputAutomationRobotChangeListener_1 => InputAutomationRobotBundleActivator_jm_getInputAutomat_b99635ae
    procedure :: jm_addRobots_1 => InputAutomationRobotBundleActivator_jm_addRobots_1
    procedure :: jm_removeRobots_1 => InputAutomationRobotBundleActivator_jm_removeRobots_1
    procedure :: jm_start_1 => InputAutomationRobotBundleActivator_jm_start_1
    procedure :: jm_stop_1 => InputAutomationRobotBundleActivator_jm_stop_1
    procedure :: jm_getServiceFactory_0 => InputAutomationRobotBundleActivator_jm_getServiceFactory_0
    procedure :: jm_setServiceFactory_1 => InputAutomationRobotBundleActivator_jm_setServiceFactory_1
    procedure :: jm_getInputRobotInterface_0 => InputAutomationRobotBundleActivator_jm_getInputRobotInterface_0
    procedure :: jm_setInputRobotInterface_1 => InputAutomationRobotBundleActivator_jm_setInputRobotInterface_1
  end type


contains

  function InputAutomationRobotBundleActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotBundleActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotBundleActivator)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotBundleActivator_jnew_0() result(this)
    class(InputAutomationRobotBundleActivator), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationRobotBundleActivator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        call this%jm_init_0()
  end function

  recursive subroutine InputAutomationRobotBundleActivator_jm_init_0(this)
    class(InputAutomationRobotBundleActivator), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine InputAutomationRobotBundleActivator_jm_registerAsService_1(this, j_bundleContext)
    class(InputAutomationRobotBundleActivator), target :: this
    class(BundleContext), target, optional :: j_bundleContext
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call OSGIActivatorUtil_jm_registerAsService_3(j_bundleContext, this%jm_getServiceFactory_0(), 'InputAutomationRobotServiceInterface'%jm_getName_0())
  end subroutine

  recursive function InputAutomationRobotBundleActivator_jm_getInputAutomat_b99635ae(this, j_context) result(jresult)
    class(InputAutomationRobotBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationRobotChangeListener), pointer :: jresult
    class(ServiceReference), pointer :: j_serviceReference
    class(InputAutomationRobotChangeListener), pointer :: j_inputAutomationRobotChangeListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_serviceReference => j_context%jm_getServiceReference_1('InputAutomationRobotChangeListener'%jm_getName_0())
        if (associated(j_serviceReference)) then
            j_inputAutomationRobotChangeListener => InputAutomationRobotChangeListener_jcast(j_context%jm_getService_1(j_serviceReference))
            if ((.not. associated(j_inputAutomationRobotChangeListener))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult => j_inputAutomationRobotChangeListener
            return
        else
            call this%f_logUtil%jm_putF_3(('No ServiceReference: ' // 'InputAutomationRobotChangeListener'%jm_getName_0()), this, 'getInputAutomationRobotChangeListener')
            jresult => null()
            return
        end if
  end function

  recursive subroutine InputAutomationRobotBundleActivator_jm_addRobots_1(this, j_context)
    class(InputAutomationRobotBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationRobotChangeListener), pointer :: j_inputAutomationRobotChangeListener
    class(InputAutomationRobotChangeEvent), pointer :: j_inputAutomationRobotChangeEvent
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
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'addRobots')
            j_inputAutomationRobotChangeListener => this%jm_getInputAutomationRobotChangeListener_1(j_context)
            if (associated(j_inputAutomationRobotChangeListener)) then
                j_index = 0
                do
                    jtemp1 => this%jm_getInputRobotInterface_0()
                    if (.not. ((j_index < size(jtemp1, 1)))) exit
                    associate (jstaticref1 => this%jm_getInputRobotInterface_0())
                    j_inputAutomationRobotChangeEvent => InputAutomationRobotUtil_jm_getChangeEvent_1(jstaticref1((j_index) + 1))
                    end associate
                    call j_inputAutomationRobotChangeListener%jm_onAdd_1(j_inputAutomationRobotChangeEvent)
                    j_index = j_index + 1
                end do
            end if
  end subroutine

  recursive subroutine InputAutomationRobotBundleActivator_jm_removeRobots_1(this, j_context)
    class(InputAutomationRobotBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(InputAutomationRobotChangeListener), pointer :: j_inputAutomationRobotChangeListener
    class(InputAutomationRobotChangeEvent), pointer :: j_inputAutomationRobotChangeEvent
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
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'removeRobots')
            j_inputAutomationRobotChangeListener => this%jm_getInputAutomationRobotChangeListener_1(j_context)
            if (associated(j_inputAutomationRobotChangeListener)) then
                j_index = 0
                do
                    jtemp2 => this%jm_getInputRobotInterface_0()
                    if (.not. ((j_index < size(jtemp2, 1)))) exit
                    associate (jstaticref2 => this%jm_getInputRobotInterface_0())
                    j_inputAutomationRobotChangeEvent => InputAutomationRobotUtil_jm_getChangeEvent_1(jstaticref2((j_index) + 1))
                    end associate
                    call j_inputAutomationRobotChangeListener%jm_onRemove_1(j_inputAutomationRobotChangeEvent)
                    j_index = j_index + 1
                end do
            end if
  end subroutine

  recursive subroutine InputAutomationRobotBundleActivator_jm_start_1(this, j_context)
    class(InputAutomationRobotBundleActivator), target :: this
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
        call this%jm_addRobots_1(j_context)
        call this%jm_registerAsService_1(j_context)
  end subroutine

  recursive subroutine InputAutomationRobotBundleActivator_jm_stop_1(this, j_context)
    class(InputAutomationRobotBundleActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Stop', this, this%f_commonStrings%f_START)
        call this%jm_removeRobots_1(j_context)
  end subroutine

  recursive function InputAutomationRobotBundleActivator_jm_getServiceFactory_0(this) result(jresult)
    class(InputAutomationRobotBundleActivator), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_serviceFactory
        return
  end function

  recursive subroutine InputAutomationRobotBundleActivator_jm_setServiceFactory_1(this, j_serviceObject)
    class(InputAutomationRobotBundleActivator), target :: this
    class(ServiceFactory), target, optional :: j_serviceObject
        this%f_serviceFactory => j_serviceObject
  end subroutine

  recursive function InputAutomationRobotBundleActivator_jm_getInputRobotInterface_0(this) result(jresult)
    class(InputAutomationRobotBundleActivator), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_inputRobotInterface
        return
  end function

  recursive subroutine InputAutomationRobotBundleActivator_jm_setInputRobotInterface_1(this, j_inputRobotInterface)
    class(InputAutomationRobotBundleActivator), target :: this
    type(JRef) :: j_inputRobotInterface(:)
        this%f_inputRobotInterface = j_inputRobotInterface
  end subroutine
end module InputAutomationRobotBundleActivator_m

