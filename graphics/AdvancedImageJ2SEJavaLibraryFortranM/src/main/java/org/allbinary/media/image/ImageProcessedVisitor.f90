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
module ImageProcessedVisitor_m
  use JR_m
  use BufferedImage_m
  use IOException_m
  use ImageProcessorInputCompositeInterface_m
  implicit none

  type, extends(ImageProcessorInputCompositeInterface) :: ImageProcessedVisitor
  contains
    procedure :: jm_visit_3 => ImageProcessedVisitor_jm_visit_3
  end type


contains

  function ImageProcessedVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageProcessedVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageProcessedVisitor)
      jresult => object
    end select
  end function

  function ImageProcessedVisitor_jnew_0() result(this)
    class(ImageProcessedVisitor), pointer :: this
    allocate(this)
    this%jclass = 'ImageProcessedVisitor'
  end function

  recursive subroutine ImageProcessedVisitor_jm_visit_3(this, j_generatedBufferedImage, j_nameEnding, j_index)
    class(ImageProcessedVisitor), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_nameEnding
    integer(4), value :: j_index
    error stop 'AbstractMethodError: ImageProcessedVisitor.visit'
  end subroutine
end module ImageProcessedVisitor_m

