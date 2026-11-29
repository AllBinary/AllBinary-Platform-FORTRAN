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
! package org.allbinary.logic.visual.theme
module ThemesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ThemesData
    character(len=:), allocatable :: f_NAME
  end type

  class(ThemesData), pointer, save :: ThemesData_jcell_instance => null()
  logical, save :: ThemesData_jset_instance = .false.

contains

  function ThemesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemesData)
      jresult => object
    end select
  end function

  function ThemesData_jstatic_instance() result(jresult)
    class(ThemesData), pointer :: jresult
    if (.not. ThemesData_jset_instance) then
      ThemesData_jset_instance = .true.
      ThemesData_jcell_instance => ThemesData_jnew_0()
    end if
    jresult => ThemesData_jcell_instance
  end function

  subroutine ThemesData_jsetstatic_instance(jvalue)
    class(ThemesData), target, optional :: jvalue
    ThemesData_jset_instance = .true.
    if (present(jvalue)) then
      ThemesData_jcell_instance => jvalue
    else
      ThemesData_jcell_instance => null()
    end if
  end subroutine

  recursive function ThemesData_jnew_0() result(this)
    class(ThemesData), pointer :: this
    allocate(this)
    this%jclass = 'ThemesData'
    this%f_NAME = ''
    this%f_NAME = 'THEMES_NAME'
        continue
  end function

  recursive function ThemesData_jm_getInstance_0() result(jresult)
    class(ThemesData), pointer :: jresult
        jresult => ThemesData_jstatic_instance()
        return
  end function
end module ThemesData_m

