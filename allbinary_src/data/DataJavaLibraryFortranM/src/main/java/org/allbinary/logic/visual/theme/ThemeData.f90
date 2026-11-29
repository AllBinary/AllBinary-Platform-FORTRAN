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
module ThemeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ThemeData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_PATH
    character(len=:), allocatable :: f_PREVIEW_IMAGE_NAME
    character(len=:), allocatable :: f_PREVIEW_IMAGE_PATH
  end type

  class(ThemeData), pointer, save :: ThemeData_jcell_instance => null()
  logical, save :: ThemeData_jset_instance = .false.

contains

  function ThemeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemeData)
      jresult => object
    end select
  end function

  function ThemeData_jstatic_instance() result(jresult)
    class(ThemeData), pointer :: jresult
    if (.not. ThemeData_jset_instance) then
      ThemeData_jset_instance = .true.
      ThemeData_jcell_instance => ThemeData_jnew_0()
    end if
    jresult => ThemeData_jcell_instance
  end function

  subroutine ThemeData_jsetstatic_instance(jvalue)
    class(ThemeData), target, optional :: jvalue
    ThemeData_jset_instance = .true.
    if (present(jvalue)) then
      ThemeData_jcell_instance => jvalue
    else
      ThemeData_jcell_instance => null()
    end if
  end subroutine

  recursive function ThemeData_jnew_0() result(this)
    class(ThemeData), pointer :: this
    allocate(this)
    this%jclass = 'ThemeData'
    this%f_NAME = ''
    this%f_PATH = ''
    this%f_PREVIEW_IMAGE_NAME = ''
    this%f_PREVIEW_IMAGE_PATH = ''
    this%f_NAME = 'THEME_NAME'
    this%f_PATH = 'THEME_PATH'
    this%f_PREVIEW_IMAGE_NAME = 'THEME_PREVIEW_IMAGE_NAME'
    this%f_PREVIEW_IMAGE_PATH = 'THEME_PREVIEW_IMAGE_PATH'
        continue
  end function

  recursive function ThemeData_jm_getInstance_0() result(jresult)
    class(ThemeData), pointer :: jresult
        jresult => ThemeData_jstatic_instance()
        return
  end function
end module ThemeData_m

