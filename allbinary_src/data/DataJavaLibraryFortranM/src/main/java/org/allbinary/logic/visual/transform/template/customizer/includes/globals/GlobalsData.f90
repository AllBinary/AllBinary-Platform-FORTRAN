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
! package org.allbinary.logic.visual.transform.template.customizer.includes.globals
module GlobalsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GlobalsData
  end type

  character(len=:), allocatable, save :: GlobalsData_jcell_NAME
  logical, save :: GlobalsData_jset_NAME = .false.

contains

  function GlobalsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GlobalsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GlobalsData)
      jresult => object
    end select
  end function

  function GlobalsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GlobalsData_jset_NAME) then
      GlobalsData_jset_NAME = .true.
      GlobalsData_jcell_NAME = 'GLOBALS_NAME'
    end if
    jresult = GlobalsData_jcell_NAME
  end function

  subroutine GlobalsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GlobalsData_jset_NAME = .true.
    GlobalsData_jcell_NAME = jvalue
  end subroutine

  recursive function GlobalsData_jnew_0() result(this)
    class(GlobalsData), pointer :: this
    allocate(this)
    this%jclass = 'GlobalsData'
        continue
  end function
end module GlobalsData_m

