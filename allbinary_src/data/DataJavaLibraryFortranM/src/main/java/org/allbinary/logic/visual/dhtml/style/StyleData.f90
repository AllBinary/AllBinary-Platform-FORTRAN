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
! package org.allbinary.logic.visual.dhtml.style
module StyleData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StyleData
    character(len=:), allocatable :: f_NAME
    integer(4) :: f_NAMEMAXLEN = 0
  end type

  class(StyleData), pointer, save :: StyleData_jcell_instance => null()
  logical, save :: StyleData_jset_instance = .false.

contains

  function StyleData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StyleData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StyleData)
      jresult => object
    end select
  end function

  function StyleData_jstatic_instance() result(jresult)
    class(StyleData), pointer :: jresult
    if (.not. StyleData_jset_instance) then
      StyleData_jset_instance = .true.
      StyleData_jcell_instance => StyleData_jnew_0()
    end if
    jresult => StyleData_jcell_instance
  end function

  subroutine StyleData_jsetstatic_instance(jvalue)
    class(StyleData), target, optional :: jvalue
    StyleData_jset_instance = .true.
    if (present(jvalue)) then
      StyleData_jcell_instance => jvalue
    else
      StyleData_jcell_instance => null()
    end if
  end subroutine

  recursive function StyleData_jnew_0() result(this)
    class(StyleData), pointer :: this
    allocate(this)
    this%jclass = 'StyleData'
    this%f_NAME = ''
    this%f_NAME = 'STYLE_NAME'
    this%f_NAMEMAXLEN = 255
        continue
  end function

  recursive function StyleData_jm_getInstance_0() result(jresult)
    class(StyleData), pointer :: jresult
        jresult => StyleData_jstatic_instance()
        return
  end function
end module StyleData_m

