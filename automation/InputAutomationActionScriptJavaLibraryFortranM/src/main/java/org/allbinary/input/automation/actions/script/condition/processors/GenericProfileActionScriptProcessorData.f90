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
! package org.allbinary.input.automation.actions.script.condition.processors
module GenericProfileActionScriptProcessorData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionScriptProcessorData
  end type

  character(len=:), allocatable, save :: GenericProfileActionScriptProcessorData_jcell_NAME
  logical, save :: GenericProfileActionScriptProcessorData_jset_NAME = .false.

contains

  function GenericProfileActionScriptProcessorData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScriptProcessorData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScriptProcessorData)
      jresult => object
    end select
  end function

  function GenericProfileActionScriptProcessorData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScriptProcessorData_jset_NAME) then
      GenericProfileActionScriptProcessorData_jset_NAME = .true.
      GenericProfileActionScriptProcessorData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME'
    end if
    jresult = GenericProfileActionScriptProcessorData_jcell_NAME
  end function

  subroutine GenericProfileActionScriptProcessorData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScriptProcessorData_jset_NAME = .true.
    GenericProfileActionScriptProcessorData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileActionScriptProcessorData_jnew_0() result(this)
    class(GenericProfileActionScriptProcessorData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionScriptProcessorData'
        continue
  end function
end module GenericProfileActionScriptProcessorData_m

