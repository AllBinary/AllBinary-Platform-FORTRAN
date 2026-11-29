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
! package org.allbinary.media.image.comparison.color
module ColorDelta_m
  use JR_m
  use StringMaker_m
  use StringUtil_m
  use CacheableInterface_m
  use CommonSeps_m
  use Integer_m
  implicit none

  type, extends(CacheableInterface) :: ColorDelta
    integer(4) :: f_rgb1 = 0
    integer(4) :: f_rgb2 = 0
    class(JObject), pointer :: f_key => null()
  contains
    procedure :: jm_getKey_0 => ColorDelta_jm_getKey_0
    procedure :: jm_getRgb1_0 => ColorDelta_jm_getRgb1_0
    procedure :: jm_setRgb1_1 => ColorDelta_jm_setRgb1_1
    procedure :: jm_getRgb2_0 => ColorDelta_jm_getRgb2_0
    procedure :: jm_setRgb2_1 => ColorDelta_jm_setRgb2_1
    procedure :: jm_toString_0 => ColorDelta_jm_toString_0
  end type


contains

  function ColorDelta_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorDelta), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorDelta)
      jresult => object
    end select
  end function

  recursive function ColorDelta_jnew_2(j_rgb1, j_rgb2) result(this)
    integer(4), value :: j_rgb1
    integer(4), value :: j_rgb2
    class(ColorDelta), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorDelta'
    
    
    
        call this%jm_setRgb1_1(j_rgb1)
        call this%jm_setRgb2_1(j_rgb2)
        this%f_key => ColorDelta_jm_getKey_2(j_rgb1, j_rgb2)
  end function

  recursive function ColorDelta_jm_getKey_0(this) result(jresult)
    class(ColorDelta), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_key
        return
  end function

  recursive function ColorDelta_jm_getKey_2(j_rgb1, j_rgb2) result(jresult)
    integer(4), value :: j_rgb1
    integer(4), value :: j_rgb2
    class(JObject), pointer :: jresult
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
        jtemp5 => CommonSeps_jm_getInstance_0()
        jtemp4 => StringMaker_jnew_0()
        jtemp3 => jtemp4%jm_append_1(JR_intString(j_rgb1))
        jtemp2 => jtemp3%jm_append_1(jtemp5%f_UNDERSCORE)
        jtemp1 => jtemp2%jm_append_1(JR_intString(j_rgb2))
        jresult => JR_boxString(jtemp1%jm_toString_0())
        return
  end function

  recursive function ColorDelta_jm_getRgb1_0(this) result(jresult)
    class(ColorDelta), target :: this
    integer(4) :: jresult
        jresult = this%f_rgb1
        return
  end function

  recursive subroutine ColorDelta_jm_setRgb1_1(this, j_rgb1)
    class(ColorDelta), target :: this
    integer(4), value :: j_rgb1
        this%f_rgb1 = j_rgb1
  end subroutine

  recursive function ColorDelta_jm_getRgb2_0(this) result(jresult)
    class(ColorDelta), target :: this
    integer(4) :: jresult
        jresult = this%f_rgb2
        return
  end function

  recursive subroutine ColorDelta_jm_setRgb2_1(this, j_rgb2)
    class(ColorDelta), target :: this
    integer(4), value :: j_rgb2
        this%f_rgb2 = j_rgb2
  end subroutine

  recursive function ColorDelta_jm_toString_0(this) result(jresult)
    class(ColorDelta), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringUtil), pointer :: jtemp13
        jtemp13 => StringUtil_jm_getInstance_0()
        jtemp12 => StringMaker_jnew_0()
        jtemp11 => jtemp12%jm_append_1('ColorDelta: ')
        jtemp10 => jtemp11%jm_append_1(jtemp13%jm_toString_1(this%jm_getKey_0()))
        jtemp9 => jtemp10%jm_append_1(' RGB1: ')
        jtemp8 => jtemp9%jm_appendint_1(this%jm_getRgb1_0())
        jtemp7 => jtemp8%jm_append_1(' RGB2: ')
        jtemp6 => jtemp7%jm_appendint_1(this%jm_getRgb2_0())
        jresult = jtemp6%jm_toString_0()
        return
  end function
end module ColorDelta_m

