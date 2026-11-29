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
module StylesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StylesData
    character(len=:), allocatable :: f_NAME
  end type

  class(StylesData), pointer, save :: StylesData_jcell_instance => null()
  logical, save :: StylesData_jset_instance = .false.

contains

  function StylesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StylesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StylesData)
      jresult => object
    end select
  end function

  function StylesData_jstatic_instance() result(jresult)
    class(StylesData), pointer :: jresult
    if (.not. StylesData_jset_instance) then
      StylesData_jset_instance = .true.
      StylesData_jcell_instance => StylesData_jnew_0()
    end if
    jresult => StylesData_jcell_instance
  end function

  subroutine StylesData_jsetstatic_instance(jvalue)
    class(StylesData), target, optional :: jvalue
    StylesData_jset_instance = .true.
    if (present(jvalue)) then
      StylesData_jcell_instance => jvalue
    else
      StylesData_jcell_instance => null()
    end if
  end subroutine

  recursive function StylesData_jnew_0() result(this)
    class(StylesData), pointer :: this
    allocate(this)
    this%jclass = 'StylesData'
    this%f_NAME = ''
    this%f_NAME = 'STYLES_NAME'
        continue
  end function

  recursive function StylesData_jm_getInstance_0() result(jresult)
    class(StylesData), pointer :: jresult
        jresult => StylesData_jstatic_instance()
        return
  end function
end module StylesData_m

