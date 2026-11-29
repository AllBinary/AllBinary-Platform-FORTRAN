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
! package org.allbinary.media.image
module ImageSwtRotationUtil_m
  use JR_m
  use Features_m
  use GameFeatureFactory_m
  use LogUtil_m
  use CommonStrings_m
  use SWT_m
  use GC_m
  use ImageData_m
  use Image_m
  use ImageUtil_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: ImageSwtRotationUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageUtil), pointer :: f_imageUtil => null()
    class(GameFeatureFactory), pointer :: f_gameFeatureFactory => null()
    class(Features), pointer :: f_features => null()
    character(len=:), allocatable :: f_NO_COPY
  contains
    procedure :: jm_getRotatedImage_2 => ImageSwtRotationUtil_jm_getRotatedImage_2
    procedure :: jm_getRotatedImage2_4 => ImageSwtRotationUtil_jm_getRotatedImage2_4
    procedure :: jm_rotateImage_4 => ImageSwtRotationUtil_jm_rotateImage_4
    procedure :: jm_getRotatedImageSWT_4 => ImageSwtRotationUtil_jm_getRotatedImageSWT_4
    procedure :: jm_getRotatedImages_3 => ImageSwtRotationUtil_jm_getRotatedImages_3
    procedure :: jm_createSpriteImage_1 => ImageSwtRotationUtil_jm_createSpriteImage_1
  end type

  class(ImageSwtRotationUtil), pointer, save :: ImageSwtRotationUtil_jcell_instance => null()
  logical, save :: ImageSwtRotationUtil_jset_instance = .false.

