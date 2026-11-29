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
! package bundle.input.automation.module
module InputAutomationModuleServiceInterface_m
  use JR_m
  use InputAutomationModuleFactoryInterface_m
  use OSGIServiceInterface_m
  implicit none

  type, extends(OSGIServiceInterface) :: InputAutomationModuleServiceInterface
  contains
    procedure :: jm_getInputAutomationModuleInterfaceArray_0 => InputAutomationModuleServiceInterface_jm_getInputAutom_1e1b1196
  end type


contains

  function InputAutomationModuleServiceInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleServiceInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleServiceInterface)
      jresult => object
    end select
  end function

  function InputAutomationModuleServiceInterface_jnew_0() result(this)
    class(InputAutomationModuleServiceInterface), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleServiceInterface'
  end function

  recursive function InputAutomationModuleServiceInterface_jm_getInputAutom_1e1b1196(this) result(jresult)
    class(InputAutomationModuleServiceInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: InputAutomationModuleServiceInterface.getInputAutomationModuleInterfaceArray'
  end function
end module InputAutomationModuleServiceInterface_m

