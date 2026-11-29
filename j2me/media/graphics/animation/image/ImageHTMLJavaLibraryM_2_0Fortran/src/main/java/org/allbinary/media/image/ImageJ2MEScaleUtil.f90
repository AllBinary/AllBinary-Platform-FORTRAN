!
! AllBinary Open License Version 1
! Copyright (c) 2023 AllBinary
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
module ImageJ2MEScaleUtil_m
  use JR_m
  use Image_m
  use LogUtil_m
  use PlaynImmutableImage_m
  use PlaynMutableImage_m
  use Canvas_m
  use CoreImage_m
  use ImageImpl_m
  use PlayN_m
  use HtmlGraphics_m
  use HtmlImage_m
  implicit none

  type, extends(JObject) :: ImageJ2MEScaleUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_scaleArray_3 => ImageJ2MEScaleUtil_jm_scaleArray_3
    procedure :: jm_scale_3 => ImageJ2MEScaleUtil_jm_scale_3
  end type

  class(ImageJ2MEScaleUtil), pointer, save :: ImageJ2MEScaleUtil_jcell_instance => null()
  logical, save :: ImageJ2MEScaleUtil_jset_instance = .false.

contains

  function ImageJ2MEScaleUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageJ2MEScaleUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageJ2MEScaleUtil)
      jresult => object
    end select
  end function

  function ImageJ2MEScaleUtil_jstatic_instance() result(jresult)
    class(ImageJ2MEScaleUtil), pointer :: jresult
    if (.not. ImageJ2MEScaleUtil_jset_instance) then
      ImageJ2MEScaleUtil_jset_instance = .true.
      ImageJ2MEScaleUtil_jcell_instance => ImageJ2MEScaleUtil_jnew_0()
    end if
    jresult => ImageJ2MEScaleUtil_jcell_instance
  end function

  subroutine ImageJ2MEScaleUtil_jsetstatic_instance(jvalue)
    class(ImageJ2MEScaleUtil), target, optional :: jvalue
    ImageJ2MEScaleUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageJ2MEScaleUtil_jcell_instance => jvalue
    else
      ImageJ2MEScaleUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageJ2MEScaleUtil_jnew_0() result(this)
    class(ImageJ2MEScaleUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageJ2MEScaleUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageJ2MEScaleUtil_jm_getInstance_0() result(jresult)
    class(ImageJ2MEScaleUtil), pointer :: jresult
        jresult => ImageJ2MEScaleUtil_jstatic_instance()
        return
  end function

  recursive function ImageJ2MEScaleUtil_jm_scaleArray_3(this, j_images, j_width, j_height) result(jresult)
    class(ImageJ2MEScaleUtil), target :: this
    type(JRef) :: j_images(:)
    integer(4), value :: j_width
    integer(4), value :: j_height
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_scaledImages(:)
    integer(4) :: j_index
    integer(4) :: jtemp1
        j_scaledImages = JR_newRefArray(size(j_images, 1))
        j_index = size(j_images, 1)
        do
            j_index = j_index - 1
        jtemp1 = j_index
            if (.not. ((jtemp1 >= 0))) exit
            j_scaledImages((j_index) + 1)%v => this%jm_scale_3(Image_jcast(j_images((j_index) + 1)%v), j_width, j_height)
        end do
        jresult = j_scaledImages
        return
  end function

  recursive function ImageJ2MEScaleUtil_jm_scale_3(this, j_image, j_width, j_height) result(jresult)
    class(ImageJ2MEScaleUtil), target :: this
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
    class(CoreImage), pointer :: j_originalPlayNImage
    class(PlaynImmutableImage), pointer :: j_originalHTMLImage
    class(PlaynMutableImage), pointer :: j_originalHTMLImage_t2
    class(Image), pointer :: j_scaledImage
    class(PlaynMutableImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_scaledPlayNImage
    class(Canvas), pointer :: j_canvas
    class(PlayN), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalPlayNImage => null()
        if (j_image%jm_isMutable_0()) then
            j_originalHTMLImage_t2 => PlaynMutableImage_jcast(j_image)
            j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage_t2%jm_getImage_0())
        else
            j_originalHTMLImage => PlaynImmutableImage_jcast(j_image)
            j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage%jm_getImage_0())
        end if
        j_scaledImage => Image_jm_createImageWH_2(j_width, j_height)
        j_htmlImage => PlaynMutableImage_jcast(j_scaledImage)
        j_scaledPlayNImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
        associate (jstatic_N77843 => HtmlGraphics_jcast(jtemp2%jm_graphics_0()))
        jtemp2 => PlayN_jm_getInstance_0()
        j_canvas => jstatic_N77843%jm_get_1(HtmlImage_jcast(j_scaledPlayNImage))
        end associate
        call j_canvas%jm_drawScale_9(j_originalPlayNImage, 0, 0, j_scaledImage%jm_getWidth_0(), j_scaledImage%jm_getHeight_0(), 0, 0, j_image%jm_getWidth_0(), j_image%jm_getHeight_0())
        jresult => j_scaledImage
        return
  end function
end module ImageJ2MEScaleUtil_m

