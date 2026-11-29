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
module InputAutomationRobotChangeEvent_m
  use JR_m
  use InputAutomationRobotInterfaceWrapper_m
  implicit none

  type, extends(JObject) :: InputAutomationRobotChangeEvent
    class(InputAutomationRobotInterfaceWrapper), pointer :: f_inputAutomationRobotInterfaceWrapper => null()
  contains
    procedure :: jm_getInputAutomationRobotInterfaceWrapper_0 => InputAutomationRobotChangeEvent_jm_getInputAutomationR_c375d08c
    procedure :: jm_setInputAutomationRobotInterfaceWrapper_1 => InputAutomationRobotChangeEvent_jm_setInputAutomationR_5af7d499
  end type


contains

  function InputAutomationRobotChangeEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotChangeEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotChangeEvent)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotChangeEvent_jnew_1(j_inputAutomationRobotInterfaceWrapper) result(this)
    class(InputAutomationRobotInterfaceWrapper), target, optional :: j_inputAutomationRobotInterfaceWrapper
    class(InputAutomationRobotChangeEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationRobotChangeEvent'
    
        call this%jm_setInputAutomationRobotInterfaceWrapper_1(j_inputAutomationRobotInterfaceWrapper)
  end function

  recursive function InputAutomationRobotChangeEvent_jm_getInputAutomationR_c375d08c(this) result(jresult)
    class(InputAutomationRobotChangeEvent), target :: this
    class(InputAutomationRobotInterfaceWrapper), pointer :: jresult
        jresult => this%f_inputAutomationRobotInterfaceWrapper
        return
  end function

  recursive subroutine InputAutomationRobotChangeEvent_jm_setInputAutomationR_5af7d499(this, j_inputAutomationRobotInterfaceWrapper)
    class(InputAutomationRobotChangeEvent), target :: this
    class(InputAutomationRobotInterfaceWrapper), target, optional :: j_inputAutomationRobotInterfaceWrapper
        this%f_inputAutomationRobotInterfaceWrapper => j_inputAutomationRobotInterfaceWrapper
  end subroutine
end module InputAutomationRobotChangeEvent_m

