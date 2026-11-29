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
! package org.allbinary.media.image.comparison.motion
module MotionRectanglesImageInputOutput_m
  use JR_m
  use BufferedImage_m
  use BasicArrayList_m
  use ImageOutputData_m
  use LogUtil_m
  use LongUtil_m
  use StringMaker_m
  use AutomaticCacheInterface_m
  use PoolInterface_m
  use MediaDataFactory_m
  use ImagePersistanceUtil_m
  use BufferedImageCacheable_m
  use BufferedImageInfo_m
  use BufferedImageInfoFactory_m
  use BufferedImagePoolSingleton_m
  use ImageComparisonResult_m
  use ImageIOInterface_m
  use CommonStrings_m
  use Long_m
  use AllMotionRectanglesResultsCacheSingleton_m
  use MotionRectanglesResultsFrameCacheable_m
  use MotionRectangles_m
  use ConsolidatedMotionRectanglesResultsCacheSingleton_m
  use ConstrainedMotionRectanglesResultsCacheSingleton_m
  use Graphics_m
  use MotionRectangle_m
  use Rectangle_m
  use Color_m
  implicit none

  type, extends(ImageIOInterface) :: MotionRectanglesImageInputOutput
    class(LogUtil), pointer :: f_logUtil => null()
    integer(4) :: f_NUMBER_OF_IMAGES = 0
  contains
    procedure :: jm_save_1 => MotionRectanglesImageInputOutput_jm_save_1
    procedure :: jm_save_2 => MotionRectanglesImageInputOutput_jm_save_2
  end type


