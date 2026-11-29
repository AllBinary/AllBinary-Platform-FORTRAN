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
! package org.allbinary.logic.visual.dhtml.style.css
module CssElementData_m
  use JR_m
  implicit none

  type, extends(JObject) :: CssElementData
    character(len=:), allocatable :: f_NAME
  end type

  class(CssElementData), pointer, save :: CssElementData_jcell_instance => null()
  logical, save :: CssElementData_jset_instance = .false.

contains

  function CssElementData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssElementData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssElementData)
      jresult => object
    end select
  end function

  function CssElementData_jstatic_instance() result(jresult)
    class(CssElementData), pointer :: jresult
    if (.not. CssElementData_jset_instance) then
      CssElementData_jset_instance = .true.
      CssElementData_jcell_instance => CssElementData_jnew_0()
    end if
    jresult => CssElementData_jcell_instance
  end function

  subroutine CssElementData_jsetstatic_instance(jvalue)
    class(CssElementData), target, optional :: jvalue
    CssElementData_jset_instance = .true.
    if (present(jvalue)) then
      CssElementData_jcell_instance => jvalue
    else
      CssElementData_jcell_instance => null()
    end if
  end subroutine

  recursive function CssElementData_jnew_0() result(this)
    class(CssElementData), pointer :: this
    allocate(this)
    this%jclass = 'CssElementData'
    this%f_NAME = ''
    this%f_NAME = 'CSS_ELEMENT_NAME'
        continue
  end function

  recursive function CssElementData_jm_getInstance_0() result(jresult)
    class(CssElementData), pointer :: jresult
        jresult => CssElementData_jstatic_instance()
        return
  end function
end module CssElementData_m

