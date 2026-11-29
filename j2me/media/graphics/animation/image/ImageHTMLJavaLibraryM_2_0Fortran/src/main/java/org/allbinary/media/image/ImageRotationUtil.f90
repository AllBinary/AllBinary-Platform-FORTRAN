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
module ImageRotationUtil_m
  use JR_m
  use Image_m
  use PlaynImmutableImage_m
  use PlaynMutableImage_m
  use Canvas_m
  use CoreImage_m
  use ImageImpl_m
  use HTMLPlaynUtil_m
  use ImageCreationUtil_m
  implicit none

  type, extends(JObject) :: ImageRotationUtil
    class(HTMLPlaynUtil), pointer :: f_playnUtil => null()
  contains
    procedure :: jm_rotateImage_3 => ImageRotationUtil_jm_rotateImage_3
    procedure :: jm_rotateImageCanvasSurfaceClear_4 => ImageRotationUtil_jm_rotateImageCanvasSurfaceClear_4
    procedure :: jm_rotateImageCanvasSurface_4 => ImageRotationUtil_jm_rotateImageCanvasSurface_4
    procedure :: jm_drawImage_3 => ImageRotationUtil_jm_drawImage_3
    procedure :: jm_createRotatedImage_2 => ImageRotationUtil_jm_createRotatedImage_2
  end type

  class(ImageRotationUtil), pointer, save :: ImageRotationUtil_jcell_instance => null()
  logical, save :: ImageRotationUtil_jset_instance = .false.

contains

  function ImageRotationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageRotationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageRotationUtil)
      jresult => object
    end select
  end function

  function ImageRotationUtil_jstatic_instance() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
    if (.not. ImageRotationUtil_jset_instance) then
      ImageRotationUtil_jset_instance = .true.
      ImageRotationUtil_jcell_instance => ImageRotationUtil_jnew_0()
    end if
    jresult => ImageRotationUtil_jcell_instance
  end function

  subroutine ImageRotationUtil_jsetstatic_instance(jvalue)
    class(ImageRotationUtil), target, optional :: jvalue
    ImageRotationUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageRotationUtil_jcell_instance => jvalue
    else
      ImageRotationUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageRotationUtil_jnew_0() result(this)
    class(ImageRotationUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageRotationUtil'
    this%f_playnUtil => HTMLPlaynUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
        jresult => ImageRotationUtil_jstatic_instance()
        return
  end function

  recursive function ImageRotationUtil_jm_rotateImage_3(this, j_originalImage, j_image, j_totalAngle) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
    class(PlaynMutableImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_canvasImage
    class(Canvas), pointer :: j_canvas
    class(Image), pointer :: j_image2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_image%jm_isMutable_0()) then
            j_htmlImage => PlaynMutableImage_jcast(j_image)
            j_canvasImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
            j_canvas => this%f_playnUtil%jm_getCanvas_1(j_canvasImage)
            call j_canvas%jm_save_0()
            call j_canvas%jm_clear_0()
            call j_canvas%jm_translate_2((j_originalImage%jm_getWidth_0() / 2), (j_originalImage%jm_getHeight_0() / 2))
            j_image2 => this%jm_rotateImageCanvasSurface_4(j_originalImage, j_image, j_canvas, j_totalAngle)
            call this%jm_drawImage_3(j_originalImage, j_image, j_canvas)
            call j_canvas%jm_restore_0()
            jresult => j_image2
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function ImageRotationUtil_jm_rotateImageCanvasSurfaceClear_4(this, j_originalImage, j_image, j_canvasSurface, j_totalAngle) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(Canvas), target, optional :: j_canvasSurface
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_image%jm_isMutable_0()) then
            call j_canvasSurface%jm_translate_2(((-j_originalImage%jm_getWidth_0()) / 2), ((-j_originalImage%jm_getHeight_0()) / 2))
            call j_canvasSurface%jm_clear_0()
            call j_canvasSurface%jm_translate_2((j_originalImage%jm_getWidth_0() / 2), (j_originalImage%jm_getHeight_0() / 2))
            jresult => this%jm_rotateImageCanvasSurface_4(j_originalImage, j_image, j_canvasSurface, j_totalAngle)
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function ImageRotationUtil_jm_rotateImageCanvasSurface_4(this, j_originalImage, j_image, j_canvasSurface, j_totalAngle) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(Canvas), target, optional :: j_canvasSurface
    integer(4), value :: j_totalAngle
    class(Image), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_image%jm_isMutable_0()) then
            call j_canvasSurface%jm_rotate_1(real(toRadians(j_totalAngle), 4))
            jresult => j_image
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive subroutine ImageRotationUtil_jm_drawImage_3(this, j_originalImage, j_image, j_canvasSurface)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(Canvas), target, optional :: j_canvasSurface
    class(CoreImage), pointer :: j_originalPlayNImage
    class(PlaynImmutableImage), pointer :: j_originalHTMLImage
    class(PlaynMutableImage), pointer :: j_originalHTMLImage_t2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalPlayNImage => null()
        if (j_originalImage%jm_isMutable_0()) then
            j_originalHTMLImage_t2 => PlaynMutableImage_jcast(j_originalImage)
            j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage_t2%jm_getImage_0())
        else
            j_originalHTMLImage => PlaynImmutableImage_jcast(j_originalImage)
            j_originalPlayNImage => CoreImage_jcast(j_originalHTMLImage%jm_getImage_0())
        end if
        call j_canvasSurface%jm_draw_3(j_originalPlayNImage, ((-j_originalImage%jm_getWidth_0()) / 2), ((-j_originalImage%jm_getHeight_0()) / 2))
  end subroutine

  recursive function ImageRotationUtil_jm_createRotatedImage_2(this, j_originalImage, j_rotationInDegrees) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_rotationInDegrees
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(Image), pointer :: j_rotatedImage
    class(ImageCreationUtil), pointer :: jtemp1
        jtemp1 => ImageCreationUtil_jm_getInstance_0()
        j_image => jtemp1%jm_createImageWH_2(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
        j_rotatedImage => this%jm_rotateImage_3(j_originalImage, j_image, j_rotationInDegrees)
        if ((.not. associated(j_rotatedImage))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_rotatedImage
        return
  end function
end module ImageRotationUtil_m

