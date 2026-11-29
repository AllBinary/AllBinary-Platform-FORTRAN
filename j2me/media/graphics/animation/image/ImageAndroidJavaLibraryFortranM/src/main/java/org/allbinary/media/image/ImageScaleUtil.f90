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
module ImageScaleUtil_m
  use JR_m
  use Bitmap_m
  use Canvas_m
  use Matrix_m
  use Image_m
  use NullImage_m
  use Anchor_m
  use ImageCache_m
  use LogUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AndroidImageInterface_m
  use Float_m
  use Graphics_m
  implicit none

  type, extends(JObject) :: ImageScaleUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(4) :: f_anchor = 0
    class(BasicArrayList), pointer :: f_imageBasicArrayList => null()
    class(BasicArrayList), pointer :: f_scaledImageBasicArrayList => null()
    class(BasicArrayList), pointer :: f_scaleXBasicArrayList => null()
    class(BasicArrayList), pointer :: f_scaleYBasicArrayList => null()
  contains
    procedure :: jm_createImage2_7 => ImageScaleUtil_jm_createImage2_7
    procedure :: jm_createImage3_8 => ImageScaleUtil_jm_createImage3_8
    procedure :: jm_createImage_5 => ImageScaleUtil_jm_createImage_5
    procedure :: jm_getScaledImage_7 => ImageScaleUtil_jm_getScaledImage_7
    procedure :: jm_scale_4 => ImageScaleUtil_jm_scale_4
  end type

  class(ImageScaleUtil), pointer, save :: ImageScaleUtil_jcell_instance => null()
  logical, save :: ImageScaleUtil_jset_instance = .false.

