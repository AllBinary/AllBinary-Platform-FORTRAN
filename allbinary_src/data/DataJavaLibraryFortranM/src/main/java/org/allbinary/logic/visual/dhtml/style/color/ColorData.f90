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
module ColorData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ColorData
    character(len=:), allocatable :: f_NAME
  end type

  class(ColorData), pointer, save :: ColorData_jcell_instance => null()
  logical, save :: ColorData_jset_instance = .false.

contains

  function ColorData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorData)
      jresult => object
    end select
  end function

  function ColorData_jstatic_instance() result(jresult)
    class(ColorData), pointer :: jresult
    if (.not. ColorData_jset_instance) then
      ColorData_jset_instance = .true.
      ColorData_jcell_instance => ColorData_jnew_0()
    end if
    jresult => ColorData_jcell_instance
  end function

  subroutine ColorData_jsetstatic_instance(jvalue)
    class(ColorData), target, optional :: jvalue
    ColorData_jset_instance = .true.
    if (present(jvalue)) then
      ColorData_jcell_instance => jvalue
    else
      ColorData_jcell_instance => null()
    end if
  end subroutine

  recursive function ColorData_jnew_0() result(this)
    class(ColorData), pointer :: this
    allocate(this)
    this%jclass = 'ColorData'
    this%f_NAME = ''
    this%f_NAME = 'COLOR_NAME'
        continue
  end function

  recursive function ColorData_jm_getInstance_0() result(jresult)
    class(ColorData), pointer :: jresult
        jresult => ColorData_jstatic_instance()
        return
  end function
end module ColorData_m

