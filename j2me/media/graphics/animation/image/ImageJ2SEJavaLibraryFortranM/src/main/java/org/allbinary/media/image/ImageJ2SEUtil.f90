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
module ImageJ2SEUtil_m
  use JR_m
  use Color_m
  implicit none

  type, extends(JObject) :: ImageJ2SEUtil
    class(Color), pointer :: f_TRANSPARENT_COLOR => null()
  end type

  class(ImageJ2SEUtil), pointer, save :: ImageJ2SEUtil_jcell_instance => null()
  logical, save :: ImageJ2SEUtil_jset_instance = .false.

contains

  function ImageJ2SEUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageJ2SEUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageJ2SEUtil)
      jresult => object
    end select
  end function

  function ImageJ2SEUtil_jstatic_instance() result(jresult)
    class(ImageJ2SEUtil), pointer :: jresult
    if (.not. ImageJ2SEUtil_jset_instance) then
      ImageJ2SEUtil_jset_instance = .true.
      ImageJ2SEUtil_jcell_instance => ImageJ2SEUtil_jnew_0()
    end if
    jresult => ImageJ2SEUtil_jcell_instance
  end function

  subroutine ImageJ2SEUtil_jsetstatic_instance(jvalue)
    class(ImageJ2SEUtil), target, optional :: jvalue
    ImageJ2SEUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageJ2SEUtil_jcell_instance => jvalue
    else
      ImageJ2SEUtil_jcell_instance => null()
    end if
  end subroutine

  function ImageJ2SEUtil_jnew_0() result(this)
    class(ImageJ2SEUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageJ2SEUtil'
    this%f_TRANSPARENT_COLOR => Color_jnew_4(0, 0, 0, 0)
  end function

  recursive function ImageJ2SEUtil_jm_getInstance_0() result(jresult)
    class(ImageJ2SEUtil), pointer :: jresult
        jresult => ImageJ2SEUtil_jstatic_instance()
        return
  end function
end module ImageJ2SEUtil_m

