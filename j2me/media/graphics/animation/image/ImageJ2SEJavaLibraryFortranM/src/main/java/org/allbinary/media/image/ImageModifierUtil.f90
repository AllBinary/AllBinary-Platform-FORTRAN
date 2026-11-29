! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module ImageModifierUtil_m
  use JR_m
  use BufferedImage_m
  use ColorModel_m
  use WritableRaster_m
  use Image_m
  use Anchor_m
  use BasicColor_m
  use PreLogUtil_m
  use CommonStrings_m
  use ImageUtil_m
  use ImageCreationUtil_m
  use Graphics_m
  implicit none

  type, extends(JObject) :: ImageModifierUtil
    class(ImageUtil), pointer :: f_imageUtil => null()
    integer(4), allocatable :: f_colorArray(:)
  contains
    procedure :: jm_setBasicColorP_1 => ImageModifierUtil_jm_setBasicColorP_1
    procedure :: jm_setColor_4 => ImageModifierUtil_jm_setColor_4
    procedure :: jm_changeColor_4 => ImageModifierUtil_jm_changeColor_4
    procedure :: jm_setAlpha_4 => ImageModifierUtil_jm_setAlpha_4
    procedure :: jm_getImageArray_1 => ImageModifierUtil_jm_getImageArray_1
    procedure :: jm_handleImage_3 => ImageModifierUtil_jm_handleImage_3
    procedure :: jm_reset_0 => ImageModifierUtil_jm_reset_0
  end type

  class(ImageModifierUtil), pointer, save :: ImageModifierUtil_jcell_instance => null()
  logical, save :: ImageModifierUtil_jset_instance = .false.

