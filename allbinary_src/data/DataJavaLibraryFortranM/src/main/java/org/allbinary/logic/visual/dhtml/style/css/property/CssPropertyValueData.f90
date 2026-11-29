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
module CssPropertyValueData_m
  use JR_m
  implicit none

  type, extends(JObject) :: CssPropertyValueData
    character(len=:), allocatable :: f_NAME
  end type

  class(CssPropertyValueData), pointer, save :: CssPropertyValueData_jcell_instance => null()
  logical, save :: CssPropertyValueData_jset_instance = .false.

contains

  function CssPropertyValueData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssPropertyValueData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssPropertyValueData)
      jresult => object
    end select
  end function

  function CssPropertyValueData_jstatic_instance() result(jresult)
    class(CssPropertyValueData), pointer :: jresult
    if (.not. CssPropertyValueData_jset_instance) then
      CssPropertyValueData_jset_instance = .true.
      CssPropertyValueData_jcell_instance => CssPropertyValueData_jnew_0()
    end if
    jresult => CssPropertyValueData_jcell_instance
  end function

  subroutine CssPropertyValueData_jsetstatic_instance(jvalue)
    class(CssPropertyValueData), target, optional :: jvalue
    CssPropertyValueData_jset_instance = .true.
    if (present(jvalue)) then
      CssPropertyValueData_jcell_instance => jvalue
    else
      CssPropertyValueData_jcell_instance => null()
    end if
  end subroutine

  recursive function CssPropertyValueData_jnew_0() result(this)
    class(CssPropertyValueData), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyValueData'
    this%f_NAME = ''
    this%f_NAME = 'CSS_PROPERTY_VALUE'
        continue
  end function

  recursive function CssPropertyValueData_jm_getInstance_0() result(jresult)
    class(CssPropertyValueData), pointer :: jresult
        jresult => CssPropertyValueData_jstatic_instance()
        return
  end function
end module CssPropertyValueData_m

