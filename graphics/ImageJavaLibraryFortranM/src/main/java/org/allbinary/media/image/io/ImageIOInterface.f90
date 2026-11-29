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
! package org.allbinary.media.image.io
module ImageIOInterface_m
  use JR_m
  use Long_m
  implicit none

  type, extends(JObject) :: ImageIOInterface
  contains
    procedure :: jm_save_1 => ImageIOInterface_jm_save_1
  end type


contains

  function ImageIOInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageIOInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageIOInterface)
      jresult => object
    end select
  end function

  function ImageIOInterface_jnew_0() result(this)
    class(ImageIOInterface), pointer :: this
    allocate(this)
    this%jclass = 'ImageIOInterface'
  end function

  recursive subroutine ImageIOInterface_jm_save_1(this, j_frame)
    class(ImageIOInterface), target :: this
    integer(8), value :: j_frame
    error stop 'AbstractMethodError: ImageIOInterface.save'
  end subroutine
end module ImageIOInterface_m

