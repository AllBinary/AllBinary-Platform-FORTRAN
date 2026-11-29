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
! package org.allbinary.input.automation.module.generic
module GenericInputAutomationAction_m
  use JR_m
  use InputAutomationActionInterface_m
  use InputRobotInterface_m
  implicit none

  type, extends(InputAutomationActionInterface) :: GenericInputAutomationAction
  contains
    procedure :: jm_test_0 => GenericInputAutomationAction_jm_test_0
    procedure :: jm_getInputRobotInterfaceArray_0 => GenericInputAutomationAction_jm_getInputRobotInterfaceArray_0
  end type


contains

  function GenericInputAutomationAction_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericInputAutomationAction), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericInputAutomationAction)
      jresult => object
    end select
  end function

  recursive function GenericInputAutomationAction_jnew_0() result(this)
    class(GenericInputAutomationAction), pointer :: this
    allocate(this)
    this%jclass = 'GenericInputAutomationAction'
        continue
  end function

  recursive subroutine GenericInputAutomationAction_jm_test_0(this)
    class(GenericInputAutomationAction), target :: this
    continue
  end subroutine

  recursive function GenericInputAutomationAction_jm_getInputRobotInterfaceArray_0(this) result(jresult)
    class(GenericInputAutomationAction), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = null()
        return
  end function
end module GenericInputAutomationAction_m

