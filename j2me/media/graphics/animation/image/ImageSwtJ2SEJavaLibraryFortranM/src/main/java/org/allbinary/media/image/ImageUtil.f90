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
  use SWT_m
  use Canvas_m
  use Composite_m
  use GC_m
  use ImageData_m
  use LogUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use StringMaker_m
  use CommonLabels_m
  use PaintEvent_m
  use PaintListener_m
  use Transform_m
  use SwtDisplay_m
  use BareMain_m
  use Image_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: ImageUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    character(len=:), allocatable :: f_IIOIMAGE_POOL_NAME
    character(len=:), allocatable :: f_CREATE_BUFFERED_IMAGE
  contains
    procedure :: jm_create_2 => ImageUtil_jm_create_2
    procedure :: jm_createBufferedImage_3 => ImageUtil_jm_createBufferedImage_3
    procedure :: jm_createBufferedImage2_3 => ImageUtil_jm_createBufferedImage2_3
    procedure :: jm_createBufferedImage3_4 => ImageUtil_jm_createBufferedImage3_4
    procedure :: jm_createBufferedImage4_3 => ImageUtil_jm_createBufferedImage4_3
    procedure :: jm_createBufferedImage5_4 => ImageUtil_jm_createBufferedImage5_4
    procedure :: jm_createBufferedImage6_5 => ImageUtil_jm_createBufferedImage6_5
    procedure :: jm_drawTransformedImage_6 => ImageUtil_jm_drawTransformedImage_6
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageUtil'
    this%f_IIOIMAGE_POOL_NAME = ''
    this%f_CREATE_BUFFERED_IMAGE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME'
    this%f_CREATE_BUFFERED_IMAGE = 'createBufferedImage'
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function ImageUtil_jm_getInstance_0() result(jresult)
    class(ImageUtil), pointer :: jresult
        jresult => ImageUtil_jstatic_instance()
        return
  end function

  recursive function ImageUtil_jm_create_2(this, j_width, j_height) result(jresult)
    class(ImageUtil), target :: this
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
    class(SwtDisplay), pointer :: j_display
        associate (jstaticref1 => BareMain_jstatic_shell())
        j_display => jstaticref1%jm_getDisplay_0()
        end associate
        jresult => Image_jnew_3(j_display, j_width, j_height)
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage_3(this, j_bufferedImageArray, j_percent, j_scale) result(jresult)
    class(ImageUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_percent
    logical, value :: j_scale
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    type(JRef), allocatable :: j_scaledBufferedImageArray(:)
    class(Image), pointer :: j_bufferedImage
    class(ImageData), pointer :: j_imageData
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    integer(4) :: j_index
        j_size = size(j_bufferedImageArray, 1)
        j_scaledBufferedImageArray = JR_newRefArray(j_size)
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => Image_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_imageData => j_bufferedImage%jm_getImageData_0()
            j_newWidth = (((j_imageData%f_width * j_percent) / 100))
            j_newHeight = (((j_imageData%f_height * j_percent) / 100))
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage5_4(j_bufferedImage, j_newWidth, j_newHeight, j_scale)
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
    class(Image), pointer :: j_bufferedImage
    class(ImageData), pointer :: j_imageData
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    integer(4) :: j_index
        j_size = size(j_bufferedImageArray, 1)
        j_scaledBufferedImageArray = JR_newRefArray(j_size)
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => Image_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_imageData => j_bufferedImage%jm_getImageData_0()
            j_newWidth = JR_d2i(real(((real(j_imageData%f_width, 4) * j_percent)), 8))
            j_newHeight = JR_d2i(real(((real(j_imageData%f_height, 4) * j_percent)), 8))
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage5_4(j_bufferedImage, j_newWidth, j_newHeight, j_scale)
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
            j_scaledBufferedImageArray((j_index) + 1)%v => this%jm_createBufferedImage5_4(Image_jcast(j_bufferedImageArray((j_index) + 1)%v), j_width, j_height, j_scale)
            j_index = j_index + 1
        end do
        jresult = j_scaledBufferedImageArray
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage4_3(this, j_bufferedImage, j_newWidth, j_newHeight) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    class(Image), pointer :: jresult
        jresult => this%jm_createBufferedImage5_4(j_bufferedImage, j_newWidth, j_newHeight, .true.)
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage5_4(this, j_bufferedImage, j_newWidth, j_newHeight, j_scale) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    logical, value :: j_scale
    class(Image), pointer :: jresult
        jresult => this%jm_createBufferedImage6_5(j_bufferedImage, j_newWidth, j_newHeight, j_scale, .false.)
        return
  end function

  recursive function ImageUtil_jm_createBufferedImage6_5(this, j_bufferedImage, j_newWidth, j_newHeight, j_scale, j_allowTranslate) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    logical, value :: j_scale
    logical, value :: j_allowTranslate
    class(Image), pointer :: jresult
    class(ImageData), pointer :: j_imageData
    real(4) :: j_width
    real(4) :: j_height
    real(4) :: j_d_newWidth
    real(4) :: j_d_newHeight
    real(4) :: j_widthRatio
    real(4) :: j_heightRatio
    real(4) :: j_ratioX
    real(4) :: j_ratioY
    real(4) :: j_dx
    real(4) :: j_dy
    class(Image), pointer :: j_newBufferedImage
    class(GC), pointer :: j_gc
    class(Transform), pointer :: j_affineTransform
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(Rectangle), pointer :: jtemp18
    class(Rectangle), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageData => j_bufferedImage%jm_getImageData_0()
        j_width = real(j_imageData%f_width, 4)
        j_height = real(j_imageData%f_height, 4)
        j_d_newWidth = real(j_newWidth, 4)
        j_d_newHeight = real(j_newHeight, 4)
        j_widthRatio = (j_d_newWidth / j_width)
        j_heightRatio = (j_d_newHeight / j_height)
        j_ratioX = 1.0
        j_ratioY = 1.0
        if (j_scale) then
            j_ratioX = j_widthRatio
            j_ratioY = j_heightRatio
        end if
        jtemp12 => StringMaker_jnew_0()
        jtemp11 => jtemp12%jm_appendfloat_1(j_width)
        jtemp10 => jtemp11%jm_append_1(this%f_commonSeps%f_FORWARD_SLASH)
        jtemp9 => jtemp10%jm_appendfloat_1(j_height)
        jtemp8 => jtemp9%jm_append_1(this%f_commonSeps%f_COLON)
        jtemp7 => jtemp8%jm_appendint_1(j_newWidth)
        jtemp6 => jtemp7%jm_append_1(this%f_commonSeps%f_FORWARD_SLASH)
        jtemp5 => jtemp6%jm_appendint_1(j_newHeight)
        jtemp4 => jtemp5%jm_append_1(this%f_commonSeps%f_COLON)
        jtemp3 => jtemp4%jm_appendfloat_1(j_widthRatio)
        jtemp2 => jtemp3%jm_append_1(this%f_commonSeps%f_FORWARD_SLASH)
        jtemp1 => jtemp2%jm_appendfloat_1(j_heightRatio)
        call this%f_logUtil%jm_putF_3(jtemp1%jm_toString_0(), this, this%f_CREATE_BUFFERED_IMAGE)
        j_dx = 0.0
        j_dy = 0.0
        if (((.not. j_scale) .and. j_allowTranslate)) then
            j_dx = (((real(j_newWidth, 4) - j_width)) / 2.0)
            j_dy = (((real(j_newHeight, 4) - j_height)) / 2.0)
            jtemp17 => StringMaker_jnew_0()
            jtemp16 => jtemp17%jm_append_1('Translate dx: ')
            jtemp15 => jtemp16%jm_appendfloat_1(j_dx)
            jtemp14 => jtemp15%jm_append_1(' dy: ')
            jtemp13 => jtemp14%jm_appendfloat_1(j_dy)
            call this%f_logUtil%jm_putF_3(jtemp13%jm_toString_0(), this, this%f_CREATE_BUFFERED_IMAGE)
        end if
        associate (jstaticref2 => BareMain_jstatic_shell())
        j_newBufferedImage => Image_jnew_3(jstaticref2%jm_getDisplay_0(), j_newWidth, j_newHeight)
        end associate
        j_gc => GC_jnew_1(Image_jas_Drawable_jnew(j_newBufferedImage))
        j_affineTransform => Transform_jnew_1(j_gc%jm_getDevice_0())
        call j_affineTransform%jm_scale_2(j_ratioX, j_ratioY)
        call j_affineTransform%jm_translate_2(j_dx, j_dy)
        call j_gc%jm_setTransform_1(j_affineTransform)
        call j_gc%jm_setAntialias_1(SWT_jstatic_ON())
        call j_gc%jm_setInterpolation_1(SWT_jstatic_HIGH())
        jtemp18 => j_bufferedImage%jm_getBounds_0()
        jtemp19 => j_bufferedImage%jm_getBounds_0()
        call j_gc%jm_drawImage_9(j_bufferedImage, 0, 0, jtemp18%f_width, jtemp19%f_height, 0, 0, j_newWidth, j_newHeight)
        call j_gc%jm_dispose_0()
        jresult => j_newBufferedImage
        return
  end function

  recursive function ImageUtil_jm_drawTransformedImage_6(this, j_image, j_parent, j_dx, j_dy, j_width, j_height) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_image
    class(Composite), target, optional :: j_parent
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Canvas), pointer :: jresult
    class(Canvas), pointer :: j_imageCanvas
    class(GC), pointer :: j_gc
    class(Transform), pointer :: j_affineTransform
    class(Rectangle), pointer :: jtemp20
    class(Rectangle), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageCanvas => Canvas_jnew_2(j_parent, SWT_jstatic_NONE())
        call j_imageCanvas%jm_addPaintListener_1(PaintListener_jnew_0())
        jresult => j_imageCanvas
        return
  end function

  recursive function ImageUtil_jm_toString_1(this, j_bufferedImage) result(jresult)
    class(ImageUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    character(len=:), allocatable :: jresult
    class(CommonLabels), pointer :: j_commonLabels
    class(StringMaker), pointer :: j_stringBuffer
    class(ImageData), pointer :: j_imageData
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
        j_imageData => j_bufferedImage%jm_getImageData_0()
        jdiscardRef => j_stringBuffer%jm_append_1(' org.eclipse.swt.graphics.Image: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_imageData%f_width)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_imageData%f_height)
        jdiscardRef => j_stringBuffer%jm_append_1(' Type: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_imageData%f_type)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ImageUtil_m

