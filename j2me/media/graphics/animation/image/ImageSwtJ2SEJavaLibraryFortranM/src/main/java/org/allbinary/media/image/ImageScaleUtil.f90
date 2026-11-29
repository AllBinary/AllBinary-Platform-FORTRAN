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
  use Image_m
  use Features_m
  use GameFeatureFactory_m
  use ImageCache_m
  use LogUtil_m
  use CommonStrings_m
  use ImageCopyUtil_m
  implicit none

  type, extends(JObject) :: ImageScaleUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageCopyUtil), pointer :: f_imageCopyUtil => null()
    class(GameFeatureFactory), pointer :: f_gameFeatureFactory => null()
    class(Features), pointer :: f_features => null()
    character(len=:), allocatable :: f_NO_COPY
  contains
    procedure :: jm_createImage2_7 => ImageScaleUtil_jm_createImage2_7
    procedure :: jm_createImage3_8 => ImageScaleUtil_jm_createImage3_8
    procedure :: jm_scale2_8 => ImageScaleUtil_jm_scale2_8
    procedure :: jm_scale_9 => ImageScaleUtil_jm_scale_9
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
    this%f_NO_COPY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageCopyUtil => ImageCopyUtil_jm_getInstance_0()
    this%f_gameFeatureFactory => GameFeatureFactory_jm_getInstance_0()
    this%f_features => Features_jm_getInstance_0()
    this%f_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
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
    integer(4) :: j_width
    integer(4) :: j_height
    real(4) :: j_scaleX
    real(4) :: j_scaleY
    class(Image), pointer :: j_scaledImage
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
            jresult => j_originalImage
            return
        end if
        j_width = j_originalImage%jm_getWidth_0()
        j_height = j_originalImage%jm_getHeight_0()
        j_scaleX = (j_scaleNominatorX / j_scaleDenominatorX)
        j_scaleY = (j_scaleNominatorY / j_scaleDenominatorY)
        j_scaledImage => this%f_imageCopyUtil%jm_createImageWH_4(j_originalImage, JR_d2i(real(((j_scaleX * real(j_width, 4))), 8)), JR_d2i(real(((j_scaleY * real(j_height, 4))), 8)), j_mutable)
        jresult => j_scaledImage
        return
  end function

  recursive subroutine ImageScaleUtil_jm_scale2_8(this, j_originalImage, j_originalImageArray, j_ximageToShowArray, j_unused, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY)
    class(ImageScaleUtil), target :: this
    class(Image), target, optional :: j_originalImage
    type(JRef) :: j_originalImageArray(:)
    type(JRef) :: j_ximageToShowArray(:)
    integer(4), value :: j_unused
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_scale_9(j_originalImage, j_originalImageArray, j_ximageToShowArray, j_unused, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY, .true.)
  end subroutine

  recursive subroutine ImageScaleUtil_jm_scale_9(this, j_originalImage, j_originalImageArray, j_ximageToShowArray, j_unused, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY, j_mutable)
    class(ImageScaleUtil), target :: this
    class(Image), target, optional :: j_originalImage
    type(JRef) :: j_originalImageArray(:)
    type(JRef) :: j_ximageToShowArray(:)
    integer(4), value :: j_unused
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    logical, value :: j_mutable
    integer(4) :: j_width
    integer(4) :: j_height
    class(Image), pointer :: j_scaledImage
        j_width = j_originalImage%jm_getWidth_0()
        j_height = j_originalImage%jm_getHeight_0()
        j_scaledImage => this%f_imageCopyUtil%jm_createImageWH_4(j_originalImage, JR_d2i(real(((j_scaleX * real(j_width, 4))), 8)), JR_d2i(real(((j_scaleY * real(j_height, 4))), 8)), j_mutable)
        j_originalImageArray((0) + 1)%v => j_scaledImage
  end subroutine
end module ImageScaleUtil_m

