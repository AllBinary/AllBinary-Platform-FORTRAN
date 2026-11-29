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
module ImageProcessorInputCompositeInterface_m
  use JR_m
  use ImageProcessorInput_m
  implicit none

  type, extends(JObject) :: ImageProcessorInputCompositeInterface
  contains
    procedure :: jm_getImageProcessorInput_0 => ImageProcessorInputCompositeInterface_jm_getImageProce_4417f050
    procedure :: jm_setImageProcessorInput_1 => ImageProcessorInputCompositeInterface_jm_setImageProce_142aa2c5
  end type


contains

  function ImageProcessorInputCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageProcessorInputCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageProcessorInputCompositeInterface)
      jresult => object
    end select
  end function

  function ImageProcessorInputCompositeInterface_jnew_0() result(this)
    class(ImageProcessorInputCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'ImageProcessorInputCompositeInterface'
  end function

  recursive function ImageProcessorInputCompositeInterface_jm_getImageProce_4417f050(this) result(jresult)
    class(ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), pointer :: jresult
    error stop 'AbstractMethodError: ImageProcessorInputCompositeInterface.getImageProcessorInput'
  end function

  recursive subroutine ImageProcessorInputCompositeInterface_jm_setImageProce_142aa2c5(this, j_imageProcessorInput)
    class(ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    error stop 'AbstractMethodError: ImageProcessorInputCompositeInterface.setImageProcessorInput'
  end subroutine
end module ImageProcessorInputCompositeInterface_m

