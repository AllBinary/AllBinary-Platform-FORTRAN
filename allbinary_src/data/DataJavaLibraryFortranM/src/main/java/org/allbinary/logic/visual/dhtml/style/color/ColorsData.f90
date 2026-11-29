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
! package org.allbinary.logic.visual.dhtml.style.color
module ColorsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ColorsData
    character(len=:), allocatable :: f_NAME
  end type

  class(ColorsData), pointer, save :: ColorsData_jcell_instance => null()
  logical, save :: ColorsData_jset_instance = .false.

contains

  function ColorsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorsData)
      jresult => object
    end select
  end function

  function ColorsData_jstatic_instance() result(jresult)
    class(ColorsData), pointer :: jresult
    if (.not. ColorsData_jset_instance) then
      ColorsData_jset_instance = .true.
      ColorsData_jcell_instance => ColorsData_jnew_0()
    end if
    jresult => ColorsData_jcell_instance
  end function

  subroutine ColorsData_jsetstatic_instance(jvalue)
    class(ColorsData), target, optional :: jvalue
    ColorsData_jset_instance = .true.
    if (present(jvalue)) then
      ColorsData_jcell_instance => jvalue
    else
      ColorsData_jcell_instance => null()
    end if
  end subroutine

  recursive function ColorsData_jnew_0() result(this)
    class(ColorsData), pointer :: this
    allocate(this)
    this%jclass = 'ColorsData'
    this%f_NAME = ''
    this%f_NAME = 'COLORS_NAME'
        continue
  end function

  recursive function ColorsData_jm_getInstance_0() result(jresult)
    class(ColorsData), pointer :: jresult
        jresult => ColorsData_jstatic_instance()
        return
  end function
end module ColorsData_m

