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
  use Graphics2D_m
  use AffineTransform_m
  use BufferedImage_m
  use Image_m
  use ImageCache_m
  use ImageUtil_m
  use ImageJ2SEUtil_m
  use ImageCreationUtil_m
  implicit none

  type, extends(JObject) :: ImageScaleUtil
    class(ImageUtil), pointer :: f_imageUtil => null()
    class(ImageJ2SEUtil), pointer :: f_imageJ2SEUtil => null()
    class(ImageCreationUtil), pointer :: f_imageCreationUtil => null()
  contains
    procedure :: jm_createImage2_7 => ImageScaleUtil_jm_createImage2_7
    procedure :: jm_createImage3_8 => ImageScaleUtil_jm_createImage3_8
    procedure :: jm_scale2_8 => ImageScaleUtil_jm_scale2_8
    procedure :: jm_scale_5 => ImageScaleUtil_jm_scale_5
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
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
    this%f_imageJ2SEUtil => ImageJ2SEUtil_jm_getInstance_0()
    this%f_imageCreationUtil => ImageCreationUtil_jm_getInstance_0()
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
    class(Image), pointer :: j_image
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_width = j_originalImage%jm_getWidth_0()
        j_height = j_originalImage%jm_getHeight_0()
        j_scaleX = (j_scaleNominatorX / j_scaleDenominatorX)
        j_scaleY = (j_scaleNominatorY / j_scaleDenominatorY)
        continue
        if (j_cached) then
            jtemp1 = JR_className(this)
            j_image => j_imageCache%jm_get_3(jtemp1, JR_d2i(real(((real(j_width, 4) * j_scaleX)), 8)), JR_d2i(real(((real(j_height, 4) * j_scaleY)), 8)))
        else
            j_image => j_imageCache%jm_get_3('createImage', JR_d2i(real(((real(j_width, 4) * j_scaleX)), 8)), JR_d2i(real(((real(j_height, 4) * j_scaleY)), 8)))
        end if
        call this%jm_scale_5(j_originalImage, j_image, j_scaleX, j_scaleY, .true.)
        jresult => j_image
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
    logical :: jsc_N73971
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => Image_jcast(j_originalImageArray((0) + 1)%v))
        jsc_N73971 = ((j_maxScaleX * real(j_originalImage%jm_getWidth_0(), 4)) > real(jstaticref1%jm_getWidth_0(), 4))
        end associate
        if (.not. jsc_N73971) then
            associate (jstaticref2 => Image_jcast(j_originalImageArray((0) + 1)%v))
            jsc_N73971 = ((j_maxScaleY * real(j_originalImage%jm_getHeight_0(), 4)) > real(jstaticref2%jm_getHeight_0(), 4))
            end associate
        end if
        if (jsc_N73971) then
            j_originalImageArray((0) + 1)%v => this%f_imageCreationUtil%jm_createImage_4(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0(), j_maxScaleX, j_maxScaleY)
        end if
        call this%jm_scale_5(j_originalImage, Image_jcast(j_originalImageArray((0) + 1)%v), j_scaleX, j_scaleY, .false.)
  end subroutine

  recursive subroutine ImageScaleUtil_jm_scale_5(this, j_originalImage, j_newMaxSizeImage, j_scaleX, j_scaleY, j_clear)
    class(ImageScaleUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_newMaxSizeImage
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    logical, value :: j_clear
    class(BufferedImage), pointer :: j_bufferedImage
    class(BufferedImage), pointer :: j_newBufferedImage
    class(AffineTransform), pointer :: j_at
    class(Graphics2D), pointer :: j_g
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_bufferedImage => this%f_imageUtil%jm_getBufferedImage_1(j_originalImage)
        j_newBufferedImage => this%f_imageUtil%jm_getBufferedImage_1(j_newMaxSizeImage)
        j_at => AffineTransform_jm_getScaleInstance_2(j_scaleX, j_scaleY)
        j_g => j_newBufferedImage%jm_createGraphics_0()
        if (j_clear) then
            call j_g%jm_setBackground_1(this%f_imageJ2SEUtil%f_TRANSPARENT_COLOR)
            call j_g%jm_clearRect_4(0, 0, j_newBufferedImage%jm_getWidth_0(), j_newBufferedImage%jm_getHeight_0())
        end if
        call j_g%jm_drawRenderedImage_2(j_bufferedImage, j_at)
        call j_g%jm_dispose_0()
  end subroutine
end module ImageScaleUtil_m

