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
  use Anchor_m
  use Bitmap_m
  use Canvas_m
  use Matrix_m
  use AndroidImageInterface_m
  use ImageCreationUtil_m
  use Graphics_m
  implicit none

  type, extends(JObject) :: ImageRotationUtil
    class(Matrix), pointer :: f_matrix => null()
    integer(4) :: f_anchor = 0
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
    this%f_matrix => Matrix_jnew_0()
    this%f_anchor = Anchor_jstatic_TOP_LEFT()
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
    class(Bitmap), pointer :: j_bitmap
    integer(4) :: j_width
    integer(4) :: j_height
    class(Canvas), pointer :: j_canvas
    class(ImageCreationUtil), pointer :: jtemp1
    class(Graphics), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ImageCreationUtil_jm_getInstance_0()
        j_image => jtemp1%jm_createImageWH_2(j_originalImage%jm_getWidth_0(), j_originalImage%jm_getHeight_0())
        if (j_image%jm_isMutable_0()) then
            associate (jstatic_N76030 => AndroidImageInterface_jcast(j_image))
            j_bitmap => jstatic_N76030%jm_getBitmap_0()
            end associate
            j_width = j_bitmap%jm_getWidth_0()
            j_height = j_bitmap%jm_getHeight_0()
            call this%f_matrix%jm_setRotate_3(real(j_rotationInDegrees, 4), real((shifta(j_width, iand(1, 31))), 4), real((shifta(j_height, iand(1, 31))), 4))
            associate (jstatic_N76296 => AndroidImageInterface_jcast(j_image))
            j_canvas => jstatic_N76296%jm_getCanvas_0()
            end associate
            jdiscardString = j_canvas%jm_concat_1(this%f_matrix)
            jtemp2 => j_image%jm_getGraphics_0()
            call jtemp2%jm_drawImage_4(j_originalImage, 0, 0, this%f_anchor)
            jresult => j_image
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module ImageRotationUtil_m

