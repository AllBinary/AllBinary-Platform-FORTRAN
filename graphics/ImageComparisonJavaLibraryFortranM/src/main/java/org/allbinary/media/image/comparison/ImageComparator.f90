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
! package org.allbinary.media.image.comparison
module ImageComparator_m
  use JR_m
  use BufferedImage_m
  use GPoint_m
  use PointFactory_m
  use ColorCacheFactory_m
  use ColorCacheable_m
  use StringUtil_m
  use AutomaticCacheInterface_m
  use PixelDeltaFactory_m
  use Integer_m
  use Long_m
  use ImageComparatorConstraintsInterface_m
  use Color_m
  use ImageComparisonResult_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: ImageComparator
    class(ImageComparatorConstraintsInterface), pointer :: f_imageComparatorConstraintsInterface => null()
  contains
    procedure :: jm_process_2 => ImageComparator_jm_process_2
    procedure :: jm_compare_5 => ImageComparator_jm_compare_5
    procedure :: jm_compare_6 => ImageComparator_jm_compare_6
  end type


contains

  function ImageComparator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparator)
      jresult => object
    end select
  end function

  recursive function ImageComparator_jnew_1(j_imageComparatorConstraintsInterface) result(this)
    class(ImageComparatorConstraintsInterface), target, optional :: j_imageComparatorConstraintsInterface
    class(ImageComparator), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparator'
    
        this%f_imageComparatorConstraintsInterface => j_imageComparatorConstraintsInterface
  end function

  recursive subroutine ImageComparator_jm_process_2(this, j_imageComparisonInfo, j_point)
    class(ImageComparator), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonInfo
    class(GPoint), target, optional :: j_point
    logical :: j_isCollsionWithAvoidRectangles
    integer(4) :: j_rgb1
    integer(4) :: j_rgb2
    class(AutomaticCacheInterface), pointer :: j_automaticCacheInterface
    integer(4) :: j_colorInteger
    class(ColorCacheable), pointer :: j_colorCacheable
    class(Color), pointer :: j_color
    integer(4) :: j_colorInteger2
    class(ColorCacheable), pointer :: j_colorCacheable2
    class(Color), pointer :: j_color2
    logical :: jsc_N69436
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isCollsionWithAvoidRectangles = this%f_imageComparatorConstraintsInterface%jm_isCollisionWithAvoidRectangles_1(j_point)
        if ((.not. j_isCollsionWithAvoidRectangles)) then
            associate (jstaticref1 => j_imageComparisonInfo%jm_getBufferedImages_0())
            j_rgb1 = jstaticref1((0) + 1)%jm_getRGB_2(j_point%jm_getX_0(), j_point%jm_getY_0())
            end associate
            associate (jstaticref2 => j_imageComparisonInfo%jm_getBufferedImages_0())
            j_rgb2 = jstaticref2((1) + 1)%jm_getRGB_2(j_point%jm_getX_0(), j_point%jm_getY_0())
            end associate
            j_automaticCacheInterface => ColorCacheFactory_jm_getInstance_0()
            j_colorInteger = JR_intString(j_rgb1)
            j_colorCacheable => ColorCacheable_jcast(j_automaticCacheInterface%jm_get_1(JR_boxInt(j_colorInteger)))
            j_color => j_colorCacheable%jm_getColor_0()
            j_colorInteger2 = JR_intString(j_rgb2)
            j_colorCacheable2 => ColorCacheable_jcast(j_automaticCacheInterface%jm_get_1(JR_boxInt(j_colorInteger)))
            j_color2 => j_colorCacheable%jm_getColor_0()
            jsc_N69436 = this%f_imageComparatorConstraintsInterface%jm_isColorAllowed_3(0, j_point, j_color)
            if (.not. jsc_N69436) then
                jsc_N69436 = this%f_imageComparatorConstraintsInterface%jm_isColorAllowed_3(1, j_point, j_color2)
            end if
            if (jsc_N69436) then
                if ((abs((j_rgb1 - j_rgb2)) <= j_imageComparisonInfo%jm_getTolerance_0())) then
                    j_imageComparisonInfo%f_pixelsThatMatch = j_imageComparisonInfo%f_pixelsThatMatch + 1
                else
                    call j_imageComparisonInfo%jm_add_1(PixelDeltaFactory_jm_getInstance_4(j_point%jm_getX_0(), j_point%jm_getY_0(), j_rgb1, j_rgb2))
                end if
            end if
        else
            j_imageComparisonInfo%f_pixelsIgnored = j_imageComparisonInfo%f_pixelsIgnored + 1
        end if
  end subroutine

  recursive function ImageComparator_jm_compare_5(this, j_bufferedImage1, j_bufferedImage2, j_frameOne, j_frameTwo, j_tolerance) result(jresult)
    class(ImageComparator), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage1
    class(BufferedImage), target, optional :: j_bufferedImage2
    integer(8), value :: j_frameOne
    integer(8), value :: j_frameTwo
    integer(4), value :: j_tolerance
    class(ImageComparisonResult), pointer :: jresult
    class(StringUtil), pointer :: jtemp1
        jtemp1 => StringUtil_jm_getInstance_0()
        jresult => this%jm_compare_6(j_bufferedImage1, j_bufferedImage2, j_frameOne, j_frameTwo, j_tolerance, jtemp1%f_EMPTY_STRING)
        return
  end function

  recursive function ImageComparator_jm_compare_6(this, j_bufferedImage1, j_bufferedImage2, j_frameOne, j_frameTwo, j_tolerance, j_name) result(jresult)
    class(ImageComparator), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage1
    class(BufferedImage), target, optional :: j_bufferedImage2
    integer(8), value :: j_frameOne
    integer(8), value :: j_frameTwo
    integer(4), value :: j_tolerance
    character(len=*), intent(in) :: j_name
    class(ImageComparisonResult), pointer :: jresult
    class(ImageComparisonResult), pointer :: j_imageComparisonInfo
    integer(4) :: j_indexX
    integer(4) :: j_indexY
    class(PointFactory), pointer :: jtemp2
    class(BasicArrayList), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (((.not. present(j_bufferedImage1)) .or. (.not. present(j_bufferedImage2)))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_imageComparisonInfo => ImageComparisonResult_jnew_6(j_name, j_bufferedImage1, j_bufferedImage2, j_frameOne, j_frameTwo, j_tolerance)
        j_indexY = 0
        do while ((j_indexY < j_imageComparisonInfo%f_imageHeight))
            j_indexX = 0
            do while ((j_indexX < j_imageComparisonInfo%f_imageWidth))
                jtemp2 => PointFactory_jm_getInstance_0()
                call this%jm_process_2(j_imageComparisonInfo, jtemp2%jm_createXY_2(j_indexX, j_indexY))
                jtemp3 => j_imageComparisonInfo%jm_getNonMatchingPixelVector_0()
                if ((jtemp3%jm_size_0() > this%f_imageComparatorConstraintsInterface%jm_getMaxNonMatchingPixelDeltas_0())) then
                    exit
                end if
                j_indexX = j_indexX + 1
            end do
            j_indexY = j_indexY + 1
        end do
        jresult => j_imageComparisonInfo
        return
  end function
end module ImageComparator_m

