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
module GenericProfileData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileData
  end type

  character(len=:), allocatable, save :: GenericProfileData_jcell_NAME
  logical, save :: GenericProfileData_jset_NAME = .false.

contains

  function GenericProfileData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileData)
      jresult => object
    end select
  end function

  function GenericProfileData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileData_jset_NAME) then
      GenericProfileData_jset_NAME = .true.
      GenericProfileData_jcell_NAME = 'GENERIC_PROFILE_NAME'
    end if
    jresult = GenericProfileData_jcell_NAME
  end function

  subroutine GenericProfileData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileData_jset_NAME = .true.
    GenericProfileData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileData_jnew_0() result(this)
    class(GenericProfileData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileData'
        continue
  end function
end module GenericProfileData_m

