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
module ImageUtil_m
  use JR_m
  use Graphics2D_m
  use GraphicsConfiguration_m
  use GraphicsDevice_m
  use GraphicsEnvironment_m
  use Transparency_m
  use AffineTransform_m
  use BufferedImage_m
  use Image_m
  use StringMaker_m
  use CommonLabels_m
  use CommonSeps_m
  use CommonStrings_m
  use J2SEImmutableImage_m
  use J2SEMutableImage_m
  implicit none

  type, extends(JObject) :: ImageUtil
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    character(len=:), allocatable :: f_IIOIMAGE_POOL_NAME
    character(len=:), allocatable :: f_CREATE_BUFFERED_IMAGE
  contains
    procedure :: jm_getDefaultConfiguration_0 => ImageUtil_jm_getDefaultConfiguration_0
    procedure :: jm_create_2 => ImageUtil_jm_create_2
    procedure :: jm_createBufferedImageForResize_3 => ImageUtil_jm_createBufferedImageForResize_3
    procedure :: jm_createBufferedImage2_3 => ImageUtil_jm_createBufferedImage2_3
    procedure :: jm_createBufferedImage3_4 => ImageUtil_jm_createBufferedImage3_4
    procedure :: jm_createBufferedImageForSave_3 => ImageUtil_jm_createBufferedImageForSave_3
    procedure :: jm_createBufferedImage_4 => ImageUtil_jm_createBufferedImage_4
    procedure :: jm_createBufferedImageAllowTranslate_5 => ImageUtil_jm_createBufferedImageAllowTranslate_5
    procedure :: jm_createBufferedImageWithLargerCanvas_3 => ImageUtil_jm_createBufferedImageWithLargerCanvas_3
    procedure :: jm_convertToBufferedImage_1 => ImageUtil_jm_convertToBufferedImage_1
    procedure :: jm_getBufferedImage_1 => ImageUtil_jm_getBufferedImage_1
    procedure :: jm_toString_1 => ImageUtil_jm_toString_1
  end type

  class(ImageUtil), pointer, save :: ImageUtil_jcell_instance => null()
  logical, save :: ImageUtil_jset_instance = .false.

