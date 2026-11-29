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
! package org.allbinary.media.image.analysis
module ColorRange_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  use ColorRangeInterface_m
  use Color_m
  implicit none

  type, extends(ColorRangeInterface) :: ColorRange
    integer(4) :: f_minRed = 0
    integer(4) :: f_maxRed = 0
    integer(4) :: f_minGreen = 0
    integer(4) :: f_maxGreen = 0
    integer(4) :: f_minBlue = 0
    integer(4) :: f_maxBlue = 0
  contains
    procedure :: jm_getMinRed_0 => ColorRange_jm_getMinRed_0
    procedure :: jm_setMinRed_1 => ColorRange_jm_setMinRed_1
    procedure :: jm_getMaxRed_0 => ColorRange_jm_getMaxRed_0
    procedure :: jm_setMaxRed_1 => ColorRange_jm_setMaxRed_1
    procedure :: jm_getMinGreen_0 => ColorRange_jm_getMinGreen_0
    procedure :: jm_setMinGreen_1 => ColorRange_jm_setMinGreen_1
    procedure :: jm_getMaxGreen_0 => ColorRange_jm_getMaxGreen_0
    procedure :: jm_setMaxGreen_1 => ColorRange_jm_setMaxGreen_1
    procedure :: jm_getMinBlue_0 => ColorRange_jm_getMinBlue_0
    procedure :: jm_setMinBlue_1 => ColorRange_jm_setMinBlue_1
    procedure :: jm_getMaxBlue_0 => ColorRange_jm_getMaxBlue_0
    procedure :: jm_setMaxBlue_1 => ColorRange_jm_setMaxBlue_1
    procedure :: jm_isInRange_1 => ColorRange_jm_isInRange_1
    procedure :: jm_toString_0 => ColorRange_jm_toString_0
  end type


contains

  function ColorRange_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorRange), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorRange)
      jresult => object
    end select
  end function

  recursive function ColorRange_jnew_0() result(this)
    class(ColorRange), pointer :: this
    allocate(this)
    this%jclass = 'ColorRange'
    
    
    
    
    
    
        this%f_minRed = 0
        this%f_maxRed = 0
        this%f_minGreen = 0
        this%f_maxGreen = 0
        this%f_minBlue = 0
        this%f_maxBlue = 0
  end function

  recursive function ColorRange_jm_getMinRed_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_minRed
        return
  end function

  recursive subroutine ColorRange_jm_setMinRed_1(this, j_minRed)
    class(ColorRange), target :: this
    integer(4), value :: j_minRed
        this%f_minRed = j_minRed
  end subroutine

  recursive function ColorRange_jm_getMaxRed_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_maxRed
        return
  end function

  recursive subroutine ColorRange_jm_setMaxRed_1(this, j_maxRed)
    class(ColorRange), target :: this
    integer(4), value :: j_maxRed
        this%f_maxRed = j_maxRed
  end subroutine

  recursive function ColorRange_jm_getMinGreen_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_minGreen
        return
  end function

  recursive subroutine ColorRange_jm_setMinGreen_1(this, j_minGreen)
    class(ColorRange), target :: this
    integer(4), value :: j_minGreen
        this%f_minGreen = j_minGreen
  end subroutine

  recursive function ColorRange_jm_getMaxGreen_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_maxGreen
        return
  end function

  recursive subroutine ColorRange_jm_setMaxGreen_1(this, j_maxGreen)
    class(ColorRange), target :: this
    integer(4), value :: j_maxGreen
        this%f_maxGreen = j_maxGreen
  end subroutine

  recursive function ColorRange_jm_getMinBlue_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_minBlue
        return
  end function

  recursive subroutine ColorRange_jm_setMinBlue_1(this, j_minBlue)
    class(ColorRange), target :: this
    integer(4), value :: j_minBlue
        this%f_minBlue = j_minBlue
  end subroutine

  recursive function ColorRange_jm_getMaxBlue_0(this) result(jresult)
    class(ColorRange), target :: this
    integer(4) :: jresult
        jresult = this%f_maxBlue
        return
  end function

  recursive subroutine ColorRange_jm_setMaxBlue_1(this, j_maxBlue)
    class(ColorRange), target :: this
    integer(4), value :: j_maxBlue
        this%f_maxBlue = j_maxBlue
  end subroutine

  recursive function ColorRange_jm_isInRange_1(this, j_color) result(jresult)
    class(ColorRange), target :: this
    class(Color), target, optional :: j_color
    logical :: jresult
    logical :: jsc_N68166
    logical :: jsc_N68170
    logical :: jsc_N68174
    logical :: jsc_N68178
    logical :: jsc_N68182
        jsc_N68182 = (j_color%jm_getRed_0() >= this%jm_getMinRed_0())
        if (jsc_N68182) then
            jsc_N68182 = (j_color%jm_getRed_0() <= this%jm_getMaxRed_0())
        end if
        jsc_N68178 = jsc_N68182
        if (jsc_N68178) then
            jsc_N68178 = (j_color%jm_getGreen_0() >= this%jm_getMinGreen_0())
        end if
        jsc_N68174 = jsc_N68178
        if (jsc_N68174) then
            jsc_N68174 = (j_color%jm_getGreen_0() <= this%jm_getMaxGreen_0())
        end if
        jsc_N68170 = jsc_N68174
        if (jsc_N68170) then
            jsc_N68170 = (j_color%jm_getBlue_0() >= this%jm_getMinBlue_0())
        end if
        jsc_N68166 = jsc_N68170
        if (jsc_N68166) then
            jsc_N68166 = (j_color%jm_getBlue_0() <= this%jm_getMaxBlue_0())
        end if
        if (jsc_N68166) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function ColorRange_jm_toString_0(this) result(jresult)
    class(ColorRange), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(CommonSeps), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('getMinRed(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMinRed_0())
        jtemp1 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getMaxRed(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMaxRed_0())
        jtemp2 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getMinGreen(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMinGreen_0())
        jtemp3 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getMaxGreen(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMaxGreen_0())
        jtemp4 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getMinBlue(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMinGreen_0())
        jtemp5 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getMaxBlue(): ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getMaxBlue_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ColorRange_m

