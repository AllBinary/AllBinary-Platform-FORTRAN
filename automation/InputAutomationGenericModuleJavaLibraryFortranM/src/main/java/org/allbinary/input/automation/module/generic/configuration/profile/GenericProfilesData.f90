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
! package org.allbinary.input.automation.module.generic.configuration.profile
module GenericProfilesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfilesData
  end type

  character(len=:), allocatable, save :: GenericProfilesData_jcell_NAME
  logical, save :: GenericProfilesData_jset_NAME = .false.

contains

  function GenericProfilesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfilesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfilesData)
      jresult => object
    end select
  end function

  function GenericProfilesData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfilesData_jset_NAME) then
      GenericProfilesData_jset_NAME = .true.
      GenericProfilesData_jcell_NAME = 'GENERIC_PROFILES_NAME'
    end if
    jresult = GenericProfilesData_jcell_NAME
  end function

  subroutine GenericProfilesData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfilesData_jset_NAME = .true.
    GenericProfilesData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfilesData_jnew_0() result(this)
    class(GenericProfilesData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfilesData'
        continue
  end function
end module GenericProfilesData_m

