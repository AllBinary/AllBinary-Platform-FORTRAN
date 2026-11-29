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
! package org.allbinary.media.image.comparison.pixel
module PixelDelta_m
  use JR_m
  use GPoint_m
  use TsUtil_m
  use StringMaker_m
  use CacheableInterface_m
  use ColorDelta_m
  use CommonSeps_m
  implicit none

  type, extends(CacheableInterface) :: PixelDelta
    class(GPoint), pointer :: f_point => null()
    class(ColorDelta), pointer :: f_colorDelta => null()
    class(JObject), pointer :: f_key => null()
  contains
    procedure :: jm_getKey_0 => PixelDelta_jm_getKey_0
    procedure :: jm_getPoint_0 => PixelDelta_jm_getPoint_0
    procedure :: jm_setPoint_1 => PixelDelta_jm_setPoint_1
    procedure :: jm_getColorDelta_0 => PixelDelta_jm_getColorDelta_0
    procedure :: jm_setColorDelta_1 => PixelDelta_jm_setColorDelta_1
    procedure :: jm_toString_0 => PixelDelta_jm_toString_0
  end type


contains

  function PixelDelta_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PixelDelta), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PixelDelta)
      jresult => object
    end select
  end function

  recursive function PixelDelta_jnew_2(j_point, j_colorDelta) result(this)
    class(GPoint), target, optional :: j_point
    class(ColorDelta), target, optional :: j_colorDelta
    class(PixelDelta), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PixelDelta'
    
    
    
        call this%jm_setPoint_1(j_point)
        call this%jm_setColorDelta_1(j_colorDelta)
        this%f_key => PixelDelta_jm_getKey_2(this%jm_getPoint_0(), this%jm_getColorDelta_0())
  end function

  recursive function PixelDelta_jm_getKey_0(this) result(jresult)
    class(PixelDelta), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_key
        return
  end function

  recursive function PixelDelta_jm_getKey_2(j_point, j_colorDelta) result(jresult)
    class(GPoint), target, optional :: j_point
    class(ColorDelta), target, optional :: j_colorDelta
    class(JObject), pointer :: jresult
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(TsUtil), pointer :: jtemp5
    class(CommonSeps), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
        jtemp5 => TsUtil_jm_getInstance_0()
        jtemp6 => CommonSeps_jm_getInstance_0()
        jtemp4 => StringMaker_jnew_0()
        jtemp7 => j_colorDelta%jm_getKey_0()
        jtemp3 => jtemp4%jm_appendint_1(jtemp5%jm_hashCode_1(j_point))
        jtemp2 => jtemp3%jm_append_1(jtemp6%f_UNDERSCORE)
        jtemp1 => jtemp2%jm_append_1(JR_toString(jtemp7))
        jresult => JR_boxString(jtemp1%jm_toString_0())
        return
  end function

  recursive function PixelDelta_jm_getPoint_0(this) result(jresult)
    class(PixelDelta), target :: this
    class(GPoint), pointer :: jresult
        jresult => this%f_point
        return
  end function

  recursive subroutine PixelDelta_jm_setPoint_1(this, j_point)
    class(PixelDelta), target :: this
    class(GPoint), target, optional :: j_point
        this%f_point => j_point
  end subroutine

  recursive function PixelDelta_jm_getColorDelta_0(this) result(jresult)
    class(PixelDelta), target :: this
    class(ColorDelta), pointer :: jresult
        jresult => this%f_colorDelta
        return
  end function

  recursive subroutine PixelDelta_jm_setColorDelta_1(this, j_colorDelta)
    class(PixelDelta), target :: this
    class(ColorDelta), target, optional :: j_colorDelta
        this%f_colorDelta => j_colorDelta
  end subroutine

  recursive function PixelDelta_jm_toString_0(this) result(jresult)
    class(PixelDelta), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(CommonSeps), pointer :: jtemp13
        jtemp12 => StringMaker_jnew_0()
        jtemp13 => CommonSeps_jm_getInstance_0()
        jtemp11 => jtemp12%jm_append_1('PixelDelta: Point: ')
        jtemp10 => jtemp11%jm_append_1(this%f_point%jm_toString_0())
        jtemp9 => jtemp10%jm_append_1(jtemp13%f_SPACE)
        jtemp8 => jtemp9%jm_append_1(this%f_colorDelta%jm_toString_0())
        jresult = jtemp8%jm_toString_0()
        return
  end function
end module PixelDelta_m

