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
! package bundle.input.automation
module InputAutomationBundleActivator_m
  use JR_m
  use BundleActivator_m
  use BundleContext_m
  use InputAutomationConfigurationModuleChangeListener_m
  use InputAutomationRobotChangeListener_m
  use InputAutomationJFrame_m
  use InputAutomationModuleServiceConsumer_m
  use InputAutomationNewBundleRunnable_m
  use InputAutomationServiceFactory_m
  use InputAutomationRobotServiceConsumer_m
  use LogUtil_m
  use OSGIActivatorUtil_m
  use CommonStrings_m
  use Thread_m
  use InputAutomationBundleActivatorListenerInterface_m
  implicit none

  type, extends(BundleActivator) :: InputAutomationBundleActivator
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_start_1 => InputAutomationBundleActivator_jm_start_1
    procedure :: jm_registerAsService_0 => InputAutomationBundleActivator_jm_registerAsService_0
    procedure :: jm_useServices_0 => InputAutomationBundleActivator_jm_useServices_0
    procedure :: jm_stop_1 => InputAutomationBundleActivator_jm_stop_1
  end type

  ! InputAutomationBundleActivator used as a InputAutomationBundleActivatorListenerInterface
  type, extends(InputAutomationBundleActivatorListenerInterface) :: InputAutomationBundleActivator_jas_InputAutomationBund_4f2f8123
    class(InputAutomationBundleActivator), pointer :: jtarget => null()
  contains
    procedure :: jm_registerAsService_0 => InputAutomationBundleActivator_jas_InputAutomationBund_2781cc11
    procedure :: jm_useServices_0 => InputAutomationBundleActivator_jas_InputAutomationBund_25abfb16
  end type

  class(Thread), pointer, save :: InputAutomationBundleActivator_jcell_moduleManagementThread => null()
  logical, save :: InputAutomationBundleActivator_jset_moduleManagementThread = .false.
  class(BundleContext), pointer, save :: InputAutomationBundleActivator_jcell_bundleContext => null()
  logical, save :: InputAutomationBundleActivator_jset_bundleContext = .false.

contains

  function InputAutomationBundleActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationBundleActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationBundleActivator)
      jresult => object
    class is (InputAutomationBundleActivator_jas_InputAutomationBund_4f2f8123)
      jresult => object%jtarget
    end select
  end function

  function InputAutomationBundleActivator_jas_InputAutomationBund_387f4e92(object) result(jresult)
    class(InputAutomationBundleActivator), target :: object
    class(InputAutomationBundleActivator_jas_InputAutomationBund_4f2f8123), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InputAutomationBundleActivator'
    jresult%jtarget => object
  end function

  recursive subroutine InputAutomationBundleActivator_jas_InputAutomationBund_2781cc11(this)
    class(InputAutomationBundleActivator_jas_InputAutomationBund_4f2f8123), target :: this
    call this%jtarget%jm_registerAsService_0()
  end subroutine

  recursive subroutine InputAutomationBundleActivator_jas_InputAutomationBund_25abfb16(this)
    class(InputAutomationBundleActivator_jas_InputAutomationBund_4f2f8123), target :: this
    call this%jtarget%jm_useServices_0()
  end subroutine

  function InputAutomationBundleActivator_jstatic_moduleManagementThread() result(jresult)
    class(Thread), pointer :: jresult
    if (.not. InputAutomationBundleActivator_jset_moduleManagementThread) then
      InputAutomationBundleActivator_jset_moduleManagementThread = .true.
    end if
    jresult => InputAutomationBundleActivator_jcell_moduleManagementThread
  end function

  subroutine InputAutomationBundleActivator_jsetstatic_moduleManage_69a27805(jvalue)
    class(Thread), target, optional :: jvalue
    InputAutomationBundleActivator_jset_moduleManagementThread = .true.
    if (present(jvalue)) then
      InputAutomationBundleActivator_jcell_moduleManagementThread => jvalue
    else
      InputAutomationBundleActivator_jcell_moduleManagementThread => null()
    end if
  end subroutine

  function InputAutomationBundleActivator_jstatic_bundleContext() result(jresult)
    class(BundleContext), pointer :: jresult
    if (.not. InputAutomationBundleActivator_jset_bundleContext) then
      InputAutomationBundleActivator_jset_bundleContext = .true.
    end if
    jresult => InputAutomationBundleActivator_jcell_bundleContext
  end function

  subroutine InputAutomationBundleActivator_jsetstatic_bundleContext(jvalue)
    class(BundleContext), target, optional :: jvalue
    InputAutomationBundleActivator_jset_bundleContext = .true.
    if (present(jvalue)) then
      InputAutomationBundleActivator_jcell_bundleContext => jvalue
    else
      InputAutomationBundleActivator_jcell_bundleContext => null()
    end if
  end subroutine

  function InputAutomationBundleActivator_jnew_0() result(this)
    class(InputAutomationBundleActivator), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationBundleActivator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function InputAutomationBundleActivator_jm_getBundleContext_0() result(jresult)
    class(BundleContext), pointer :: jresult
        jresult => InputAutomationBundleActivator_jstatic_bundleContext()
        return
  end function

  recursive subroutine InputAutomationBundleActivator_jm_start_1(this, j_bundleContext)
    class(InputAutomationBundleActivator), target :: this
    class(BundleContext), target, optional :: j_bundleContext
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_START)
            call InputAutomationBundleActivator_jsetstatic_bundleContext(j_bundleContext)
            call InputAutomationBundleActivator_jsetstatic_moduleManage_69a27805(Thread_jnew_1(InputAutomationNewBundleRunnable_jnew_1(this)))
            associate (jstaticref1 => InputAutomationBundleActivator_jstatic_moduleManagementThread())
            call jstaticref1%jm_start_0()
            end associate
            call InputAutomationJFrame_jm_create_1(InputAutomationBundleActivator_jas_InputAutomationBund_387f4e92(this))
  end subroutine

  recursive subroutine InputAutomationBundleActivator_jm_registerAsService_0(this)
    class(InputAutomationBundleActivator), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call OSGIActivatorUtil_jm_registerAsService_3(this%jm_getBundleContext_0(), InputAutomationServiceFactory_jm_getInstance_0(), 'InputAutomationConfigurationModuleChangeListener'%jm_getName_0())
        call OSGIActivatorUtil_jm_registerAsService_3(this%jm_getBundleContext_0(), InputAutomationServiceFactory_jm_getInstance_0(), 'InputAutomationRobotChangeListener'%jm_getName_0())
  end subroutine

  recursive subroutine InputAutomationBundleActivator_jm_useServices_0(this)
    class(InputAutomationBundleActivator), target :: this
    class(InputAutomationRobotServiceConsumer), pointer :: jtemp1
    class(InputAutomationModuleServiceConsumer), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => InputAutomationRobotServiceConsumer_jnew_1(this%jm_getBundleContext_0())
        call jtemp1%jm_process_0()
        jtemp2 => InputAutomationModuleServiceConsumer_jnew_1(this%jm_getBundleContext_0())
        call jtemp2%jm_process_0()
  end subroutine

  recursive subroutine InputAutomationBundleActivator_jm_stop_1(this, j_context)
    class(InputAutomationBundleActivator), target :: this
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
        if (associated(InputAutomationJFrame_jm_getInstance_0())) then
            call InputAutomationJFrame_jm_destroy_0()
        else
            call this%f_logUtil%jm_putF_3('Nothing to stop', this, 'stop')
        end if
  end subroutine
end module InputAutomationBundleActivator_m

