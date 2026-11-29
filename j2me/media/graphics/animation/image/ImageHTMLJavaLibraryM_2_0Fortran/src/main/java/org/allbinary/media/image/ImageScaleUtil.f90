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
  use ImageCache_m
  use PlaynImmutableImage_m
  use PlaynMutableImage_m
  use Canvas_m
  use CoreImage_m
  use ImageImpl_m
  use HTMLPlaynUtil_m
  use ImageCreationUtil_m
  implicit none

  type, extends(JObject) :: ImageScaleUtil
    class(HTMLPlaynUtil), pointer :: f_playnUtil => null()
  contains
    procedure :: jm_createImage2_7 => ImageScaleUtil_jm_createImage2_7
    procedure :: jm_createImage3_8 => ImageScaleUtil_jm_createImage3_8
    procedure :: jm_createImage_5 => ImageScaleUtil_jm_createImage_5
    procedure :: jm_createImageInternal_3 => ImageScaleUtil_jm_createImageInternal_3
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
    this%f_playnUtil => HTMLPlaynUtil_jm_getInstance_0()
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
        jresult => this%jm_createImageInternal_3(j_originalImage, j_scaleX, j_scaleY)
        return
  end function

  recursive function ImageScaleUtil_jm_createImageInternal_3(this, j_originalImage, j_scaleX, j_scaleY) result(jresult)
    class(ImageScaleUtil), target :: this
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(CoreImage), pointer :: j_originalPlayNImage
    class(PlaynImmutableImage), pointer :: j_originalHTMLImage
    class(PlaynMutableImage), pointer :: j_originalHTMLImage_t2
    class(PlaynMutableImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_canvasImage
    class(Canvas), pointer :: j_canvas
    class(ImageCreationUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ImageCreationUtil_jm_getInstance_0()
        j_image => jtemp1%jm_createImageWH_2(JR_d2i(real(((real(j_originalImage%jm_getWidth_0(), 4) * j_scaleX)), 8)), JR_d2i(real(((real(j_originalImage%jm_getHeight_0(), 4) * j_scaleY)), 8)))
        if (j_image%jm_isMutable_0()) then
            j_originalPlayNImage => null()
            if (j_originalImage%jm_isMutable_0()) then
                j_originalHTMLImage_t2 => PlaynMutableImage_jcast(j_originalImage)
                j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage_t2%jm_getImage_0())
            else
                j_originalHTMLImage => PlaynImmutableImage_jcast(j_originalImage)
                j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage%jm_getImage_0())
            end if
            j_htmlImage => PlaynMutableImage_jcast(j_image)
            j_canvasImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
            j_canvas => this%f_playnUtil%jm_getCanvas_1(j_canvasImage)
            call j_canvas%jm_drawScale_9(j_originalPlayNImage, 0, 0, j_image%jm_getWidth_0(), j_image%jm_getHeight_0(), 0, 0, j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
            jresult => j_image
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module ImageScaleUtil_m

