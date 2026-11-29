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
module GenericProfileActionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileActionData
  end type

  character(len=:), allocatable, save :: GenericProfileActionData_jcell_NAME
  logical, save :: GenericProfileActionData_jset_NAME = .false.
  character(len=:), allocatable, save :: GenericProfileActionData_jcell_SCRIPT
  logical, save :: GenericProfileActionData_jset_SCRIPT = .false.

contains

  function GenericProfileActionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionData)
      jresult => object
    end select
  end function

  function GenericProfileActionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionData_jset_NAME) then
      GenericProfileActionData_jset_NAME = .true.
      GenericProfileActionData_jcell_NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_NAME'
    end if
    jresult = GenericProfileActionData_jcell_NAME
  end function

  subroutine GenericProfileActionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionData_jset_NAME = .true.
    GenericProfileActionData_jcell_NAME = jvalue
  end subroutine

  function GenericProfileActionData_jstatic_SCRIPT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionData_jset_SCRIPT) then
      GenericProfileActionData_jset_SCRIPT = .true.
      GenericProfileActionData_jcell_SCRIPT = 'GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT'
    end if
    jresult = GenericProfileActionData_jcell_SCRIPT
  end function

  subroutine GenericProfileActionData_jsetstatic_SCRIPT(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionData_jset_SCRIPT = .true.
    GenericProfileActionData_jcell_SCRIPT = jvalue
  end subroutine

  recursive function GenericProfileActionData_jnew_0() result(this)
    class(GenericProfileActionData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileActionData'
        continue
  end function
end module GenericProfileActionData_m

