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
! package org.allbinary.graphics.color
module ColorLevel_m
  use JR_m
  implicit none

  type, extends(JObject) :: ColorLevel
  end type

  integer(4), save :: ColorLevel_jcell_COLOR_MASK
  logical, save :: ColorLevel_jset_COLOR_MASK = .false.
  integer(4), save :: ColorLevel_jcell_MIN
  logical, save :: ColorLevel_jset_MIN = .false.
  integer(4), save :: ColorLevel_jcell_AVG
  logical, save :: ColorLevel_jset_AVG = .false.
  integer(4), save :: ColorLevel_jcell_LIGHT
  logical, save :: ColorLevel_jset_LIGHT = .false.
  integer(4), save :: ColorLevel_jcell_HIGH
  logical, save :: ColorLevel_jset_HIGH = .false.

contains

  function ColorLevel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorLevel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorLevel)
      jresult => object
    end select
  end function

  function ColorLevel_jstatic_COLOR_MASK() result(jresult)
    integer(4) :: jresult
    if (.not. ColorLevel_jset_COLOR_MASK) then
      ColorLevel_jset_COLOR_MASK = .true.
      ColorLevel_jcell_COLOR_MASK = int(z'00FFFFFF', 4)
    end if
    jresult = ColorLevel_jcell_COLOR_MASK
  end function

  subroutine ColorLevel_jsetstatic_COLOR_MASK(jvalue)
    integer(4), value :: jvalue
    ColorLevel_jset_COLOR_MASK = .true.
    ColorLevel_jcell_COLOR_MASK = jvalue
  end subroutine

  function ColorLevel_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. ColorLevel_jset_MIN) then
      ColorLevel_jset_MIN = .true.
      ColorLevel_jcell_MIN = int(z'44', 4)
    end if
    jresult = ColorLevel_jcell_MIN
  end function

  subroutine ColorLevel_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    ColorLevel_jset_MIN = .true.
    ColorLevel_jcell_MIN = jvalue
  end subroutine

  function ColorLevel_jstatic_AVG() result(jresult)
    integer(4) :: jresult
    if (.not. ColorLevel_jset_AVG) then
      ColorLevel_jset_AVG = .true.
      ColorLevel_jcell_AVG = int(z'77', 4)
    end if
    jresult = ColorLevel_jcell_AVG
  end function

  subroutine ColorLevel_jsetstatic_AVG(jvalue)
    integer(4), value :: jvalue
    ColorLevel_jset_AVG = .true.
    ColorLevel_jcell_AVG = jvalue
  end subroutine

  function ColorLevel_jstatic_LIGHT() result(jresult)
    integer(4) :: jresult
    if (.not. ColorLevel_jset_LIGHT) then
      ColorLevel_jset_LIGHT = .true.
      ColorLevel_jcell_LIGHT = int(z'AA', 4)
    end if
    jresult = ColorLevel_jcell_LIGHT
  end function

  subroutine ColorLevel_jsetstatic_LIGHT(jvalue)
    integer(4), value :: jvalue
    ColorLevel_jset_LIGHT = .true.
    ColorLevel_jcell_LIGHT = jvalue
  end subroutine

  function ColorLevel_jstatic_HIGH() result(jresult)
    integer(4) :: jresult
    if (.not. ColorLevel_jset_HIGH) then
      ColorLevel_jset_HIGH = .true.
      ColorLevel_jcell_HIGH = int(z'EE', 4)
    end if
    jresult = ColorLevel_jcell_HIGH
  end function

  subroutine ColorLevel_jsetstatic_HIGH(jvalue)
    integer(4), value :: jvalue
    ColorLevel_jset_HIGH = .true.
    ColorLevel_jcell_HIGH = jvalue
  end subroutine

  recursive function ColorLevel_jnew_0() result(this)
    class(ColorLevel), pointer :: this
    allocate(this)
    this%jclass = 'ColorLevel'
        continue
  end function
end module ColorLevel_m

