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
! package org.allbinary.input.automation.module
module InputAutomationModuleData_m
  use JR_m
  implicit none

  type, extends(JObject) :: InputAutomationModuleData
  end type

  character(len=:), allocatable, save :: InputAutomationModuleData_jcell_NAME
  logical, save :: InputAutomationModuleData_jset_NAME = .false.
  character(len=:), allocatable, save :: InputAutomationModuleData_jcell_MODULE_NAME_END
  logical, save :: InputAutomationModuleData_jset_MODULE_NAME_END = .false.

contains

  function InputAutomationModuleData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleData)
      jresult => object
    end select
  end function

  function InputAutomationModuleData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationModuleData_jset_NAME) then
      InputAutomationModuleData_jset_NAME = .true.
      InputAutomationModuleData_jcell_NAME = 'INPUT_AUTOMATION_MODULE'
    end if
    jresult = InputAutomationModuleData_jcell_NAME
  end function

  subroutine InputAutomationModuleData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationModuleData_jset_NAME = .true.
    InputAutomationModuleData_jcell_NAME = jvalue
  end subroutine

  function InputAutomationModuleData_jstatic_MODULE_NAME_END() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationModuleData_jset_MODULE_NAME_END) then
      InputAutomationModuleData_jset_MODULE_NAME_END = .true.
      InputAutomationModuleData_jcell_MODULE_NAME_END = ' Module'
    end if
    jresult = InputAutomationModuleData_jcell_MODULE_NAME_END
  end function

  subroutine InputAutomationModuleData_jsetstatic_MODULE_NAME_END(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationModuleData_jset_MODULE_NAME_END = .true.
    InputAutomationModuleData_jcell_MODULE_NAME_END = jvalue
  end subroutine

  recursive function InputAutomationModuleData_jnew_0() result(this)
    class(InputAutomationModuleData), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleData'
        continue
  end function
end module InputAutomationModuleData_m

