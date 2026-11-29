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
! package bundle.input.automation.robot
module InputAutomationRobotServiceInterface_m
  use JR_m
  use InputRobotInterface_m
  use OSGIServiceInterface_m
  implicit none

  type, extends(OSGIServiceInterface) :: InputAutomationRobotServiceInterface
  contains
    procedure :: jm_getInputRobotInterfaceArray_0 => InputAutomationRobotServiceInterface_jm_getInputRobotI_5d89327d
  end type


contains

  function InputAutomationRobotServiceInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotServiceInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotServiceInterface)
      jresult => object
    end select
  end function

  function InputAutomationRobotServiceInterface_jnew_0() result(this)
    class(InputAutomationRobotServiceInterface), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationRobotServiceInterface'
  end function

  recursive function InputAutomationRobotServiceInterface_jm_getInputRobotI_5d89327d(this) result(jresult)
    class(InputAutomationRobotServiceInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: InputAutomationRobotServiceInterface.getInputRobotInterfaceArray'
  end function
end module InputAutomationRobotServiceInterface_m

