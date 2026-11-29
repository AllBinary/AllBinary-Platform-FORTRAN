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
module ImageAnalysis_m
  use JR_m
  use BufferedImage_m
  use ColorCacheFactory_m
  use ColorCacheable_m
  use LogUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use Integer_m
  use ImageAnalysisResults_m
  use ColorRangeInterface_m
  use Color_m
  use ColorAverage_m
  use ImageColorResults_m
  use AutomaticCacheInterface_m
  use ImageColorRangeResults_m
  use ColorRange_m
  implicit none

  type, extends(JObject) :: ImageAnalysis
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_process_2 => ImageAnalysis_jm_process_2
  end type

  class(ImageAnalysis), pointer, save :: ImageAnalysis_jcell_instance => null()
  logical, save :: ImageAnalysis_jset_instance = .false.

contains

  function ImageAnalysis_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageAnalysis), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageAnalysis)
      jresult => object
    end select
  end function

  function ImageAnalysis_jstatic_instance() result(jresult)
    class(ImageAnalysis), pointer :: jresult
    if (.not. ImageAnalysis_jset_instance) then
      ImageAnalysis_jset_instance = .true.
      ImageAnalysis_jcell_instance => ImageAnalysis_jnew_0()
    end if
    jresult => ImageAnalysis_jcell_instance
  end function

  subroutine ImageAnalysis_jsetstatic_instance(jvalue)
    class(ImageAnalysis), target, optional :: jvalue
    ImageAnalysis_jset_instance = .true.
    if (present(jvalue)) then
      ImageAnalysis_jcell_instance => jvalue
    else
      ImageAnalysis_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageAnalysis_jnew_0() result(this)
    class(ImageAnalysis), pointer :: this
    allocate(this)
    this%jclass = 'ImageAnalysis'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageAnalysis_jm_getInstance_0() result(jresult)
    class(ImageAnalysis), pointer :: jresult
        jresult => ImageAnalysis_jstatic_instance()
        return
  end function

  recursive function ImageAnalysis_jm_process_2(this, j_bufferedImageArray, j_colorRangeInterface) result(jresult)
    class(ImageAnalysis), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    type(JRef), allocatable :: jresult(:)
    class(CommonStrings), pointer :: j_commonStrings
    type(JRef), allocatable :: j_imageAnalysisResultsArray(:)
    integer(4) :: j_index
    class(CommonLabels), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp1 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp1%f_START // j_colorRangeInterface%jm_toString_0()), this, j_commonStrings%f_PROCESS)
        j_imageAnalysisResultsArray = JR_newRefArray(size(j_bufferedImageArray, 1))
        j_index = 0
        do while ((j_index < size(j_bufferedImageArray, 1)))
            j_imageAnalysisResultsArray((j_index) + 1)%v => ImageAnalysis_jm_process_2(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_colorRangeInterface)
            j_index = j_index + 1
        end do
        jresult = j_imageAnalysisResultsArray
        return
  end function

  recursive function ImageAnalysis_jm_process_2b(j_bufferedImage, j_colorRangeInterface) result(jresult)
    class(BufferedImage), target, optional :: j_bufferedImage
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    class(ImageAnalysisResults), pointer :: jresult
    class(ImageAnalysisResults), pointer :: j_imageAnalysisResults
    integer(8) :: j_redTotal
    integer(8) :: j_greenTotal
    integer(8) :: j_blueTotal
    integer(4) :: j_keyInteger
    class(ColorCacheable), pointer :: j_colorCacheable
    class(Color), pointer :: j_color
    integer(4) :: j_indexX
    integer(4) :: j_indexY
    integer(8) :: j_totalPixels
    class(ColorAverage), pointer :: j_colorAverage
    class(AutomaticCacheInterface), pointer :: jtemp2
    class(ImageColorRangeResults), pointer :: jtemp3
    class(ImageColorResults), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageAnalysisResults => ImageAnalysisResults_jnew_0()
        j_redTotal = 0_8
        j_greenTotal = 0_8
        j_blueTotal = 0_8
        j_indexY = 0
        do while ((j_indexY < j_bufferedImage%jm_getHeight_0()))
            j_indexX = 0
            do while ((j_indexX < j_bufferedImage%jm_getWidth_0()))
                j_keyInteger = j_bufferedImage%jm_getRGB_2(j_indexX, j_indexY)
                jtemp2 => ColorCacheFactory_jm_getInstance_0()
                j_colorCacheable => ColorCacheable_jcast(jtemp2%jm_get_1(JR_boxInt(j_keyInteger)))
                j_color => j_colorCacheable%jm_getColor_0()
                call ImageAnalysis_jm_processColorRangeResults_3(j_imageAnalysisResults, j_colorRangeInterface, j_color)
                call ImageAnalysis_jm_processImageColorResults_3(j_imageAnalysisResults%jm_getImageColorResults_0(), j_colorRangeInterface, j_color)
                j_redTotal = (j_redTotal + int(j_color%jm_getRed_0(), 8))
                j_greenTotal = (j_greenTotal + int(j_color%jm_getGreen_0(), 8))
                j_blueTotal = (j_blueTotal + int(j_color%jm_getBlue_0(), 8))
                j_indexX = j_indexX + 1
            end do
            j_indexY = j_indexY + 1
        end do
        jtemp3 => j_imageAnalysisResults%jm_getImageColorRangeResults_0()
        j_totalPixels = jtemp3%jm_getTotalPixelsChecked_0()
        jtemp4 => j_imageAnalysisResults%jm_getImageColorResults_0()
        j_colorAverage => jtemp4%jm_getColorAverage_0()
        call j_colorAverage%jm_setAvgRed_1((real(j_redTotal, 4) / real(j_totalPixels, 4)))
        call j_colorAverage%jm_setAvgGreen_1((real(j_greenTotal, 4) / real(j_totalPixels, 4)))
        call j_colorAverage%jm_setAvgBlue_1((real(j_blueTotal, 4) / real(j_totalPixels, 4)))
        jresult => j_imageAnalysisResults
        return
  end function

  recursive subroutine ImageAnalysis_jm_processColorRangeResults_3(j_imageAnalysisResults, j_colorRangeInterface, j_color)
    class(ImageAnalysisResults), target, optional :: j_imageAnalysisResults
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    class(Color), target, optional :: j_color
    class(ImageColorRangeResults), pointer :: jtemp5
    class(ImageColorRangeResults), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_colorRangeInterface%jm_isInRange_1(j_color)) then
            jtemp5 => j_imageAnalysisResults%jm_getImageColorRangeResults_0()
            call jtemp5%jm_addMatchingPixelsChecked_0()
        else
            continue
        end if
        jtemp6 => j_imageAnalysisResults%jm_getImageColorRangeResults_0()
        call jtemp6%jm_addTotalPixelsChecked_0()
  end subroutine

  recursive subroutine ImageAnalysis_jm_processImageColorResults_3(j_imageColorResults, j_colorRangeInterface, j_color)
    class(ImageColorResults), target, optional :: j_imageColorResults
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    class(Color), target, optional :: j_color
    class(ColorRange), pointer :: jtemp7
    class(ColorRange), pointer :: jtemp8
    class(ColorRange), pointer :: jtemp9
    class(ColorRange), pointer :: jtemp10
    class(ColorRange), pointer :: jtemp11
    class(ColorRange), pointer :: jtemp12
    class(ColorRange), pointer :: jtemp13
    class(ColorRange), pointer :: jtemp14
    class(ColorRange), pointer :: jtemp15
    class(ColorRange), pointer :: jtemp16
    class(ColorRange), pointer :: jtemp17
    class(ColorRange), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getRed_0() < jtemp7%jm_getMinRed_0())) then
            jtemp8 => j_imageColorResults%jm_getColorRange_0()
            call jtemp8%jm_setMinRed_1(j_color%jm_getRed_0())
        end if
        jtemp9 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getGreen_0() < jtemp9%jm_getMinGreen_0())) then
            jtemp10 => j_imageColorResults%jm_getColorRange_0()
            call jtemp10%jm_setMinGreen_1(j_color%jm_getGreen_0())
        end if
        jtemp11 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getBlue_0() < jtemp11%jm_getMinBlue_0())) then
            jtemp12 => j_imageColorResults%jm_getColorRange_0()
            call jtemp12%jm_setMinBlue_1(j_color%jm_getBlue_0())
        end if
        jtemp13 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getRed_0() > jtemp13%jm_getMaxRed_0())) then
            jtemp14 => j_imageColorResults%jm_getColorRange_0()
            call jtemp14%jm_setMaxRed_1(j_color%jm_getRed_0())
        end if
        jtemp15 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getGreen_0() > jtemp15%jm_getMaxGreen_0())) then
            jtemp16 => j_imageColorResults%jm_getColorRange_0()
            call jtemp16%jm_setMaxGreen_1(j_color%jm_getGreen_0())
        end if
        jtemp17 => j_imageColorResults%jm_getColorRange_0()
        if ((j_color%jm_getBlue_0() > jtemp17%jm_getMaxBlue_0())) then
            jtemp18 => j_imageColorResults%jm_getColorRange_0()
            call jtemp18%jm_setMaxBlue_1(j_color%jm_getBlue_0())
        end if
  end subroutine
end module ImageAnalysis_m

