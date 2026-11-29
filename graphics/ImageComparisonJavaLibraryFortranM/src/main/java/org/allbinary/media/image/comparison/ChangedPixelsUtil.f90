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
module ChangedPixelsUtil_m
  use JR_m
  use BufferedImage_m
  use BasicArrayList_m
  use PoolInterface_m
  use BufferedImageCacheable_m
  use BufferedImageInfo_m
  use BufferedImageInfoFactory_m
  use BufferedImagePoolSingleton_m
  use PixelDelta_m
  use System_m
  use ImageComparisonResult_m
  use GPoint_m
  use ColorDelta_m
  implicit none

  type, extends(JObject) :: ChangedPixelsUtil
  end type

  integer(4), save :: ChangedPixelsUtil_jcell_START_X
  logical, save :: ChangedPixelsUtil_jset_START_X = .false.
  integer(4), save :: ChangedPixelsUtil_jcell_START_Y
  logical, save :: ChangedPixelsUtil_jset_START_Y = .false.
  integer(4), save :: ChangedPixelsUtil_jcell_OFFSET
  logical, save :: ChangedPixelsUtil_jset_OFFSET = .false.
  integer(4), save :: ChangedPixelsUtil_jcell_SCAN_SIZE
  logical, save :: ChangedPixelsUtil_jset_SCAN_SIZE = .false.
  integer(4), allocatable, save :: ChangedPixelsUtil_jcell_CLEAR_INT_ARRAY(:)
  logical, save :: ChangedPixelsUtil_jset_CLEAR_INT_ARRAY = .false.

