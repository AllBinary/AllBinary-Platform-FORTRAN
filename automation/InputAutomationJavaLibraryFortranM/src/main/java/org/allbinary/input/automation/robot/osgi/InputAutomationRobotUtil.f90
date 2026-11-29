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
module InputAutomationRobotUtil_m
  use JR_m
  use InputRobotInterface_m
  use InputAutomationRobotInterfaceWrapper_m
  use InputAutomationRobotChangeEvent_m
  implicit none

  type, extends(JObject) :: InputAutomationRobotUtil
  end type


contains

  function InputAutomationRobotUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotUtil)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotUtil_jnew_0() result(this)
    class(InputAutomationRobotUtil), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationRobotUtil'
        continue
  end function

  recursive function InputAutomationRobotUtil_jm_getChangeEvent_1(j_inputRobotInterface) result(jresult)
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    class(InputAutomationRobotChangeEvent), pointer :: jresult
    class(InputAutomationRobotInterfaceWrapper), pointer :: j_inputAutomationRobotInterfaceWrapper
    class(InputAutomationRobotChangeEvent), pointer :: j_inputAutomationRobotChangeEvent
        j_inputAutomationRobotInterfaceWrapper => InputAutomationRobotInterfaceWrapper_jnew_1(j_inputRobotInterface)
        j_inputAutomationRobotChangeEvent => InputAutomationRobotChangeEvent_jnew_1(j_inputAutomationRobotInterfaceWrapper)
        jresult => j_inputAutomationRobotChangeEvent
        return
  end function
end module InputAutomationRobotUtil_m

