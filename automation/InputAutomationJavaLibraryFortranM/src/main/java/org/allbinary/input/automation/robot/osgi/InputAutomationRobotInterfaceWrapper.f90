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
module InputAutomationRobotInterfaceWrapper_m
  use JR_m
  use InputRobotInterface_m
  implicit none

  type, extends(JObject) :: InputAutomationRobotInterfaceWrapper
    class(InputRobotInterface), pointer :: f_inputRobotInterface => null()
  contains
    procedure :: jm_getInputRobotInterface_0 => InputAutomationRobotInterfaceWrapper_jm_getInputRobotI_59cc3314
    procedure :: jm_setInputRobotInterface_1 => InputAutomationRobotInterfaceWrapper_jm_setInputRobotI_29dee589
  end type


contains

  function InputAutomationRobotInterfaceWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotInterfaceWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotInterfaceWrapper)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotInterfaceWrapper_jnew_1(j_inputRobotInterface) result(this)
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    class(InputAutomationRobotInterfaceWrapper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationRobotInterfaceWrapper'
    
        call this%jm_setInputRobotInterface_1(j_inputRobotInterface)
  end function

  recursive function InputAutomationRobotInterfaceWrapper_jm_getInputRobotI_59cc3314(this) result(jresult)
    class(InputAutomationRobotInterfaceWrapper), target :: this
    class(InputRobotInterface), pointer :: jresult
        jresult => this%f_inputRobotInterface
        return
  end function

  recursive subroutine InputAutomationRobotInterfaceWrapper_jm_setInputRobotI_29dee589(this, j_inputRobotInterface)
    class(InputAutomationRobotInterfaceWrapper), target :: this
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
        this%f_inputRobotInterface => j_inputRobotInterface
  end subroutine
end module InputAutomationRobotInterfaceWrapper_m