contains

  function ImageModifierUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageModifierUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageModifierUtil)
      jresult => object
    end select
  end function

  function ImageModifierUtil_jstatic_instance() result(jresult)
    class(ImageModifierUtil), pointer :: jresult
    if (.not. ImageModifierUtil_jset_instance) then
      ImageModifierUtil_jset_instance = .true.
      ImageModifierUtil_jcell_instance => ImageModifierUtil_jnew_0()
    end if
    jresult => ImageModifierUtil_jcell_instance
  end function

  subroutine ImageModifierUtil_jsetstatic_instance(jvalue)
    class(ImageModifierUtil), target, optional :: jvalue
    ImageModifierUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageModifierUtil_jcell_instance => jvalue
    else
      ImageModifierUtil_jcell_instance => null()
    end if
  end subroutine

  function ImageModifierUtil_jnew_0() result(this)
    class(ImageModifierUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageModifierUtil'
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
    this%f_colorArray = JR_newIntArray(1)
  end function

  recursive function ImageModifierUtil_jm_getInstanceOrCreate_0() result(jresult)
    class(ImageModifierUtil), pointer :: jresult
        jresult => ImageModifierUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImageModifierUtil_jm_setBasicColorP_1(this, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(BasicColor), target, optional :: j_basicColor
    continue
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setColor_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    class(BasicColor), target, optional :: j_basicColor
    class(BufferedImage), pointer :: j_newBufferedImage
    integer(4) :: j_r
    integer(4) :: j_g
    integer(4) :: j_b
    integer(4) :: j_width
    integer(4) :: j_height
    class(ColorModel), pointer :: j_colorModel
    class(JObject), pointer :: j_dataElements
    integer(4) :: j_ax
    integer(4) :: j_rx
    integer(4) :: j_gx
    integer(4) :: j_bx
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newBufferedImage => this%f_imageUtil%jm_getBufferedImage_1(j_image)
        j_r = j_basicColor%f_red
        j_g = j_basicColor%f_green
        j_b = j_basicColor%f_blue
        j_width = j_image%jm_getWidth_0()
        j_height = j_image%jm_getHeight_0()
        continue
        continue
        continue
        continue
        continue
        continue
        j_index = 0
        do while ((j_index < j_width))
            j_index2 = 0
            do while ((j_index2 < j_height))
                j_colorModel => j_newBufferedImage%jm_getColorModel_0()
                jtemp1 => j_newBufferedImage%jm_getRaster_0()
                j_dataElements => jtemp1%jm_getDataElements_3(j_index, j_index2, null())
                j_ax = j_colorModel%jm_getAlpha_1(j_dataElements)
                j_rx = j_colorModel%jm_getRed_1(j_dataElements)
                j_gx = j_colorModel%jm_getGreen_1(j_dataElements)
                j_bx = j_colorModel%jm_getBlue_1(j_dataElements)
                if ((((j_rx /= 0) .or. (j_gx /= 0)) .or. (j_bx /= 0))) then
                    call j_newBufferedImage%jm_setRGB_3(j_index, j_index2, ior(ior(ior((shiftl(j_ax, iand(24, 31))), (shiftl(j_r, iand(16, 31)))), (shiftl(j_g, iand(8, 31)))), j_b))
                end if
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine ImageModifierUtil_jm_changeColor_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    class(BasicColor), target, optional :: j_basicColor
    class(BufferedImage), pointer :: j_newBufferedImage
    real(4) :: j_MAX
    real(4) :: j_r
    real(4) :: j_g
    real(4) :: j_b
    integer(4) :: j_width
    integer(4) :: j_height
    class(ColorModel), pointer :: j_colorModel
    class(JObject), pointer :: j_dataElements
    integer(4) :: j_ax
    integer(4) :: j_rx
    integer(4) :: j_gx
    integer(4) :: j_bx
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newBufferedImage => this%f_imageUtil%jm_getBufferedImage_1(j_image)
        j_MAX = 255.0
        j_r = ((real(j_basicColor%f_red, 4)) / j_MAX)
        j_g = ((real(j_basicColor%f_green, 4)) / j_MAX)
        j_b = ((real(j_basicColor%f_blue, 4)) / j_MAX)
        j_width = j_image%jm_getWidth_0()
        j_height = j_image%jm_getHeight_0()
        continue
        continue
        continue
        continue
        continue
        continue
        j_index = 0
        do while ((j_index < j_width))
            j_index2 = 0
            do while ((j_index2 < j_height))
                j_colorModel => j_newBufferedImage%jm_getColorModel_0()
                jtemp2 => j_newBufferedImage%jm_getRaster_0()
                j_dataElements => jtemp2%jm_getDataElements_3(j_index, j_index2, null())
                j_ax = j_colorModel%jm_getAlpha_1(j_dataElements)
                j_rx = j_colorModel%jm_getRed_1(j_dataElements)
                j_gx = j_colorModel%jm_getGreen_1(j_dataElements)
                j_bx = j_colorModel%jm_getBlue_1(j_dataElements)
                j_rx = JR_d2i(real((j_rx * j_r), 8))
                j_gx = JR_d2i(real((j_gx * j_g), 8))
                j_bx = JR_d2i(real((j_bx * j_b), 8))
                call j_newBufferedImage%jm_setRGB_3(j_index, j_index2, ior(ior(ior((shiftl(j_ax, iand(24, 31))), (shiftl(j_rx, iand(16, 31)))), (shiftl(j_gx, iand(8, 31)))), j_bx))
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlpha_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_alphaInt)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    integer(4), value :: j_alphaInt
    integer(4) :: j_alpha
    class(BufferedImage), pointer :: j_newBufferedImage
    integer(4) :: j_width
    integer(4) :: j_height
    class(WritableRaster), pointer :: j_raster
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_alpha = JR_i8(j_alphaInt)
        j_newBufferedImage => this%f_imageUtil%jm_getBufferedImage_1(j_image)
        j_width = j_image%jm_getWidth_0()
        j_height = j_image%jm_getHeight_0()
        j_raster => j_newBufferedImage%jm_getAlphaRaster_0()
        j_index = 0
        do while ((j_index < j_width))
            j_index2 = 0
            do while ((j_index2 < j_height))
                call j_raster%jm_getPixel_3(j_index, j_index2, this%f_colorArray)
                this%f_colorArray((0) + 1) = iand(j_alpha, this%f_colorArray((0) + 1))
                call j_raster%jm_setPixel_3(j_index, j_index2, this%f_colorArray)
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
  end subroutine

  recursive function ImageModifierUtil_jm_getImageArray_1(this, j_originalImageArray) result(jresult)
    class(ImageModifierUtil), target :: this
    type(JRef) :: j_originalImageArray(:)
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_newImageArray(:)
    integer(4) :: j_size
    class(Image), pointer :: j_originalImage
    class(Image), pointer :: j_image
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(ImageCreationUtil), pointer :: jtemp3
    class(Graphics), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_newImageArray = JR_newRefArray(size(j_originalImageArray, 1))
            j_size = size(j_newImageArray, 1)
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_originalImage => Image_jcast(j_originalImageArray((j_index) + 1)%v)
                jtemp3 => ImageCreationUtil_jm_getInstance_0()
                j_image => jtemp3%jm_createImageWH_2(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
                jtemp4 => j_image%jm_getGraphics_0()
                call jtemp4%jm_drawImage_4(j_originalImage, 0, 0, Anchor_jstatic_TOP_LEFT())
                j_newImageArray((j_index) + 1)%v => j_image
                j_index = j_index + 1
            end do
            jresult = j_newImageArray
            return
  end function

  recursive subroutine ImageModifierUtil_jm_handleImage_3(this, j_imageArray, j_index, j_image)
    class(ImageModifierUtil), target :: this
    type(JRef) :: j_imageArray(:)
    integer(4), value :: j_index
    class(Image), target, optional :: j_image
    continue
  end subroutine

  recursive subroutine ImageModifierUtil_jm_reset_0(this)
    class(ImageModifierUtil), target :: this
    continue
  end subroutine
end module ImageModifierUtil_m

