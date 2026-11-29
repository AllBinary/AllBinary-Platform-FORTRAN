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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions
module GenericProfileActionsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionsData
  end type

  character(len=:), allocatable, save :: GenericProfileActionsData_jcell_NAME
  logical, save :: GenericProfileActionsData_jset_NAME = .false.

contains

  function GenericProfileActionsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionsData)
      jresult => object
    end select
  end function

  function GenericProfileActionsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionsData_jset_NAME) then
      GenericProfileActionsData_jset_NAME = .true.
      GenericProfileActionsData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME'
    end if
    jresult = GenericProfileActionsData_jcell_NAME
  end function

  subroutine GenericProfileActionsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionsData_jset_NAME = .true.
    GenericProfileActionsData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileActionsData_jnew_0() result(this)
    class(GenericProfileActionsData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionsData'
        continue
  end function
end module GenericProfileActionsData_m

