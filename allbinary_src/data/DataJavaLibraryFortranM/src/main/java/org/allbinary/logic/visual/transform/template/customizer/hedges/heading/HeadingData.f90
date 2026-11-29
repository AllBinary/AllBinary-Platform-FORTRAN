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
! package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
module HeadingData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HeadingData
  end type

  character(len=:), allocatable, save :: HeadingData_jcell_NAME
  logical, save :: HeadingData_jset_NAME = .false.

contains

  function HeadingData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HeadingData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HeadingData)
      jresult => object
    end select
  end function

  function HeadingData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. HeadingData_jset_NAME) then
      HeadingData_jset_NAME = .true.
      HeadingData_jcell_NAME = 'HEADER_NAME'
    end if
    jresult = HeadingData_jcell_NAME
  end function

  subroutine HeadingData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    HeadingData_jset_NAME = .true.
    HeadingData_jcell_NAME = jvalue
  end subroutine

  recursive function HeadingData_jnew_0() result(this)
    class(HeadingData), pointer :: this
    allocate(this)
    this%jclass = 'HeadingData'
        continue
  end function
end module HeadingData_m

