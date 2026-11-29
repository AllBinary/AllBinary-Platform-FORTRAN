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
module InputAutomationBundleActivatorListenerInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: InputAutomationBundleActivatorListenerInterface
  contains
    procedure :: jm_registerAsService_0 => InputAutomationBundleActivatorListenerInterface_jm_reg_0bddb441
    procedure :: jm_useServices_0 => InputAutomationBundleActivatorListenerInterface_jm_use_d665c746
  end type


contains

  function InputAutomationBundleActivatorListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationBundleActivatorListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationBundleActivatorListenerInterface)
      jresult => object
    end select
  end function

  function InputAutomationBundleActivatorListenerInterface_jnew_0() result(this)
    class(InputAutomationBundleActivatorListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationBundleActivatorListenerInterface'
  end function

  recursive subroutine InputAutomationBundleActivatorListenerInterface_jm_reg_0bddb441(this)
    class(InputAutomationBundleActivatorListenerInterface), target :: this
    error stop 'AbstractMethodError: InputAutomationBundleActivatorListenerInterface.registerAsService'
  end subroutine

  recursive subroutine InputAutomationBundleActivatorListenerInterface_jm_use_d665c746(this)
    class(InputAutomationBundleActivatorListenerInterface), target :: this
    error stop 'AbstractMethodError: InputAutomationBundleActivatorListenerInterface.useServices'
  end subroutine
end module InputAutomationBundleActivatorListenerInterface_m

