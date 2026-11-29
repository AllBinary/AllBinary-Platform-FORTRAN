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
module NewInputAutomationModulesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: NewInputAutomationModulesData
  end type

  character(len=:), allocatable, save :: NewInputAutomationModulesData_jcell_NAME
  logical, save :: NewInputAutomationModulesData_jset_NAME = .false.

contains

  function NewInputAutomationModulesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewInputAutomationModulesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewInputAutomationModulesData)
      jresult => object
    end select
  end function

  function NewInputAutomationModulesData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NewInputAutomationModulesData_jset_NAME) then
      NewInputAutomationModulesData_jset_NAME = .true.
      NewInputAutomationModulesData_jcell_NAME = 'NEW_INPUT_AUTOMATION_MODULES'
    end if
    jresult = NewInputAutomationModulesData_jcell_NAME
  end function

  subroutine NewInputAutomationModulesData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    NewInputAutomationModulesData_jset_NAME = .true.
    NewInputAutomationModulesData_jcell_NAME = jvalue
  end subroutine

  recursive function NewInputAutomationModulesData_jnew_0() result(this)
    class(NewInputAutomationModulesData), pointer :: this
    allocate(this)
    this%jclass = 'NewInputAutomationModulesData'
        continue
  end function
end module NewInputAutomationModulesData_m

