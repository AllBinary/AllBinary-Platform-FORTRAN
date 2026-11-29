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
module InputAutomationRobotService_m
  use JR_m
  use InputRobotInterface_m
  use InputAutomationRobotServiceInterface_m
  implicit none

  type, extends(InputAutomationRobotServiceInterface) :: InputAutomationRobotService
    type(JRef), allocatable :: f_inputRobotInterfaceArray(:)
  contains
    procedure :: jm_getInputRobotInterfaceArray_0 => InputAutomationRobotService_jm_getInputRobotInterfaceArray_0
    procedure :: jm_setInputRobotInterfaceArray_1 => InputAutomationRobotService_jm_setInputRobotInterfaceArray_1
  end type


contains

  function InputAutomationRobotService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotService)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotService_jnew_1(j_inputRobotInterfaceArray) result(this)
    type(JRef) :: j_inputRobotInterfaceArray(:)
    class(InputAutomationRobotService), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationRobotService'
    
        call this%jm_setInputRobotInterfaceArray_1(j_inputRobotInterfaceArray)
  end function

  recursive function InputAutomationRobotService_jm_getInputRobotInterfaceArray_0(this) result(jresult)
    class(InputAutomationRobotService), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_inputRobotInterfaceArray
        return
  end function

  recursive subroutine InputAutomationRobotService_jm_setInputRobotInterfaceArray_1(this, j_inputRobotInterfaceArray)
    class(InputAutomationRobotService), target :: this
    type(JRef) :: j_inputRobotInterfaceArray(:)
        this%f_inputRobotInterfaceArray = j_inputRobotInterfaceArray
  end subroutine
end module InputAutomationRobotService_m

