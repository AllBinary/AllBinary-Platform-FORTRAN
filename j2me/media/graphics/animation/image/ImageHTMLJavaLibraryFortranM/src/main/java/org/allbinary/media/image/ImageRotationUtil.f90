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
  use CanvasImage_m
  use CanvasSurface_m
  use ImageCreationUtil_m
  implicit none

  type, extends(JObject) :: ImageRotationUtil
  contains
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
        continue
  end function

  recursive function ImageRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
        jresult => ImageRotationUtil_jstatic_instance()
        return
  end function

  recursive function ImageRotationUtil_jm_createRotatedImage_2(this, j_originalImage, j_rotationInDegrees) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_rotationInDegrees
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(Image), pointer :: j_originalPlayNImage
    class(PlaynImmutableImage), pointer :: j_originalHTMLImage
    class(PlaynMutableImage), pointer :: j_originalHTMLImage_t2
    class(PlaynMutableImage), pointer :: j_htmlImage
    class(CanvasImage), pointer :: j_canvasImage
    class(CanvasSurface), pointer :: j_canvasSurface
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
        j_image => jtemp1%jm_getInstance_2(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
        if (j_image%jm_isMutable_0()) then
            j_originalPlayNImage => null()
            if (j_originalImage%jm_isMutable_0()) then
                j_originalHTMLImage_t2 => PlaynMutableImage_jcast(j_originalImage)
                j_originalPlayNImage => Image_jcast(j_originalHTMLImage_t2%jm_getImage_0())
            else
                j_originalHTMLImage => PlaynImmutableImage_jcast(j_originalImage)
                j_originalPlayNImage => Image_jcast(j_originalHTMLImage%jm_getImage_0())
            end if
            j_htmlImage => PlaynMutableImage_jcast(j_image)
            j_canvasImage => CanvasImage_jcast(j_htmlImage%jm_getImage_0())
            j_canvasSurface => j_htmlImage%jm_getCanvasSurface_1(j_canvasImage)
            call j_canvasSurface%jm_translate_2((j_originalPlayNImage%jm_width_0() / 2), (j_originalPlayNImage%jm_height_0() / 2))
            call j_canvasSurface%jm_rotate_1(real(toRadians(j_rotationInDegrees), 4))
            call j_canvasSurface%jm_drawImage_3(j_originalPlayNImage, ((-j_originalPlayNImage%jm_width_0()) / 2), ((-j_originalPlayNImage%jm_height_0()) / 2))
            jresult => j_image
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module ImageRotationUtil_m

