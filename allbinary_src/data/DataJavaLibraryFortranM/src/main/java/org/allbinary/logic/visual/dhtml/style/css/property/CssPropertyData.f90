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
! package org.allbinary.logic.visual.dhtml.style.css.property
module CssPropertyData_m
  use JR_m
  implicit none

  type, extends(JObject) :: CssPropertyData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VALUES
  end type

  class(CssPropertyData), pointer, save :: CssPropertyData_jcell_instance => null()
  logical, save :: CssPropertyData_jset_instance = .false.

contains

  function CssPropertyData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssPropertyData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssPropertyData)
      jresult => object
    end select
  end function

  function CssPropertyData_jstatic_instance() result(jresult)
    class(CssPropertyData), pointer :: jresult
    if (.not. CssPropertyData_jset_instance) then
      CssPropertyData_jset_instance = .true.
      CssPropertyData_jcell_instance => CssPropertyData_jnew_0()
    end if
    jresult => CssPropertyData_jcell_instance
  end function

  subroutine CssPropertyData_jsetstatic_instance(jvalue)
    class(CssPropertyData), target, optional :: jvalue
    CssPropertyData_jset_instance = .true.
    if (present(jvalue)) then
      CssPropertyData_jcell_instance => jvalue
    else
      CssPropertyData_jcell_instance => null()
    end if
  end subroutine

  recursive function CssPropertyData_jnew_0() result(this)
    class(CssPropertyData), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyData'
    this%f_NAME = ''
    this%f_VALUES = ''
    this%f_NAME = 'CSS_PROPERTY_NAME'
    this%f_VALUES = 'CSS_PROPERTY_VALUES'
        continue
  end function

  recursive function CssPropertyData_jm_getInstance_0() result(jresult)
    class(CssPropertyData), pointer :: jresult
        jresult => CssPropertyData_jstatic_instance()
        return
  end function
end module CssPropertyData_m

