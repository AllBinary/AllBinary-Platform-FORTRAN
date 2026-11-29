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
module GenericProfileDataWorkerData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericProfileDataWorkerData
  end type

  character(len=:), allocatable, save :: GenericProfileDataWorkerData_jcell_NAME
  logical, save :: GenericProfileDataWorkerData_jset_NAME = .false.

contains

  function GenericProfileDataWorkerData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileDataWorkerData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileDataWorkerData)
      jresult => object
    end select
  end function

  function GenericProfileDataWorkerData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileDataWorkerData_jset_NAME) then
      GenericProfileDataWorkerData_jset_NAME = .true.
      GenericProfileDataWorkerData_jcell_NAME = 'GENERIC_PROFILE_DATA_WORKER_NAME'
    end if
    jresult = GenericProfileDataWorkerData_jcell_NAME
  end function

  subroutine GenericProfileDataWorkerData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileDataWorkerData_jset_NAME = .true.
    GenericProfileDataWorkerData_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileDataWorkerData_jnew_0() result(this)
    class(GenericProfileDataWorkerData), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileDataWorkerData'
        continue
  end function
end module GenericProfileDataWorkerData_m