contains

  function MotionRectanglesImageInputOutput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectanglesImageInputOutput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectanglesImageInputOutput)
      jresult => object
    end select
  end function

  recursive function MotionRectanglesImageInputOutput_jnew_0() result(this)
    class(MotionRectanglesImageInputOutput), pointer :: this
    allocate(this)
    this%jclass = 'MotionRectanglesImageInputOutput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_NUMBER_OF_IMAGES = 1
        continue
  end function

  recursive subroutine MotionRectanglesImageInputOutput_jm_save_1(this, j_frame)
    class(MotionRectanglesImageInputOutput), target :: this
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(MotionRectanglesResultsFrameCacheable), pointer :: j_motionRectanglesResultsFrameCacheable
    class(MotionRectangles), pointer :: j_motionRectangles
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        associate (jstatic_N71029 => AutomaticCacheInterface_jcast(AllMotionRectanglesResultsCacheSingleton_jm_getInstance_0()))
        j_motionRectanglesResultsFrameCacheable => MotionRectanglesResultsFrameCacheable_jcast(jstatic_N71029%jm_get_1(j_frame))
        end associate
        if (associated(j_motionRectanglesResultsFrameCacheable)) then
            j_motionRectangles => j_motionRectanglesResultsFrameCacheable%jm_getMotionRectangles_0()
            call this%jm_save_2(j_motionRectangles, j_frame)
            associate (jstatic_N71293 => AutomaticCacheInterface_jcast(ConsolidatedMotionRectanglesResultsCacheSingleton_jm_g_7208c2d5()))
            j_motionRectanglesResultsFrameCacheable => MotionRectanglesResultsFrameCacheable_jcast(jstatic_N71293%jm_get_1(j_frame))
            end associate
            j_motionRectangles => j_motionRectanglesResultsFrameCacheable%jm_getMotionRectangles_0()
            call this%jm_save_2(j_motionRectangles, j_frame)
            associate (jstatic_N71440 => AutomaticCacheInterface_jcast(ConstrainedMotionRectanglesResultsCacheSingleton_jm_ge_b5daf6b0()))
            j_motionRectanglesResultsFrameCacheable => MotionRectanglesResultsFrameCacheable_jcast(jstatic_N71440%jm_get_1(j_frame))
            end associate
            j_motionRectangles => j_motionRectanglesResultsFrameCacheable%jm_getMotionRectangles_0()
            call this%jm_save_2(j_motionRectangles, j_frame)
        else
            call this%f_logUtil%jm_putF_3(('No Motion Rectangle Results for Frame: ' // JR_toString(j_frame)), this, j_commonStrings%f_SAVE)
        end if
  end subroutine

  recursive subroutine MotionRectanglesImageInputOutput_jm_save_2(this, j_motionRectangles, j_frame)
    class(MotionRectanglesImageInputOutput), target :: this
    class(MotionRectangles), target, optional :: j_motionRectangles
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(StringMaker), pointer :: j_filePathStringBuffer
    class(StringMaker), pointer :: j_filePathStringBuffer1
    class(StringMaker), pointer :: j_filePathStringBuffer2
    class(StringMaker), pointer :: j_filePathStringBuffer3
    type(JRef), allocatable :: j_bufferedImageCacheables(:)
    class(ImageComparisonResult), pointer :: j_imageComparisonInfo
    class(BufferedImage), pointer :: j_originalBufferedImage
    class(BufferedImageInfo), pointer :: j_bufferedImageInfo
    class(PoolInterface), pointer :: j_poolInterface
    integer(4) :: j_index
    type(JRef), allocatable :: j_bufferedImageGraphicsArray(:)
    class(BasicArrayList), pointer :: j_rectangelList
    integer(4) :: j_size
    class(MotionRectangle), pointer :: j_motionRectangle
    class(Rectangle), pointer :: j_rectangle
    integer(4) :: j_index2
    class(ImagePersistanceUtil), pointer :: j_imagePersistanceUtil
    class(MediaDataFactory), pointer :: jtemp1
    class(MediaDataFactory), pointer :: jtemp2
    class(MediaDataFactory), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_filePathStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer%jm_append_1(ImageOutputData_jstatic_SAVE_PATH())
        jdiscardRef => j_filePathStringBuffer%jm_append_1(LongUtil_jm_fillIn_1(JR_toString(j_frame)))
        jdiscardRef => j_filePathStringBuffer%jm_append_1('_')
        jdiscardRef => j_filePathStringBuffer%jm_append_1(j_motionRectangles%jm_getName_0())
        j_filePathStringBuffer1 => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer1%jm_append_1(j_filePathStringBuffer%jm_toString_0())
        jdiscardRef => j_filePathStringBuffer1%jm_append_1('_1')
        jtemp1 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer1%jm_append_1(jtemp1%f_JPG%jm_getExtension_0())
        j_filePathStringBuffer2 => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer2%jm_append_1(j_filePathStringBuffer%jm_toString_0())
        jdiscardRef => j_filePathStringBuffer2%jm_append_1('_2')
        jtemp2 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer2%jm_append_1(jtemp2%f_JPG%jm_getExtension_0())
        j_filePathStringBuffer3 => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer3%jm_append_1(j_filePathStringBuffer%jm_toString_0())
        jtemp3 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer3%jm_append_1(jtemp3%f_JPG%jm_getExtension_0())
        call this%f_logUtil%jm_putF_3(('Motion Image File Path 1: ' // j_filePathStringBuffer1%jm_toString_0()), this, j_commonStrings%f_SAVE)
        call this%f_logUtil%jm_putF_3(('Motion Image File Path 2: ' // j_filePathStringBuffer2%jm_toString_0()), this, j_commonStrings%f_SAVE)
        call this%f_logUtil%jm_putF_3(('Motion Image File Path 2: ' // j_filePathStringBuffer3%jm_toString_0()), this, j_commonStrings%f_SAVE)
        j_bufferedImageCacheables = JR_newRefArray(this%f_NUMBER_OF_IMAGES)
        j_imageComparisonInfo => j_motionRectangles%jm_getImageComparisonResult_0()
        associate (jstaticref1 => j_imageComparisonInfo%jm_getBufferedImages_0())
        j_originalBufferedImage => jstaticref1((0) + 1)
        end associate
        j_bufferedImageInfo => BufferedImageInfoFactory_jm_getInstance_3(j_imageComparisonInfo%f_imageWidth, j_imageComparisonInfo%f_imageHeight, j_originalBufferedImage%jm_getType_0())
        j_poolInterface => BufferedImagePoolSingleton_jm_getInstance_0()
        j_index = 0
        do while ((j_index < this%f_NUMBER_OF_IMAGES))
            j_bufferedImageCacheables((j_index) + 1)%v => BufferedImageCacheable_jcast(j_poolInterface%jm_remove_1(j_bufferedImageInfo))
            j_index = j_index + 1
        end do
        associate (jstaticref2 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((0) + 1)%v))
        jtemp4 => jstaticref2%jm_getBufferedImage_0()
        end associate
        associate (jstaticref3 => j_imageComparisonInfo%jm_getBufferedImages_0())
        call jtemp4%jm_setData_1(jstaticref3((1) + 1)%jm_getData_0())
        end associate
        if ((this%f_NUMBER_OF_IMAGES > 1)) then
            associate (jstaticref4 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((1) + 1)%v))
            jtemp5 => jstaticref4%jm_getBufferedImage_0()
            end associate
            associate (jstaticref5 => j_imageComparisonInfo%jm_getBufferedImages_0())
            call jtemp5%jm_setData_1(jstaticref5((1) + 1)%jm_getData_0())
            end associate
        end if
        continue
        j_bufferedImageGraphicsArray = JR_newRefArray(this%f_NUMBER_OF_IMAGES)
        j_index = 0
        do while ((j_index < this%f_NUMBER_OF_IMAGES))
            associate (jstaticref6 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((j_index) + 1)%v))
            jtemp6 => jstaticref6%jm_getBufferedImage_0()
            end associate
            j_bufferedImageGraphicsArray((j_index) + 1)%v => jtemp6%jm_getGraphics_0()
            j_index = j_index + 1
        end do
        j_rectangelList => j_motionRectangles%jm_getVector_0()
        j_size = j_rectangelList%jm_size_0()
        j_index2 = 0
        do while ((j_index2 < j_size))
            j_motionRectangle => MotionRectangle_jcast(j_rectangelList%jm_get_1(j_index2))
            j_rectangle => j_motionRectangle%jm_getRectangle_0()
            j_index = 0
            do while ((j_index < this%f_NUMBER_OF_IMAGES))
                associate (jstaticref7 => Graphics_jcast(j_bufferedImageGraphicsArray((j_index) + 1)%v))
                call jstaticref7%jm_setColor_1(Color_jstatic_ORANGE())
                end associate
                associate (jstaticref8 => Graphics_jcast(j_bufferedImageGraphicsArray((j_index) + 1)%v))
                call jstaticref8%jm_drawRect_4(j_rectangle%f_x, j_rectangle%f_y, j_rectangle%f_width, j_rectangle%f_height)
                end associate
                j_index = j_index + 1
            end do
            j_index2 = j_index2 + 1
        end do
        j_imagePersistanceUtil => ImagePersistanceUtil_jm_getInstance_0()
        if ((this%f_NUMBER_OF_IMAGES > 1)) then
            associate (jstaticref9 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((1) + 1)%v))
            call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePathStringBuffer1%jm_toString_0(), jstaticref9%jm_getBufferedImage_0())
            end associate
        end if
        associate (jstaticref10 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((0) + 1)%v))
        call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePathStringBuffer2%jm_toString_0(), jstaticref10%jm_getBufferedImage_0())
        end associate
        if ((this%f_NUMBER_OF_IMAGES > 2)) then
            associate (jstaticref11 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((2) + 1)%v))
            call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePathStringBuffer3%jm_toString_0(), jstaticref11%jm_getBufferedImage_0())
            end associate
        end if
  end subroutine
end module MotionRectanglesImageInputOutput_m

