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
module ImageProcessorInput_m
  use JR_m
  use BufferedImage_m
  use File_m
  implicit none

  type, extends(JObject) :: ImageProcessorInput
    type(JRef), allocatable :: f_bufferedImageArray(:)
    type(JRef), allocatable :: f_files(:)
  contains
    procedure :: jm_getBufferedImageArray_0 => ImageProcessorInput_jm_getBufferedImageArray_0
    procedure :: jm_getFiles_0 => ImageProcessorInput_jm_getFiles_0
  end type


contains

  function ImageProcessorInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageProcessorInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageProcessorInput)
      jresult => object
    end select
  end function

  recursive function ImageProcessorInput_jnew_2(j_files, j_bufferedImageArray) result(this)
    type(JRef) :: j_files(:)
    type(JRef) :: j_bufferedImageArray(:)
    class(ImageProcessorInput), pointer :: this
    allocate(this)
    this%jclass = 'ImageProcessorInput'
    
    
        continue ! super()
        this%f_bufferedImageArray = j_bufferedImageArray
        this%f_files = j_files
  end function

  recursive function ImageProcessorInput_jm_getBufferedImageArray_0(this) result(jresult)
    class(ImageProcessorInput), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_bufferedImageArray
        return
  end function

  recursive function ImageProcessorInput_jm_getFiles_0(this) result(jresult)
    class(ImageProcessorInput), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_files
        return
  end function
end module ImageProcessorInput_m

