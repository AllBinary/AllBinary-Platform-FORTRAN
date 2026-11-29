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
module ImageSwtUtil_m
  use JR_m
  implicit none

  type, extends(JObject) :: ImageSwtUtil
  end type

  class(ImageSwtUtil), pointer, save :: ImageSwtUtil_jcell_instance => null()
  logical, save :: ImageSwtUtil_jset_instance = .false.

contains

  function ImageSwtUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageSwtUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageSwtUtil)
      jresult => object
    end select
  end function

  function ImageSwtUtil_jstatic_instance() result(jresult)
    class(ImageSwtUtil), pointer :: jresult
    if (.not. ImageSwtUtil_jset_instance) then
      ImageSwtUtil_jset_instance = .true.
      ImageSwtUtil_jcell_instance => ImageSwtUtil_jnew_0()
    end if
    jresult => ImageSwtUtil_jcell_instance
  end function

  subroutine ImageSwtUtil_jsetstatic_instance(jvalue)
    class(ImageSwtUtil), target, optional :: jvalue
    ImageSwtUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageSwtUtil_jcell_instance => jvalue
    else
      ImageSwtUtil_jcell_instance => null()
    end if
  end subroutine

  function ImageSwtUtil_jnew_0() result(this)
    class(ImageSwtUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageSwtUtil'
  end function

  recursive function ImageSwtUtil_jm_getInstance_0() result(jresult)
    class(ImageSwtUtil), pointer :: jresult
        jresult => ImageSwtUtil_jstatic_instance()
        return
  end function
end module ImageSwtUtil_m

