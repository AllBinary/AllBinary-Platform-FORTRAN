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
module ImageColorResults_m
  use JR_m
  use ColorRange_m
  use ColorAverage_m
  implicit none

  type, extends(JObject) :: ImageColorResults
    class(ColorRange), pointer :: f_colorRange => null()
    class(ColorAverage), pointer :: f_colorAverage => null()
  contains
    procedure :: jm_getColorRange_0 => ImageColorResults_jm_getColorRange_0
    procedure :: jm_setColorRange_1 => ImageColorResults_jm_setColorRange_1
    procedure :: jm_getColorAverage_0 => ImageColorResults_jm_getColorAverage_0
    procedure :: jm_setColorAverage_1 => ImageColorResults_jm_setColorAverage_1
  end type


contains

  function ImageColorResults_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageColorResults), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageColorResults)
      jresult => object
    end select
  end function

  recursive function ImageColorResults_jnew_0() result(this)
    class(ImageColorResults), pointer :: this
    class(ColorRange), pointer :: jtemp1
    class(ColorRange), pointer :: jtemp2
    class(ColorRange), pointer :: jtemp3
    class(ColorRange), pointer :: jtemp4
    class(ColorRange), pointer :: jtemp5
    class(ColorRange), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageColorResults'
    
    
        call this%jm_setColorRange_1(ColorRange_jnew_0())
        jtemp1 => this%jm_getColorRange_0()
        call jtemp1%jm_setMaxRed_1((-1))
        jtemp2 => this%jm_getColorRange_0()
        call jtemp2%jm_setMaxGreen_1((-1))
        jtemp3 => this%jm_getColorRange_0()
        call jtemp3%jm_setMaxBlue_1((-1))
        jtemp4 => this%jm_getColorRange_0()
        call jtemp4%jm_setMinRed_1(256)
        jtemp5 => this%jm_getColorRange_0()
        call jtemp5%jm_setMinGreen_1(256)
        jtemp6 => this%jm_getColorRange_0()
        call jtemp6%jm_setMinBlue_1(256)
        call this%jm_setColorAverage_1(ColorAverage_jnew_0())
  end function

  recursive function ImageColorResults_jm_getColorRange_0(this) result(jresult)
    class(ImageColorResults), target :: this
    class(ColorRange), pointer :: jresult
        jresult => this%f_colorRange
        return
  end function

  recursive subroutine ImageColorResults_jm_setColorRange_1(this, j_colorRange)
    class(ImageColorResults), target :: this
    class(ColorRange), target, optional :: j_colorRange
        this%f_colorRange => j_colorRange
  end subroutine

  recursive function ImageColorResults_jm_getColorAverage_0(this) result(jresult)
    class(ImageColorResults), target :: this
    class(ColorAverage), pointer :: jresult
        jresult => this%f_colorAverage
        return
  end function

  recursive subroutine ImageColorResults_jm_setColorAverage_1(this, j_colorAverage)
    class(ImageColorResults), target :: this
    class(ColorAverage), target, optional :: j_colorAverage
        this%f_colorAverage => j_colorAverage
  end subroutine
end module ImageColorResults_m

