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
! package org.allbinary.input.automation
module InputAutomationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: InputAutomationData
  end type

  character(len=:), allocatable, save :: InputAutomationData_jcell_NAME
  logical, save :: InputAutomationData_jset_NAME = .false.
  character(len=:), allocatable, save :: InputAutomationData_jcell_INSTALLATION
  logical, save :: InputAutomationData_jset_INSTALLATION = .false.

contains

  function InputAutomationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationData)
      jresult => object
    end select
  end function

  function InputAutomationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationData_jset_NAME) then
      InputAutomationData_jset_NAME = .true.
      InputAutomationData_jcell_NAME = 'INPUT_AUTOMATION'
    end if
    jresult = InputAutomationData_jcell_NAME
  end function

  subroutine InputAutomationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationData_jset_NAME = .true.
    InputAutomationData_jcell_NAME = jvalue
  end subroutine

  function InputAutomationData_jstatic_INSTALLATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationData_jset_INSTALLATION) then
      InputAutomationData_jset_INSTALLATION = .true.
      InputAutomationData_jcell_INSTALLATION = 'INPUT_AUTOMATION_INSTALLATION'
    end if
    jresult = InputAutomationData_jcell_INSTALLATION
  end function

  subroutine InputAutomationData_jsetstatic_INSTALLATION(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationData_jset_INSTALLATION = .true.
    InputAutomationData_jcell_INSTALLATION = jvalue
  end subroutine

  recursive function InputAutomationData_jnew_0() result(this)
    class(InputAutomationData), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationData'
        continue
  end function
end module InputAutomationData_m

