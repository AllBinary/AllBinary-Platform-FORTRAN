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
  use BufferedImage_m
  use Image_m
  use PreLogUtil_m
  use J2SEImmutableImage_m
  use J2SEMutableImage_m
  use ImageJ2SERotationUtil_m
  use ImageCreationUtil_m
  implicit none

  type, extends(JObject) :: ImageRotationUtil
    class(ImageJ2SERotationUtil), pointer :: f_imageJ2SERotationUtil => null()
  contains
    procedure :: jm_rotateImage_3 => ImageRotationUtil_jm_rotateImage_3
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
    this%f_imageJ2SERotationUtil => ImageJ2SERotationUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
        jresult => ImageRotationUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImageRotationUtil_jm_rotateImage_3(this, j_originalImage, j_image, j_totalAngle)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_totalAngle
    class(J2SEMutableImage), pointer :: j_j2seImage
    class(BufferedImage), pointer :: j_newBufferedImage
    class(Image), pointer :: j_originalAwtImage
    class(J2SEImmutableImage), pointer :: j_originalJ2SEImage
    class(J2SEMutableImage), pointer :: j_originalJ2SEImage_t2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_image%jm_isMutable_0()) then
            j_j2seImage => J2SEMutableImage_jcast(j_image)
            j_newBufferedImage => BufferedImage_jcast(j_j2seImage%jm_getImage_0())
            j_originalAwtImage => null()
            if (j_originalImage%jm_isMutable_0()) then
                j_originalJ2SEImage_t2 => J2SEMutableImage_jcast(j_originalImage)
                j_originalAwtImage => Image_jcast(j_originalJ2SEImage_t2%jm_getImage_0())
            else
                j_originalJ2SEImage => J2SEImmutableImage_jcast(j_originalImage)
                j_originalAwtImage => Image_jcast(j_originalJ2SEImage%jm_getImage_0())
            end if
            jdiscardRef => this%f_imageJ2SERotationUtil%jm_rotateImage_3(j_originalAwtImage, j_newBufferedImage, j_totalAngle)
        else
            call PreLogUtil_jm_putOE_4('Not Mutable', this, 'getRotatedImage', JR_newJObject('Exception'))
        end if
  end subroutine

  recursive function ImageRotationUtil_jm_createRotatedImage_2(this, j_originalImage, j_rotationInDegrees) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_rotationInDegrees
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
    class(Image), pointer :: j_originalAwtImage
    class(J2SEImmutableImage), pointer :: j_originalJ2SEImage
    class(J2SEMutableImage), pointer :: j_originalJ2SEImage_t2
    class(J2SEMutableImage), pointer :: j_j2seImage
    class(BufferedImage), pointer :: j_newBufferedImage
    class(BufferedImage), pointer :: j_bufferedImage
    class(ImageCreationUtil), pointer :: jtemp1
        jtemp1 => ImageCreationUtil_jm_getInstance_0()
        j_image => jtemp1%jm_createImageWH_2(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
        if (j_image%jm_isMutable_0()) then
            j_originalAwtImage => null()
            if (j_originalImage%jm_isMutable_0()) then
                j_originalJ2SEImage_t2 => J2SEMutableImage_jcast(j_originalImage)
                j_originalAwtImage => Image_jcast(j_originalJ2SEImage_t2%jm_getImage_0())
            else
                j_originalJ2SEImage => J2SEImmutableImage_jcast(j_originalImage)
                j_originalAwtImage => Image_jcast(j_originalJ2SEImage%jm_getImage_0())
            end if
            j_j2seImage => J2SEMutableImage_jcast(j_image)
            j_newBufferedImage => BufferedImage_jcast(j_j2seImage%jm_getImage_0())
            j_bufferedImage => this%f_imageJ2SERotationUtil%jm_createRotatedImage_3(j_originalAwtImage, j_newBufferedImage, j_rotationInDegrees)
            jresult => j_image
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module ImageRotationUtil_m

