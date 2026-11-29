! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
  use ImageCopyUtil_m
  implicit none

  type, extends(JObject) :: ImageJ2MEScaleUtil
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
    class(Image), pointer :: j_scaledImage
    class(ImageCopyUtil), pointer :: jtemp2
        jtemp2 => ImageCopyUtil_jm_getInstance_0()
        j_scaledImage => jtemp2%jm_createImageWH_4(j_image, j_width, j_height, .true.)
        jresult => j_scaledImage
        return
  end function
end module ImageJ2MEScaleUtil_m

