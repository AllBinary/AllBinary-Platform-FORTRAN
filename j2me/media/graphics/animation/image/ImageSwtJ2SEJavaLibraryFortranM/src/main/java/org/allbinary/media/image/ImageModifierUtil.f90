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
  use Image_m
  use Features_m
  use BasicColor_m
  use OpenGLFeatureFactory_m
  use ModifierOpenGLESImageProcessor_m
  use OpenGLESImage_m
  use LogUtil_m
  use CommonStrings_m
  use PreLogUtil_m
  use ImageData_m
  use SwtImmutableImage_m
  use SwtMutableImage_m
  use ImageCopyUtil_m
  use SwtOpenGLESImageBridge_m
  implicit none

  type, extends(JObject) :: ImageModifierUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(ImageCopyUtil), pointer :: f_imageCopyUtil => null()
    class(Features), pointer :: f_features => null()
  contains
    procedure :: jm_setBasicColorP_1 => ImageModifierUtil_jm_setBasicColorP_1
    procedure :: jm_setColor_4 => ImageModifierUtil_jm_setColor_4
    procedure :: jm_changeColor_4 => ImageModifierUtil_jm_changeColor_4
    procedure :: jm_setAlpha_4 => ImageModifierUtil_jm_setAlpha_4
    procedure :: jm_setAlphaSWT_2 => ImageModifierUtil_jm_setAlphaSWT_2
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
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_imageCopyUtil => ImageCopyUtil_jm_getInstance_0()
    this%f_features => Features_jm_getInstance_0()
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
    class(Image), pointer :: j_newBufferedImage
    class(SwtImmutableImage), pointer :: j_swtImage
    class(SwtMutableImage), pointer :: j_swtImage_t2
    integer(4) :: j_r
    integer(4) :: j_g
    integer(4) :: j_b
    integer(4) :: j_width
    integer(4) :: j_height
    class(ImageData), pointer :: j_imageData
    integer(4) :: j_rx
    integer(4) :: j_gx
    integer(4) :: j_bx
    integer(4) :: j_index3
    integer(4) :: j_index2
    integer(4) :: j_index
        continue
        if (j_image%jm_isMutable_0()) then
            j_swtImage_t2 => SwtMutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage_t2%jm_getImage_0())
        else
            j_swtImage => SwtImmutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage%jm_getImage_0())
        end if
        j_r = j_basicColor%f_red
        j_g = j_basicColor%f_green
        j_b = j_basicColor%f_blue
        j_width = j_image%jm_getWidth_0()
        j_height = j_image%jm_getHeight_0()
        j_imageData => j_newBufferedImage%jm_getImageData_0()
        if ((j_imageData%f_depth == 24)) then
            continue
            continue
            continue
            continue
            j_index = 0
            do while ((j_index < j_width))
                j_index2 = 0
                do while ((j_index2 < j_height))
                    j_index3 = (((j_index2 * j_imageData%f_bytesPerLine)) + ((j_index * 4)))
                    j_rx = shiftl((iand(j_imageData%f_data((j_index3) + 1), int(z'FF', 4))), iand(16, 31))
                    j_gx = shiftl((iand(j_imageData%f_data(((j_index3 + 1)) + 1), int(z'FF', 4))), iand(8, 31))
                    j_bx = (iand(j_imageData%f_data(((j_index3 + 2)) + 1), int(z'FF', 4)))
                    if ((((j_rx /= 0) .or. (j_gx /= 0)) .or. (j_bx /= 0))) then
                        j_imageData%f_data((j_index3) + 1) = JR_i8(j_r)
                        j_imageData%f_data(((j_index3 + 1)) + 1) = JR_i8(j_g)
                        j_imageData%f_data(((j_index3 + 2)) + 1) = JR_i8(j_b)
                    end if
                    j_index2 = j_index2 + 1
                end do
                j_index = j_index + 1
            end do
        end if
  end subroutine

  recursive subroutine ImageModifierUtil_jm_changeColor_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    class(BasicColor), target, optional :: j_basicColor
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(Image), pointer :: j_newBufferedImage
    class(SwtImmutableImage), pointer :: j_swtImage
    class(SwtMutableImage), pointer :: j_swtImage_t2
    real(4) :: j_MAX
    real(4) :: j_r
    real(4) :: j_g
    real(4) :: j_b
    integer(4) :: j_rx
    integer(4) :: j_gx
    integer(4) :: j_bx
    class(ImageData), pointer :: j_imageData
    integer(4) :: j_size
    integer(4) :: j_index
    class(OpenGLFeatureFactory), pointer :: jtemp1
        jtemp1 => OpenGLFeatureFactory_jm_getInstance_0()
        if (this%f_features%jm_isFeature_1(jtemp1%f_OPENGL)) then
            if ((j_image%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_image)
                j_openGLESImage%f_imageProcessor => ModifierOpenGLESImageProcessor_jm_getInstance_0()
                j_openGLESImage%f_openGLESImageProperties%f_redf = j_basicColor%jm_getRedComponent_0()
                j_openGLESImage%f_openGLESImageProperties%f_greenf = j_basicColor%jm_getGreenComponent_0()
                j_openGLESImage%f_openGLESImageProperties%f_bluef = j_basicColor%jm_getBlueComponent_0()
                return
            end if
        end if
        continue
        if (j_image%jm_isMutable_0()) then
            j_swtImage_t2 => SwtMutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage_t2%jm_getImage_0())
        else
            j_swtImage => SwtImmutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage%jm_getImage_0())
        end if
        j_MAX = 255.0
        j_r = ((real(j_basicColor%f_red, 4)) / j_MAX)
        j_g = ((real(j_basicColor%f_green, 4)) / j_MAX)
        j_b = ((real(j_basicColor%f_blue, 4)) / j_MAX)
        continue
        continue
        continue
        j_imageData => j_newBufferedImage%jm_getImageData_0()
        if ((j_imageData%f_depth == 24)) then
            j_size = size(j_imageData%f_data, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_rx = shiftl((iand(j_imageData%f_data((j_index) + 1), int(z'FF', 4))), iand(16, 31))
                j_gx = shiftl((iand(j_imageData%f_data(((j_index + 1)) + 1), int(z'FF', 4))), iand(8, 31))
                j_bx = (iand(j_imageData%f_data(((j_index + 2)) + 1), int(z'FF', 4)))
                j_rx = JR_d2i(real((j_rx * j_r), 8))
                j_gx = JR_d2i(real((j_gx * j_g), 8))
                j_bx = JR_d2i(real((j_bx * j_b), 8))
                j_imageData%f_data((j_index) + 1) = JR_i8(j_rx)
                j_imageData%f_data(((j_index + 1)) + 1) = JR_i8(j_gx)
                j_imageData%f_data(((j_index + 2)) + 1) = JR_i8(j_bx)
                j_index = (j_index + 4)
            end do
        end if
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlpha_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_alphaInt)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    integer(4), value :: j_alphaInt
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(OpenGLFeatureFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => OpenGLFeatureFactory_jm_getInstance_0()
        if (this%f_features%jm_isFeature_1(jtemp2%f_OPENGL)) then
            if ((j_image%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_image)
                j_openGLESImage%f_imageProcessor => ModifierOpenGLESImageProcessor_jm_getInstance_0()
                j_openGLESImage%f_openGLESImageProperties%f_alphaf = ((real(j_alphaInt, 4)) / 255.0)
                return
            end if
        end if
        call this%jm_setAlphaSWT_2(j_image, j_alphaInt)
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlphaSWT_2(this, j_image, j_alphaInt)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_image
    integer(4), value :: j_alphaInt
    integer(4) :: j_alpha
    class(Image), pointer :: j_newBufferedImage
    class(SwtImmutableImage), pointer :: j_swtImage
    class(SwtMutableImage), pointer :: j_swtImage_t2
    class(JObject), pointer :: jtemp3
        j_alpha = JR_i8(j_alphaInt)
        continue
        if (j_image%jm_isMutable_0()) then
            j_swtImage_t2 => SwtMutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage_t2%jm_getImage_0())
        else
            j_swtImage => SwtImmutableImage_jcast(j_image)
            j_newBufferedImage => Image_jcast(j_swtImage%jm_getImage_0())
        end if
        jtemp3 => j_newBufferedImage%jm_getImageData_0()
        jtemp3%f_alpha = j_alpha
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
                j_image => this%f_imageCopyUtil%jm_createImage_1(j_originalImage)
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

