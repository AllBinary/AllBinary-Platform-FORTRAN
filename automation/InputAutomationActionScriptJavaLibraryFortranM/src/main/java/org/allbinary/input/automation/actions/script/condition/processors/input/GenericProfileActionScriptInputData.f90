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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module GenericProfileActionScriptInputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionScriptInputData
  end type

  character(len=:), allocatable, save :: GenericProfileActionScriptInputData_jcell_NAME
  logical, save :: GenericProfileActionScriptInputData_jset_NAME = .false.
  character(len=:), allocatable, save :: GenericProfileActionScriptInputData_jcell_TYPE
  logical, save :: GenericProfileActionScriptInputData_jset_TYPE = .false.
  character(len=:), allocatable, save :: GenericProfileActionScriptInputData_jcell_DELAY
  logical, save :: GenericProfileActionScriptInputData_jset_DELAY = .false.

contains

  function GenericProfileActionScriptInputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScriptInputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScriptInputData)
      jresult => object
    end select
  end function

  function GenericProfileActionScriptInputData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptInputData_jset_NAME) then
      GenericProfileActionScriptInputData_jset_NAME = .true.
      GenericProfileActionScriptInputData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME'
    end if
    jresult = GenericProfileActionScriptInputData_jcell_NAME
  end function

  subroutine GenericProfileActionScriptInputData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptInputData_jset_NAME = .true.
    GenericProfileActionScriptInputData_jcell_NAME = jvalue
  end subroutine

  function GenericProfileActionScriptInputData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptInputData_jset_TYPE) then
      GenericProfileActionScriptInputData_jset_TYPE = .true.
      GenericProfileActionScriptInputData_jcell_TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE'
    end if
    jresult = GenericProfileActionScriptInputData_jcell_TYPE
  end function

  subroutine GenericProfileActionScriptInputData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptInputData_jset_TYPE = .true.
    GenericProfileActionScriptInputData_jcell_TYPE = jvalue
  end subroutine

  function GenericProfileActionScriptInputData_jstatic_DELAY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptInputData_jset_DELAY) then
      GenericProfileActionScriptInputData_jset_DELAY = .true.
      GenericProfileActionScriptInputData_jcell_DELAY = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY'
    end if
    jresult = GenericProfileActionScriptInputData_jcell_DELAY
  end function

  subroutine GenericProfileActionScriptInputData_jsetstatic_DELAY(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptInputData_jset_DELAY = .true.
    GenericProfileActionScriptInputData_jcell_DELAY = jvalue
  end subroutine

  recursive function GenericProfileActionScriptInputData_jnew_0() result(this)
    class(GenericProfileActionScriptInputData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionScriptInputData'
        continue
  end function
end module GenericProfileActionScriptInputData_m