contains

  function ImageUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageUtil)
      jresult => object
    end select
  end function

  function ImageUtil_jstatic_instance() result(jresult)
    class(ImageUtil), pointer :: jresult
    if (.not. ImageUtil_jset_instance) then
      ImageUtil_jset_instance = .true.
      ImageUtil_jcell_instance => ImageUtil_jnew_0()
    end if
    jresult => ImageUtil_jcell_instance
  end function

  subroutine ImageUtil_jsetstatic_instance(jvalue)
    class(ImageUtil), target, optional :: jvalue
    ImageUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageUtil_jcell_instance => jvalue
    else
      ImageUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageUtil_jnew_0() result(this)
    class(ImageUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageUtil'
    this%f_IIOIMAGE_POOL_NAME = ''
    this%f_CREATE_BUFFERED_IMAGE = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME'
    this%f_CREATE_BUFFERED_IMAGE = 'createBufferedImage'
        continue
  end function

  recursive function ImageUtil_jm_getInstance_0() result(jresult)
    class(ImageUtil), pointer :: jresult
        jresult => ImageUtil_jstatic_instance()
        return
  end function

  recursive function ImageUtil_jm_getDefaultConfiguration_0(this) result(jresult)
    class(ImageUtil), target :: this
    class(GraphicsConfiguration), pointer :: jresult
    class(GraphicsEnvironment), pointer :: j_ge
    class(GraphicsDevice), pointer :: j_gd
        j_ge => GraphicsEnvironment_jm_getLocalGraphicsEnvironment_0()
        j_gd => j_ge%jm_getDefaultScreenDevice_0()
        jresult => j_gd%jm_getDefaultConfiguration_0()
        return
  end function

  recursive function ImageUtil_jm_create_2(this, j_width, j_height) result(jresult)
    class(ImageUtil), target :: this
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(BufferedImage), pointer :: jresult
    class(GraphicsConfiguration), pointer :: j_graphicsConfiguration
        j_graphicsConfiguration => this%jm_getDefaultConfiguration_0()
        jresult => j_graphicsConfiguration%jm_createCompatibleImage_3(j_width, j_height, Transparency_jstatic_TRANSLUCENT())
        return
  end function

  recursive function ImageUtil_jm_createBufferedImageForResize_3(this, j_bufferedImageArray, j_percent, j_scale) result(jresult)
    class(ImageUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_percent
    logical, value :: j_scale
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    type(JRef), allocatable :: j_scaledBufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    integer(4) :: j_index
        j_size = size(j_bufferedImageArray, 1)
        j_scaledBufferedImageArray = JR_newRefArray(j_size)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_newWidth = (((j_bufferedImage%jm_getWidth_0() * j_percent) / 100))
            j_newHeight = (((j_bufferedImage%jm_getHeight_0() * j_percent) / 100))
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage_4(j_bufferedImage, j_newWidth, j_newHeight, j_scale)
            j_index = j_index + 1
        end do
        jresult = j_scaledBufferedImageArray
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage2_3(this, j_bufferedImageArray, j_percent, j_scale) result(jresult)
    class(ImageUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    real(4), value :: j_percent
    logical, value :: j_scale
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    type(JRef), allocatable :: j_scaledBufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    integer(4) :: j_index
        j_size = size(j_bufferedImageArray, 1)
        j_scaledBufferedImageArray = JR_newRefArray(j_size)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_newWidth = JR_d2i(real(((real(j_bufferedImage%jm_getWidth_0(), 4) * j_percent)), 8))
            j_newHeight = JR_d2i(real(((real(j_bufferedImage%jm_getHeight_0(), 4) * j_percent)), 8))
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage_4(j_bufferedImage, j_newWidth, j_newHeight, j_scale)
            j_index = j_index + 1
        end do
        jresult = j_scaledBufferedImageArray
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage3_4(this, j_bufferedImageArray, j_width, j_height, j_scale) result(jresult)
    class(ImageUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_width
    integer(4), value :: j_height
    logical, value :: j_scale
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    type(JRef), allocatable :: j_scaledBufferedImageArray(:)
    integer(4) :: j_index
        j_size = size(j_bufferedImageArray, 1)
        j_scaledBufferedImageArray = JR_newRefArray(j_size)
        j_index = 0
        do while ((j_index < j_size))
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage_4(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_width, j_height, j_scale)
            j_index = j_index + 1
        end do
        jresult = j_scaledBufferedImageArray
        return
  end function

  recursive function ImageUtil_jm_createBufferedImageForSave_3(this, j_bufferedImage, j_newWidth, j_newHeight) result(jresult)
    class(ImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    class(BufferedImage), pointer :: jresult
        jresult => this%jm_createBufferedImage_4(j_bufferedImage, j_newWidth, j_newHeight, .true.)
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage_4(this, j_bufferedImage, j_newWidth, j_newHeight, j_scale) result(jresult)
    class(ImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    logical, value :: j_scale
    class(BufferedImage), pointer :: jresult
        jresult => this%jm_createBufferedImageAllowTranslate_5(j_bufferedImage, j_newWidth, j_newHeight, j_scale, .false.)
        return
  end function

  recursive function ImageUtil_jm_createBufferedImageAllowTranslate_5(this, j_bufferedImage, j_newWidth, j_newHeight, j_scale, j_allowTranslate) result(jresult)
    class(ImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    logical, value :: j_scale
    logical, value :: j_allowTranslate
    class(BufferedImage), pointer :: jresult
    real(8) :: j_width
    real(8) :: j_height
    real(8) :: j_d_newWidth
    real(8) :: j_d_newHeight
    real(8) :: j_widthRatio
    real(8) :: j_heightRatio
    real(8) :: j_ratioX
    real(8) :: j_ratioY
    class(AffineTransform), pointer :: j_affineTransform
    real(8) :: j_dx
    real(8) :: j_dy
    class(BufferedImage), pointer :: j_newBufferedImage
    class(Graphics2D), pointer :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_width = real(j_bufferedImage%jm_getWidth_0(), 8)
        j_height = real(j_bufferedImage%jm_getHeight_0(), 8)
        j_d_newWidth = real(j_newWidth, 8)
        j_d_newHeight = real(j_newHeight, 8)
        j_widthRatio = (j_d_newWidth / j_width)
        j_heightRatio = (j_d_newHeight / j_height)
        j_ratioX = 1.0d0
        j_ratioY = 1.0d0
        if (j_scale) then
            j_ratioX = j_widthRatio
            j_ratioY = j_heightRatio
        end if
        j_affineTransform => AffineTransform_jm_getScaleInstance_2(j_ratioX, j_ratioY)
        if (((.not. j_scale) .and. j_allowTranslate)) then
            j_dx = (((real(j_newWidth, 8) - j_width)) / 2.0d0)
            j_dy = (((real(j_newHeight, 8) - j_height)) / 2.0d0)
            call j_affineTransform%jm_translate_2(j_dx, j_dy)
        end if
        j_newBufferedImage => BufferedImage_jnew_3(j_newWidth, j_newHeight, BufferedImage_jstatic_TYPE_INT_ARGB_PRE())
        j_graphics => j_newBufferedImage%jm_createGraphics_0()
        call j_graphics%jm_drawRenderedImage_2(j_bufferedImage, j_affineTransform)
        jresult => j_newBufferedImage
        return
  end function

  recursive function ImageUtil_jm_createBufferedImageWithLargerCanvas_3(this, j_bufferedImage, j_newWidth, j_newHeight) result(jresult)
    class(ImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    class(BufferedImage), pointer :: jresult
    real(8) :: j_width
    real(8) :: j_height
    real(8) :: j_d_newWidth
    real(8) :: j_d_newHeight
    real(8) :: j_widthRatio
    real(8) :: j_heightRatio
    integer(4) :: j_dx2
    integer(4) :: j_dy2
    integer(4) :: j_dx
    integer(4) :: j_dy
    integer(4) :: j_dx4
    integer(4) :: j_dy4
    class(BufferedImage), pointer :: j_newBufferedImage
    class(Graphics2D), pointer :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_width = real(j_bufferedImage%jm_getWidth_0(), 8)
        j_height = real(j_bufferedImage%jm_getHeight_0(), 8)
        j_d_newWidth = real(j_newWidth, 8)
        j_d_newHeight = real(j_newHeight, 8)
        j_widthRatio = (j_d_newWidth / j_width)
        j_heightRatio = (j_d_newHeight / j_height)
        j_dx2 = JR_d2i(real(((real(j_newWidth, 8) - j_width)), 8))
        j_dy2 = JR_d2i(real(((real(j_newHeight, 8) - j_height)), 8))
        j_dx = (j_dx2 / 2)
        j_dy = (j_dy2 / 2)
        j_dx4 = (j_dx2 / 4)
        j_dy4 = (j_dy2 / 4)
        j_newBufferedImage => BufferedImage_jnew_3(j_newWidth, j_newHeight, BufferedImage_jstatic_TYPE_INT_ARGB_PRE())
        j_graphics => j_newBufferedImage%jm_createGraphics_0()
        call j_graphics%jm_drawImage_4(j_bufferedImage, j_dx4, j_dy4, null())
        jresult => j_newBufferedImage
        return
  end function

  recursive function ImageUtil_jm_convertToBufferedImage_1(this, j_toolkitImage) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_toolkitImage
    class(BufferedImage), pointer :: jresult
    class(BufferedImage), pointer :: j_bufferedImage
    class(Graphics2D), pointer :: j_g2d
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. present(j_toolkitImage))) then
            jresult => null()
            return
        end if
        j_bufferedImage => BufferedImage_jnew_3(j_toolkitImage%jm_getWidth_1(null()), j_toolkitImage%jm_getHeight_1(null()), BufferedImage_jstatic_TYPE_INT_ARGB())
        j_g2d => j_bufferedImage%jm_createGraphics_0()
        call j_g2d%jm_drawImage_4(j_toolkitImage, 0, 0, null())
        call j_g2d%jm_dispose_0()
        jresult => j_bufferedImage
        return
  end function

  recursive function ImageUtil_jm_getBufferedImage_1(this, j_image) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_image
    class(BufferedImage), pointer :: jresult
    class(BufferedImage), pointer :: j_bufferedImage
    class(J2SEImmutableImage), pointer :: j_j2seImage
    class(J2SEMutableImage), pointer :: j_j2seImage_t2
        continue
        if (j_image%jm_isMutable_0()) then
            j_j2seImage_t2 => J2SEMutableImage_jcast(j_image)
            j_bufferedImage => BufferedImage_jcast(j_j2seImage_t2%jm_getImage_0())
        else
            j_j2seImage => J2SEImmutableImage_jcast(j_image)
            j_bufferedImage => BufferedImage_jcast(j_j2seImage%jm_getImage_0())
        end if
        jresult => j_bufferedImage
        return
  end function

  recursive function ImageUtil_jm_toString_1(this, j_bufferedImage) result(jresult)
    class(ImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    character(len=:), allocatable :: jresult
    class(CommonLabels), pointer :: j_commonLabels
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonLabels => CommonLabels_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(' BufferedImage -')
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_bufferedImage%jm_getWidth_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_bufferedImage%jm_getHeight_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Type: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_bufferedImage%jm_getType_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ImageUtil_m