contains

  function ImageSwtRotationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageSwtRotationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageSwtRotationUtil)
      jresult => object
    end select
  end function

  function ImageSwtRotationUtil_jstatic_instance() result(jresult)
    class(ImageSwtRotationUtil), pointer :: jresult
    if (.not. ImageSwtRotationUtil_jset_instance) then
      ImageSwtRotationUtil_jset_instance = .true.
      ImageSwtRotationUtil_jcell_instance => ImageSwtRotationUtil_jnew_0()
    end if
    jresult => ImageSwtRotationUtil_jcell_instance
  end function

  subroutine ImageSwtRotationUtil_jsetstatic_instance(jvalue)
    class(ImageSwtRotationUtil), target, optional :: jvalue
    ImageSwtRotationUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageSwtRotationUtil_jcell_instance => jvalue
    else
      ImageSwtRotationUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageSwtRotationUtil_jnew_0() result(this)
    class(ImageSwtRotationUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageSwtRotationUtil'
    this%f_NO_COPY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
    this%f_gameFeatureFactory => GameFeatureFactory_jm_getInstance_0()
    this%f_features => Features_jm_getInstance_0()
    this%f_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
        continue
  end function

  recursive function ImageSwtRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageSwtRotationUtil), pointer :: jresult
        jresult => ImageSwtRotationUtil_jstatic_instance()
        return
  end function

  recursive function ImageSwtRotationUtil_jm_getRotatedImage_2(this, j_bufferedImage, j_totalAngle) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_bufferedImage
            return
        end if
        jresult => j_bufferedImage
        return
  end function

  recursive function ImageSwtRotationUtil_jm_getRotatedImage2_4(this, j_bufferedImage, j_newBufferedImage, j_gc, j_angle) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    class(Image), target, optional :: j_newBufferedImage
    class(GC), target, optional :: j_gc
    real(4), value :: j_angle
    class(Image), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_bufferedImage
            return
        end if
        jresult => j_bufferedImage
        return
  end function

  recursive function ImageSwtRotationUtil_jm_rotateImage_4(this, j_originalSwtImage, j_newSwtImage, j_gc, j_totalAngle) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    class(Image), target, optional :: j_originalSwtImage
    class(Image), target, optional :: j_newSwtImage
    class(GC), target, optional :: j_gc
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
        jresult => this%jm_getRotatedImage2_4(j_originalSwtImage, j_newSwtImage, j_gc, j_totalAngle)
        return
  end function

  recursive function ImageSwtRotationUtil_jm_getRotatedImageSWT_4(this, j_bufferedImage, j_newSwtImage, j_gc, j_totalAngle) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    class(Image), target, optional :: j_newSwtImage
    class(GC), target, optional :: j_gc
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
        jresult => this%jm_getRotatedImage2_4(j_bufferedImage, j_newSwtImage, j_gc, j_totalAngle)
        return
  end function

  recursive function ImageSwtRotationUtil_jm_getRotatedImages_3(this, j_bufferedImage, j_numberOfFrames, j_totalAngle) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_numberOfFrames
    integer(4), value :: j_totalAngle
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_angle
    integer(4) :: j_size
    integer(4) :: j_index
        j_bufferedImageArray = JR_newRefArray(j_numberOfFrames)
        continue
        j_size = size(j_bufferedImageArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_angle = (((j_totalAngle / j_size)) * j_index)
            j_bufferedImageArray((j_index) + 1)%v => this%jm_getRotatedImage_2(j_bufferedImage, j_angle)
            j_index = j_index + 1
        end do
        jresult = j_bufferedImageArray
        return
  end function

  recursive function ImageSwtRotationUtil_jm_createSpriteImage_1(this, j_bufferedImageArray) result(jresult)
    class(ImageSwtRotationUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    class(Image), pointer :: jresult
    integer(4) :: j_columns
    integer(4) :: j_rows
    integer(4) :: j_size
    class(Image), pointer :: j_firstBufferedImage
    class(ImageData), pointer :: j_imageData
    class(Image), pointer :: j_bufferedImage
    class(GC), pointer :: j_gc
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    class(Image), pointer :: j_nextBufferedImage
    integer(4) :: j_index
    class(Rectangle), pointer :: jtemp1
    class(Rectangle), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_columns = 9
        j_rows = 0
        j_size = size(j_bufferedImageArray, 1)
        if ((j_size < j_columns)) then
            j_columns = j_size
        end if
        j_rows = ((j_size / j_columns))
        if ((mod(j_size, j_columns) /= 0)) then
            j_rows = j_rows + 1
        end if
        j_firstBufferedImage => Image_jcast(j_bufferedImageArray((0) + 1)%v)
        j_imageData => j_firstBufferedImage%jm_getImageData_0()
        j_bufferedImage => this%f_imageUtil%jm_create_2((j_imageData%f_width * j_columns), (j_imageData%f_height * j_rows))
        j_gc => GC_jnew_1(Image_jas_Drawable_jnew(j_bufferedImage))
        call j_gc%jm_setAntialias_1(SWT_jstatic_ON())
        call j_gc%jm_setInterpolation_1(SWT_jstatic_HIGH())
        j_columnIndex = 0
        j_rowIndex = 0
        continue
        j_index = 0
        do while ((j_index < j_size))
            if ((((j_index / 9) /= 0) .and. (mod(j_index, 9) == 0))) then
                j_rowIndex = j_rowIndex + 1
                j_columnIndex = 0
            end if
            j_nextBufferedImage => Image_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_imageData => j_nextBufferedImage%jm_getImageData_0()
            jtemp1 => j_bufferedImage%jm_getBounds_0()
            jtemp2 => j_bufferedImage%jm_getBounds_0()
            call j_gc%jm_drawImage_9(j_bufferedImage, 0, 0, jtemp1%f_width, jtemp2%f_height, (j_imageData%f_width * j_columnIndex), (j_imageData%f_height * j_rowIndex), j_imageData%f_width, j_imageData%f_height)
            j_columnIndex = j_columnIndex + 1
            j_index = j_index + 1
        end do
        call j_gc%jm_dispose_0()
        jresult => j_bufferedImage
        return
  end function
end module ImageSwtRotationUtil_m

