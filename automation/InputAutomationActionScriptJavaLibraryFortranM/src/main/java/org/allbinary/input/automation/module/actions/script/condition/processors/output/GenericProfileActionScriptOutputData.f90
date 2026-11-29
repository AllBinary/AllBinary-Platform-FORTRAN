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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module GenericProfileActionScriptOutputData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionScriptOutputData
  end type

  character(len=:), allocatable, save :: GenericProfileActionScriptOutputData_jcell_NAME
  logical, save :: GenericProfileActionScriptOutputData_jset_NAME = .false.
  character(len=:), allocatable, save :: GenericProfileActionScriptOutputData_jcell_TYPE
  logical, save :: GenericProfileActionScriptOutputData_jset_TYPE = .false.

contains

  function GenericProfileActionScriptOutputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScriptOutputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScriptOutputData)
      jresult => object
    end select
  end function

  function GenericProfileActionScriptOutputData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptOutputData_jset_NAME) then
      GenericProfileActionScriptOutputData_jset_NAME = .true.
      GenericProfileActionScriptOutputData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME'
    end if
    jresult = GenericProfileActionScriptOutputData_jcell_NAME
  end function

  subroutine GenericProfileActionScriptOutputData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptOutputData_jset_NAME = .true.
    GenericProfileActionScriptOutputData_jcell_NAME = jvalue
  end subroutine

  function GenericProfileActionScriptOutputData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptOutputData_jset_TYPE) then
      GenericProfileActionScriptOutputData_jset_TYPE = .true.
      GenericProfileActionScriptOutputData_jcell_TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE'
    end if
    jresult = GenericProfileActionScriptOutputData_jcell_TYPE
  end function

  subroutine GenericProfileActionScriptOutputData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptOutputData_jset_TYPE = .true.
    GenericProfileActionScriptOutputData_jcell_TYPE = jvalue
  end subroutine

  recursive function GenericProfileActionScriptOutputData_jnew_0() result(this)
    class(GenericProfileActionScriptOutputData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionScriptOutputData'
        continue
  end function
end module GenericProfileActionScriptOutputData_m