contains

  function ImageScaleUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageScaleUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageScaleUtil)
      jresult => object
    end select
  end function

  function ImageScaleUtil_jstatic_instance() result(jresult)
    class(ImageScaleUtil), pointer :: jresult
    if (.not. ImageScaleUtil_jset_instance) then
      ImageScaleUtil_jset_instance = .true.
      ImageScaleUtil_jcell_instance => ImageScaleUtil_jnew_0()
    end if
    jresult => ImageScaleUtil_jcell_instance
  end function

  subroutine ImageScaleUtil_jsetstatic_instance(jvalue)
    class(ImageScaleUtil), target, optional :: jvalue
    ImageScaleUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageScaleUtil_jcell_instance => jvalue
    else
      ImageScaleUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageScaleUtil_jnew_0() result(this)
    class(ImageScaleUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageScaleUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_anchor = Anchor_jstatic_TOP_LEFT()
    this%f_imageBasicArrayList => BasicArrayListD_jnew_0()
    this%f_scaledImageBasicArrayList => BasicArrayListD_jnew_0()
    this%f_scaleXBasicArrayList => BasicArrayListD_jnew_0()
    this%f_scaleYBasicArrayList => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function ImageScaleUtil_jm_getInstance_0() result(jresult)
    class(ImageScaleUtil), pointer :: jresult
        jresult => ImageScaleUtil_jstatic_instance()
        return
  end function

  recursive function ImageScaleUtil_jm_createImage2_7(this, j_imageCache, j_originalImage, j_scaleNominatorX, j_scaleDenominatorX, j_scaleNominatorY, j_scaleDenominatorY, j_cached) result(jresult)
    class(ImageScaleUtil), target :: this
    class(ImageCache), target, optional :: j_imageCache
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_scaleNominatorX
    real(4), value :: j_scaleDenominatorX
    real(4), value :: j_scaleNominatorY
    real(4), value :: j_scaleDenominatorY
    logical, value :: j_cached
    class(Image), pointer :: jresult
        jresult => this%jm_createImage3_8(j_imageCache, j_originalImage, j_scaleNominatorX, j_scaleDenominatorX, j_scaleNominatorY, j_scaleDenominatorY, j_cached, .true.)
        return
  end function

  recursive function ImageScaleUtil_jm_createImage3_8(this, j_imageCache, j_originalImage, j_scaleNominatorX, j_scaleDenominatorX, j_scaleNominatorY, j_scaleDenominatorY, j_cached, j_mutable) result(jresult)
    class(ImageScaleUtil), target :: this
    class(ImageCache), target, optional :: j_imageCache
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_scaleNominatorX
    real(4), value :: j_scaleDenominatorX
    real(4), value :: j_scaleNominatorY
    real(4), value :: j_scaleDenominatorY
    logical, value :: j_cached
    logical, value :: j_mutable
    class(Image), pointer :: jresult
    real(4) :: j_scaleX
    real(4) :: j_scaleY
        j_scaleX = (j_scaleNominatorX / j_scaleDenominatorX)
        j_scaleY = (j_scaleNominatorY / j_scaleDenominatorY)
        jresult => this%jm_createImage_5(j_imageCache, j_originalImage, j_scaleX, j_scaleY, j_cached)
        return
  end function

  recursive function ImageScaleUtil_jm_createImage_5(this, j_imageCache, j_originalImage, j_scaleX, j_scaleY, j_cached) result(jresult)
    class(ImageScaleUtil), target :: this
    class(ImageCache), target, optional :: j_imageCache
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    logical, value :: j_cached
    class(Image), pointer :: jresult
    class(AndroidImageInterface), pointer :: j_originalAndroidImage
    class(Bitmap), pointer :: j_originalBitmap
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4) :: j_index
    logical :: j_alreadyAvailable
    real(4) :: j_scaleX2Float
    real(4) :: j_scaleX2
    real(4) :: j_scaleY2Float
    real(4) :: j_scaleY2
    class(Image), pointer :: j_scaledImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalAndroidImage => AndroidImageInterface_jcast(j_originalImage)
        j_originalBitmap => j_originalAndroidImage%jm_getBitmap_0()
        j_width = JR_d2i(real(((real(j_originalBitmap%jm_getWidth_0(), 4) * j_scaleX)), 8))
        j_height = JR_d2i(real(((real(j_originalBitmap%jm_getHeight_0(), 4) * j_scaleY)), 8))
        j_index = this%f_imageBasicArrayList%jm_indexOf_1(j_originalImage)
        j_alreadyAvailable = .false.
        if ((j_index >= 0)) then
            j_scaleX2Float = this%f_scaleXBasicArrayList%jm_get_1(j_index)
            j_scaleX2 = real(j_scaleX2Float, 4)
            j_scaleY2Float = this%f_scaleYBasicArrayList%jm_get_1(j_index)
            j_scaleY2 = real(j_scaleY2Float, 4)
            if (((j_scaleX2 == j_scaleX) .and. (j_scaleY2 == j_scaleY))) then
                j_alreadyAvailable = .true.
            end if
        end if
        if (j_alreadyAvailable) then
            jresult => Image_jcast(this%f_scaledImageBasicArrayList%jm_get_1(j_index))
            return
        else
            j_scaledImage => this%jm_getScaledImage_7(j_imageCache, j_originalImage, j_scaleX, j_scaleY, j_width, j_height, j_cached)
            jdiscardBoolean = this%f_imageBasicArrayList%jm_add_1(j_originalImage)
            jdiscardBoolean = this%f_scaledImageBasicArrayList%jm_add_1(j_scaledImage)
            jdiscardBoolean = this%f_scaleXBasicArrayList%jm_add_1(j_scaleX)
            jdiscardBoolean = this%f_scaleYBasicArrayList%jm_add_1(j_scaleY)
            jresult => j_scaledImage
            return
        end if
  end function

  recursive function ImageScaleUtil_jm_getScaledImage_7(this, j_imageCache, j_originalImage, j_scaleX, j_scaleY, j_width, j_height, j_cached) result(jresult)
    class(ImageScaleUtil), target :: this
    class(ImageCache), target, optional :: j_imageCache
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    integer(4), value :: j_width
    integer(4), value :: j_height
    logical, value :: j_cached
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(Matrix), pointer :: j_matrix
    character(len=:), allocatable :: jtemp1
    class(Graphics), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_image => NullImage_jstatic_NULL_IMAGE()
        if (j_cached) then
            jtemp1 = JR_className(this)
            j_image => j_imageCache%jm_get_3(jtemp1, j_width, j_height)
        else
            j_image => j_imageCache%jm_get_3(this%f_commonStrings%f_CREATE_IMAGE, j_width, j_height)
        end if
        if (j_image%jm_isMutable_0()) then
            j_matrix => Matrix_jnew_0()
            call this%jm_scale_4(j_image, j_matrix, j_scaleX, j_scaleY)
            jtemp2 => j_image%jm_getGraphics_0()
            call jtemp2%jm_drawImage_4(j_originalImage, 0, 0, this%f_anchor)
            jresult => j_image
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine ImageScaleUtil_jm_scale_4(this, j_image, j_matrix, j_scaleX, j_scaleY)
    class(ImageScaleUtil), target :: this
    class(Image), target, optional :: j_image
    class(Matrix), target, optional :: j_matrix
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    class(Canvas), pointer :: j_canvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_matrix%jm_setScale_2(j_scaleX, j_scaleY)
        associate (jstatic_N81760 => AndroidImageInterface_jcast(j_image))
        j_canvas => jstatic_N81760%jm_getCanvas_0()
        end associate
        jdiscardString = j_canvas%jm_concat_1(j_matrix)
  end subroutine
end module ImageScaleUtil_m

