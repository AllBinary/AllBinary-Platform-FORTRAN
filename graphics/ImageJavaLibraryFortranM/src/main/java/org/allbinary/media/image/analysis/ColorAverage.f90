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
module ColorAverage_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: ColorAverage
    real(4) :: f_avgRed = 0.0
    real(4) :: f_avgGreen = 0.0
    real(4) :: f_avgBlue = 0.0
  contains
    procedure :: jm_toString_0 => ColorAverage_jm_toString_0
    procedure :: jm_getAvgRed_0 => ColorAverage_jm_getAvgRed_0
    procedure :: jm_setAvgRed_1 => ColorAverage_jm_setAvgRed_1
    procedure :: jm_getAvgGreen_0 => ColorAverage_jm_getAvgGreen_0
    procedure :: jm_setAvgGreen_1 => ColorAverage_jm_setAvgGreen_1
    procedure :: jm_getAvgBlue_0 => ColorAverage_jm_getAvgBlue_0
    procedure :: jm_setAvgBlue_1 => ColorAverage_jm_setAvgBlue_1
  end type


contains

  function ColorAverage_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAverage), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAverage)
      jresult => object
    end select
  end function

  recursive function ColorAverage_jnew_0() result(this)
    class(ColorAverage), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorAverage'
    
    
    
        call this%jm_setAvgRed_1(0)
        call this%jm_setAvgGreen_1(0)
        call this%jm_setAvgBlue_1(0)
  end function

  recursive function ColorAverage_jm_toString_0(this) result(jresult)
    class(ColorAverage), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('getAvgRed(): ')
        jdiscardRef => j_stringBuffer%jm_appendfloat_1(this%jm_getAvgRed_0())
        jtemp1 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getAvgRed(): ')
        jdiscardRef => j_stringBuffer%jm_appendfloat_1(this%jm_getAvgRed_0())
        jtemp2 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('getAvgGreen(): ')
        jdiscardRef => j_stringBuffer%jm_appendfloat_1(this%jm_getAvgGreen_0())
        jtemp3 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_NEW_LINE)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function ColorAverage_jm_getAvgRed_0(this) result(jresult)
    class(ColorAverage), target :: this
    real(4) :: jresult
        jresult = this%f_avgRed
        return
  end function

  recursive subroutine ColorAverage_jm_setAvgRed_1(this, j_avgRed)
    class(ColorAverage), target :: this
    real(4), value :: j_avgRed
        this%f_avgRed = j_avgRed
  end subroutine

  recursive function ColorAverage_jm_getAvgGreen_0(this) result(jresult)
    class(ColorAverage), target :: this
    real(4) :: jresult
        jresult = this%f_avgGreen
        return
  end function

  recursive subroutine ColorAverage_jm_setAvgGreen_1(this, j_avgGreen)
    class(ColorAverage), target :: this
    real(4), value :: j_avgGreen
        this%f_avgGreen = j_avgGreen
  end subroutine

  recursive function ColorAverage_jm_getAvgBlue_0(this) result(jresult)
    class(ColorAverage), target :: this
    real(4) :: jresult
        jresult = this%f_avgBlue
        return
  end function

  recursive subroutine ColorAverage_jm_setAvgBlue_1(this, j_avgBlue)
    class(ColorAverage), target :: this
    real(4), value :: j_avgBlue
        this%f_avgBlue = j_avgBlue
  end subroutine
end module ColorAverage_m

