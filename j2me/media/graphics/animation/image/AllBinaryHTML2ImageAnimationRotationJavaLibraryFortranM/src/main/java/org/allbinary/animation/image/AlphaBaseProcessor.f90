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
! package org.allbinary.animation.image
module AlphaBaseProcessor_m
  use JR_m
  use Image_m
  use ImageModifierUtil_m
  implicit none

  type, extends(JObject) :: AlphaBaseProcessor
  contains
    procedure :: jm_setAlpha_4 => AlphaBaseProcessor_jm_setAlpha_4
  end type

  class(AlphaBaseProcessor), pointer, save :: AlphaBaseProcessor_jcell_instance => null()
  logical, save :: AlphaBaseProcessor_jset_instance = .false.

contains

  function AlphaBaseProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlphaBaseProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlphaBaseProcessor)
      jresult => object
    end select
  end function

  function AlphaBaseProcessor_jstatic_instance() result(jresult)
    class(AlphaBaseProcessor), pointer :: jresult
    if (.not. AlphaBaseProcessor_jset_instance) then
      AlphaBaseProcessor_jset_instance = .true.
      AlphaBaseProcessor_jcell_instance => AlphaBaseProcessor_jnew_0()
    end if
    jresult => AlphaBaseProcessor_jcell_instance
  end function

  subroutine AlphaBaseProcessor_jsetstatic_instance(jvalue)
    class(AlphaBaseProcessor), target, optional :: jvalue
    AlphaBaseProcessor_jset_instance = .true.
    if (present(jvalue)) then
      AlphaBaseProcessor_jcell_instance => jvalue
    else
      AlphaBaseProcessor_jcell_instance => null()
    end if
  end subroutine

  function AlphaBaseProcessor_jnew_0() result(this)
    class(AlphaBaseProcessor), pointer :: this
    allocate(this)
    this%jclass = 'AlphaBaseProcessor'
  end function

  recursive function AlphaBaseProcessor_jm_getInstance_0() result(jresult)
    class(AlphaBaseProcessor), pointer :: jresult
        jresult => AlphaBaseProcessor_jstatic_instance()
        return
  end function

  recursive subroutine AlphaBaseProcessor_jm_setAlpha_4(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_alpha)
    class(AlphaBaseProcessor), target :: this
    class(ImageModifierUtil), target, optional :: j_imageModifierUtil
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_imageToShow
    integer(4), value :: j_alpha
    continue
  end subroutine
end module AlphaBaseProcessor_m

