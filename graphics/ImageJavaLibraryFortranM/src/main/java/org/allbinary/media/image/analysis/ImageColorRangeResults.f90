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
module ImageColorRangeResults_m
  use JR_m
  use ColorRangeInterface_m
  use ColorRange_m
  implicit none

  type, extends(JObject) :: ImageColorRangeResults
    class(ColorRangeInterface), pointer :: f_colorRangeInterface => null()
    integer(8) :: f_matchingPixelsChecked = 0_8
    integer(8) :: f_totalPixelsChecked = 0_8
  contains
    procedure :: jm_getColorRangeInterface_0 => ImageColorRangeResults_jm_getColorRangeInterface_0
    procedure :: jm_setColorRangeInterface_1 => ImageColorRangeResults_jm_setColorRangeInterface_1
    procedure :: jm_getMatchingPixelsChecked_0 => ImageColorRangeResults_jm_getMatchingPixelsChecked_0
    procedure :: jm_setMatchingPixelsChecked_1 => ImageColorRangeResults_jm_setMatchingPixelsChecked_1
    procedure :: jm_addMatchingPixelsChecked_0 => ImageColorRangeResults_jm_addMatchingPixelsChecked_0
    procedure :: jm_getTotalPixelsChecked_0 => ImageColorRangeResults_jm_getTotalPixelsChecked_0
    procedure :: jm_addTotalPixelsChecked_0 => ImageColorRangeResults_jm_addTotalPixelsChecked_0
    procedure :: jm_setTotalPixelsChecked_1 => ImageColorRangeResults_jm_setTotalPixelsChecked_1
    procedure :: jm_getPercent_0 => ImageColorRangeResults_jm_getPercent_0
  end type


contains

  function ImageColorRangeResults_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageColorRangeResults), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageColorRangeResults)
      jresult => object
    end select
  end function

  recursive function ImageColorRangeResults_jnew_0() result(this)
    class(ImageColorRangeResults), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageColorRangeResults'
    
    
    
        call this%jm_setColorRangeInterface_1(ColorRangeInterface_jcast(ColorRange_jnew_0()))
  end function

  recursive function ImageColorRangeResults_jm_getColorRangeInterface_0(this) result(jresult)
    class(ImageColorRangeResults), target :: this
    class(ColorRangeInterface), pointer :: jresult
        jresult => this%f_colorRangeInterface
        return
  end function

  recursive subroutine ImageColorRangeResults_jm_setColorRangeInterface_1(this, j_colorRangeInterface)
    class(ImageColorRangeResults), target :: this
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
        this%f_colorRangeInterface => j_colorRangeInterface
  end subroutine

  recursive function ImageColorRangeResults_jm_getMatchingPixelsChecked_0(this) result(jresult)
    class(ImageColorRangeResults), target :: this
    integer(8) :: jresult
        jresult = this%f_matchingPixelsChecked
        return
  end function

  recursive subroutine ImageColorRangeResults_jm_setMatchingPixelsChecked_1(this, j_matchingPixelsChecked)
    class(ImageColorRangeResults), target :: this
    integer(8), value :: j_matchingPixelsChecked
        this%f_matchingPixelsChecked = j_matchingPixelsChecked
  end subroutine

  recursive subroutine ImageColorRangeResults_jm_addMatchingPixelsChecked_0(this)
    class(ImageColorRangeResults), target :: this
        this%f_matchingPixelsChecked = this%f_matchingPixelsChecked + 1
  end subroutine

  recursive function ImageColorRangeResults_jm_getTotalPixelsChecked_0(this) result(jresult)
    class(ImageColorRangeResults), target :: this
    integer(8) :: jresult
        jresult = this%f_totalPixelsChecked
        return
  end function

  recursive subroutine ImageColorRangeResults_jm_addTotalPixelsChecked_0(this)
    class(ImageColorRangeResults), target :: this
        this%f_totalPixelsChecked = this%f_totalPixelsChecked + 1
  end subroutine

  recursive subroutine ImageColorRangeResults_jm_setTotalPixelsChecked_1(this, j_totalPixelsChecked)
    class(ImageColorRangeResults), target :: this
    integer(8), value :: j_totalPixelsChecked
        this%f_totalPixelsChecked = j_totalPixelsChecked
  end subroutine

  recursive function ImageColorRangeResults_jm_getPercent_0(this) result(jresult)
    class(ImageColorRangeResults), target :: this
    real(4) :: jresult
        jresult = ((real(this%jm_getMatchingPixelsChecked_0(), 4) / real(this%jm_getTotalPixelsChecked_0(), 4)))
        return
  end function
end module ImageColorRangeResults_m

