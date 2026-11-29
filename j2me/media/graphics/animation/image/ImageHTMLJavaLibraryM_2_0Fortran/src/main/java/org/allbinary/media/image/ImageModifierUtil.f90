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
  use Graphics_m
  use Image_m
  use Anchor_m
  use BasicColor_m
  use CommonStrings_m
  use LogUtil_m
  use StringMaker_m
  use PlaynImage_m
  use ResourceCallbackStrings_m
  use Callback_m
  use Canvas_m
  use CoreImage_m
  use ImageImpl_m
  use HTMLPlaynUtil_m
  implicit none

  type, extends(JObject) :: ImageModifierUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ResourceCallbackStrings), pointer :: f_resourceCallbackStrings => null()
    class(HTMLPlaynUtil), pointer :: f_playnUtil => null()
    logical, allocatable :: f_alphaArray(:)
  contains
    procedure :: jm_setColor_4 => ImageModifierUtil_jm_setColor_4
    procedure :: jm_changeColor_4 => ImageModifierUtil_jm_changeColor_4
    procedure :: jm_setAlpha_4 => ImageModifierUtil_jm_setAlpha_4
    procedure :: jm_setAlphaF_4 => ImageModifierUtil_jm_setAlphaF_4
    procedure :: jm_setAlpha2_4 => ImageModifierUtil_jm_setAlpha2_4
    procedure :: jm_setAlpha3_2 => ImageModifierUtil_jm_setAlpha3_2
    procedure :: jm_getImageArray_1 => ImageModifierUtil_jm_getImageArray_1
    procedure :: jm_handleImage_3 => ImageModifierUtil_jm_handleImage_3
    procedure :: jm_copy_4 => ImageModifierUtil_jm_copy_4
    procedure :: jm_reset_0 => ImageModifierUtil_jm_reset_0
  end type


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

  function ImageModifierUtil_jnew_0() result(this)
    class(ImageModifierUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageModifierUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_resourceCallbackStrings => ResourceCallbackStrings_jm_getInstance_0()
    this%f_playnUtil => HTMLPlaynUtil_jm_getInstance_0()
    
  end function

  recursive function ImageModifierUtil_jm_getInstanceOrCreate_0() result(jresult)
    class(ImageModifierUtil), pointer :: jresult
        jresult => ImageModifierUtil_jnew_0()
        return
  end function

  recursive subroutine ImageModifierUtil_jm_setColor_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    class(BasicColor), target, optional :: j_basicColor
    continue
  end subroutine

  recursive subroutine ImageModifierUtil_jm_changeColor_4(this, j_unusedOriginalImage, j_image, j_imageIndex, j_basicColor)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_unusedOriginalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    class(BasicColor), target, optional :: j_basicColor
    continue
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlpha_4(this, j_originalImage, j_image, j_imageIndex, j_alpha)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    integer(4), value :: j_alpha
    real(4) :: j_alphaF
    real(4) :: j_alphaFloat
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_alphaF = real(j_alpha, 4)
        j_alphaFloat = (j_alphaF / 255.0)
        call this%jm_setAlphaF_4(j_originalImage, j_image, j_imageIndex, j_alphaFloat)
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlphaF_4(this, j_originalImage, j_image, j_imageIndex, j_alpha)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    real(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_alphaArray((j_imageIndex) + 1)) then
            this%f_alphaArray((j_imageIndex) + 1) = .false.
            call this%jm_setAlpha2_4(j_originalImage, j_image, j_imageIndex, j_alpha)
        end if
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlpha2_4(this, j_originalImage, j_image, j_imageIndex, j_alpha)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_imageIndex
    real(4), value :: j_alpha
    class(PlaynImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_canvasImage
    class(CoreImage), pointer :: j_originalPlaynImage
    class(Canvas), pointer :: j_canvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_htmlImage => PlaynImage_jcast(j_image)
        j_canvasImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
        associate (jstatic_N79042 => PlaynImage_jcast(j_originalImage))
        j_originalPlaynImage => CoreImage_jcast(jstatic_N79042%jm_getImage_0())
        end associate
        j_canvas => this%f_playnUtil%jm_getCanvas_1(j_canvasImage)
        call j_canvas%jm_clear_0()
        call j_canvas%jm_setAlpha_1(j_alpha)
        call j_canvas%jm_draw_3(j_originalPlaynImage, 0, 0)
  end subroutine

  recursive subroutine ImageModifierUtil_jm_setAlpha3_2(this, j_image, j_alpha)
    class(ImageModifierUtil), target :: this
    class(Image), target, optional :: j_image
    real(4), value :: j_alpha
    real(4) :: j_alphaF
    real(4) :: j_alphaFloat
    class(PlaynImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_canvasImage
    class(Canvas), pointer :: j_canvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_alphaF = j_alpha
        j_alphaFloat = (j_alphaF / 255.0)
        j_htmlImage => PlaynImage_jcast(j_image)
        j_canvasImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
        j_canvas => this%f_playnUtil%jm_getCanvas_1(j_canvasImage)
        call j_canvas%jm_setAlpha_1(j_alphaFloat)
  end subroutine

  recursive function ImageModifierUtil_jm_getImageArray_1(this, j_originalImageArray) result(jresult)
    class(ImageModifierUtil), target :: this
    type(JRef) :: j_originalImageArray(:)
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    type(JRef), allocatable :: j_imageArray(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = size(j_originalImageArray, 1)
        this%f_alphaArray = JR_newBoolArray(j_size)
        j_imageArray = JR_newRefArray(j_size)
        j_index = 0
        do while ((j_index < j_size))
            j_imageArray((j_index) + 1)%v => Image_jcast(j_originalImageArray((j_index) + 1)%v)
            call this%jm_handleImage_3(j_imageArray, j_index, Image_jcast(j_originalImageArray((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        jresult = j_imageArray
        return
  end function

  recursive subroutine ImageModifierUtil_jm_handleImage_3(this, j_imageArray, j_index, j_image)
    class(ImageModifierUtil), target :: this
    type(JRef) :: j_imageArray(:)
    integer(4), value :: j_index
    class(Image), target, optional :: j_image
    class(CoreImage), pointer :: j_image3
    class(Callback), pointer :: j_callback
    logical :: jsc_N81457
    logical :: jsc_N81461
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N81285 => PlaynImage_jcast(j_image))
        j_image3 => CoreImage_jcast(jstatic_N81285%jm_getImage_0())
        end associate
        if (associated(j_image3)) then
            jsc_N81461 = j_image3%jm_isReady_0()
            if (.not. jsc_N81461) then
                jsc_N81461 = ((j_image3%jm_width_0() + j_image3%jm_height_0()) <= 0)
            end if
            jsc_N81457 = jsc_N81461
            if (.not. jsc_N81457) then
                jsc_N81457 = JR_strEquals(j_image%jm_getName_0(), this%f_resourceCallbackStrings%f_FROM_DATA)
            end if
            if (jsc_N81457) then
                call this%jm_copy_4(j_imageArray, j_index, j_image, j_image3)
            else
                j_callback => ImageCopyCallback_jnew_5(this, j_imageArray, j_index, j_image, j_image3)
                call j_image3%jm_addCallback_1(j_callback)
            end if
        else
            call this%f_logUtil%jm_putF_3((this%f_resourceCallbackStrings%f_NULL // JR_boolString(j_image%jm_isMutable_0())), this, this%f_resourceCallbackStrings%f_HANDLE_IMAGE)
        end if
  end subroutine

  recursive subroutine ImageModifierUtil_jm_copy_4(this, j_imageArray, j_index, j_image, j_image3)
    class(ImageModifierUtil), target :: this
    type(JRef) :: j_imageArray(:)
    integer(4), value :: j_index
    class(Image), target, optional :: j_image
    class(CoreImage), target, optional :: j_image3
    class(Image), pointer :: j_image2
    class(Graphics), pointer :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_image2 => Image_jm_createImageWH_2(j_image3%jm_width_0(), j_image3%jm_height_0())
            j_graphics => j_image2%jm_getGraphics_0()
            call j_graphics%jm_drawImage_4(j_image, 0, 0, Anchor_jstatic_TOP_LEFT())
            j_imageArray((j_index) + 1)%v => j_image2
  end subroutine

  recursive subroutine ImageModifierUtil_jm_reset_0(this)
    class(ImageModifierUtil), target :: this
    integer(4) :: j_size
    integer(4) :: j_index
        j_size = size(this%f_alphaArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            this%f_alphaArray((j_index) + 1) = .true.
            j_index = j_index + 1
        end do
  end subroutine
end module ImageModifierUtil_m