contains

  function ChangedPixelsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ChangedPixelsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ChangedPixelsUtil)
      jresult => object
    end select
  end function

  function ChangedPixelsUtil_jstatic_START_X() result(jresult)
    integer(4) :: jresult
    if (.not. ChangedPixelsUtil_jset_START_X) then
      ChangedPixelsUtil_jset_START_X = .true.
      ChangedPixelsUtil_jcell_START_X = 0
    end if
    jresult = ChangedPixelsUtil_jcell_START_X
  end function

  subroutine ChangedPixelsUtil_jsetstatic_START_X(jvalue)
    integer(4), value :: jvalue
    ChangedPixelsUtil_jset_START_X = .true.
    ChangedPixelsUtil_jcell_START_X = jvalue
  end subroutine

  function ChangedPixelsUtil_jstatic_START_Y() result(jresult)
    integer(4) :: jresult
    if (.not. ChangedPixelsUtil_jset_START_Y) then
      ChangedPixelsUtil_jset_START_Y = .true.
      ChangedPixelsUtil_jcell_START_Y = 0
    end if
    jresult = ChangedPixelsUtil_jcell_START_Y
  end function

  subroutine ChangedPixelsUtil_jsetstatic_START_Y(jvalue)
    integer(4), value :: jvalue
    ChangedPixelsUtil_jset_START_Y = .true.
    ChangedPixelsUtil_jcell_START_Y = jvalue
  end subroutine

  function ChangedPixelsUtil_jstatic_OFFSET() result(jresult)
    integer(4) :: jresult
    if (.not. ChangedPixelsUtil_jset_OFFSET) then
      ChangedPixelsUtil_jset_OFFSET = .true.
      ChangedPixelsUtil_jcell_OFFSET = 0
    end if
    jresult = ChangedPixelsUtil_jcell_OFFSET
  end function

  subroutine ChangedPixelsUtil_jsetstatic_OFFSET(jvalue)
    integer(4), value :: jvalue
    ChangedPixelsUtil_jset_OFFSET = .true.
    ChangedPixelsUtil_jcell_OFFSET = jvalue
  end subroutine

  function ChangedPixelsUtil_jstatic_SCAN_SIZE() result(jresult)
    integer(4) :: jresult
    if (.not. ChangedPixelsUtil_jset_SCAN_SIZE) then
      ChangedPixelsUtil_jset_SCAN_SIZE = .true.
      ChangedPixelsUtil_jcell_SCAN_SIZE = 0
    end if
    jresult = ChangedPixelsUtil_jcell_SCAN_SIZE
  end function

  subroutine ChangedPixelsUtil_jsetstatic_SCAN_SIZE(jvalue)
    integer(4), value :: jvalue
    ChangedPixelsUtil_jset_SCAN_SIZE = .true.
    ChangedPixelsUtil_jcell_SCAN_SIZE = jvalue
  end subroutine

  function ChangedPixelsUtil_jstatic_CLEAR_INT_ARRAY() result(jresult)
    integer(4), allocatable :: jresult(:)
    if (.not. ChangedPixelsUtil_jset_CLEAR_INT_ARRAY) then
      ChangedPixelsUtil_jset_CLEAR_INT_ARRAY = .true.
      ChangedPixelsUtil_jcell_CLEAR_INT_ARRAY = JR_newIntArray((1800 * 1600))
    end if
    jresult = ChangedPixelsUtil_jcell_CLEAR_INT_ARRAY
  end function

  subroutine ChangedPixelsUtil_jsetstatic_CLEAR_INT_ARRAY(jvalue)
    integer(4) :: jvalue(:)
    ChangedPixelsUtil_jset_CLEAR_INT_ARRAY = .true.
    ChangedPixelsUtil_jcell_CLEAR_INT_ARRAY = jvalue
  end subroutine

  recursive function ChangedPixelsUtil_jnew_0() result(this)
    class(ChangedPixelsUtil), pointer :: this
    allocate(this)
    this%jclass = 'ChangedPixelsUtil'
        continue
  end function

  recursive function ChangedPixelsUtil_jm_generateBufferedImageChacheables_1(j_imageComparisonInfo) result(jresult)
    class(ImageComparisonResult), target, optional :: j_imageComparisonInfo
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_bufferedImageCacheables(:)
    class(BufferedImage), pointer :: j_originalBufferedImage
    class(BufferedImageInfo), pointer :: j_bufferedImageInfo
    class(PoolInterface), pointer :: j_poolInterface
    class(BufferedImageCacheable), pointer :: j_bufferedImageCacheable
    integer(4) :: j_index
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(PixelDelta), pointer :: j_pixelDelta
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(GPoint), pointer :: jtemp3
    class(GPoint), pointer :: jtemp4
    class(ColorDelta), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(GPoint), pointer :: jtemp7
    class(GPoint), pointer :: jtemp8
    class(ColorDelta), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        associate (jstaticref1 => j_imageComparisonInfo%jm_getBufferedImages_0())
        j_originalBufferedImage => jstaticref1((0) + 1)
        end associate
        j_bufferedImageCacheables = JR_newRefArray(2)
        j_bufferedImageInfo => BufferedImageInfoFactory_jm_getInstance_3(j_imageComparisonInfo%f_imageWidth, j_imageComparisonInfo%f_imageHeight, j_originalBufferedImage%jm_getType_0())
        j_poolInterface => BufferedImagePoolSingleton_jm_getInstance_0()
        j_index = 0
        do while ((j_index < size(j_bufferedImageCacheables, 1)))
            j_bufferedImageCacheable => BufferedImageCacheable_jcast(j_poolInterface%jm_remove_1(j_bufferedImageInfo))
            j_bufferedImageCacheables((j_index) + 1)%v => j_bufferedImageCacheable
            associate (jstaticref2 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((j_index) + 1)%v))
            jtemp1 => jstaticref2%jm_getBufferedImage_0()
            end associate
            call jtemp1%jm_setRGB_7(ChangedPixelsUtil_jstatic_START_X(), ChangedPixelsUtil_jstatic_START_Y(), j_bufferedImageInfo%jm_getWidth_0(), j_bufferedImageInfo%jm_getHeight_0(), ChangedPixelsUtil_jstatic_CLEAR_INT_ARRAY(), ChangedPixelsUtil_jstatic_OFFSET(), ChangedPixelsUtil_jstatic_SCAN_SIZE())
            j_index = j_index + 1
        end do
        j_vector => j_imageComparisonInfo%jm_getNonMatchingPixelVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_pixelDelta => PixelDelta_jcast(j_vector%jm_get_1(j_index))
            if ((.not. associated(j_pixelDelta%jm_getColorDelta_0()))) then
                call JR_print('ColorDelta')
                call System_jm_exit_1(0)
            end if
            jtemp3 => j_pixelDelta%jm_getPoint_0()
            jtemp4 => j_pixelDelta%jm_getPoint_0()
            jtemp5 => j_pixelDelta%jm_getColorDelta_0()
            associate (jstaticref3 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((0) + 1)%v))
            jtemp2 => jstaticref3%jm_getBufferedImage_0()
            end associate
            call jtemp2%jm_setRGB_3(jtemp3%jm_getX_0(), jtemp4%jm_getY_0(), jtemp5%jm_getRgb1_0())
            jtemp7 => j_pixelDelta%jm_getPoint_0()
            jtemp8 => j_pixelDelta%jm_getPoint_0()
            jtemp9 => j_pixelDelta%jm_getColorDelta_0()
            associate (jstaticref4 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((1) + 1)%v))
            jtemp6 => jstaticref4%jm_getBufferedImage_0()
            end associate
            call jtemp6%jm_setRGB_3(jtemp7%jm_getX_0(), jtemp8%jm_getY_0(), jtemp9%jm_getRgb2_0())
            j_index = j_index + 1
        end do
        jresult = j_bufferedImageCacheables
        return
  end function
end module ChangedPixelsUtil_m

