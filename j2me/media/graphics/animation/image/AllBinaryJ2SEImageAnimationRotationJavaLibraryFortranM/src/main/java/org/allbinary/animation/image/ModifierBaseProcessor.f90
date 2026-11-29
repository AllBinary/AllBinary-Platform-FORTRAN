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
module ModifierBaseProcessor_m
  use JR_m
  use Image_m
  use BasicColor_m
  use ImageModifierUtil_m
  implicit none

  type, extends(JObject) :: ModifierBaseProcessor
  contains
    procedure :: jm_updateColor_5 => ModifierBaseProcessor_jm_updateColor_5
    procedure :: jm_updateAlpha_5 => ModifierBaseProcessor_jm_updateAlpha_5
  end type

  class(ModifierBaseProcessor), pointer, save :: ModifierBaseProcessor_jcell_instance => null()
  logical, save :: ModifierBaseProcessor_jset_instance = .false.

contains

  function ModifierBaseProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ModifierBaseProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ModifierBaseProcessor)
      jresult => object
    end select
  end function

  function ModifierBaseProcessor_jstatic_instance() result(jresult)
    class(ModifierBaseProcessor), pointer :: jresult
    if (.not. ModifierBaseProcessor_jset_instance) then
      ModifierBaseProcessor_jset_instance = .true.
      ModifierBaseProcessor_jcell_instance => ModifierBaseProcessor_jnew_0()
    end if
    jresult => ModifierBaseProcessor_jcell_instance
  end function

  subroutine ModifierBaseProcessor_jsetstatic_instance(jvalue)
    class(ModifierBaseProcessor), target, optional :: jvalue
    ModifierBaseProcessor_jset_instance = .true.
    if (present(jvalue)) then
      ModifierBaseProcessor_jcell_instance => jvalue
    else
      ModifierBaseProcessor_jcell_instance => null()
    end if
  end subroutine

  function ModifierBaseProcessor_jnew_0() result(this)
    class(ModifierBaseProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ModifierBaseProcessor'
  end function

  recursive function ModifierBaseProcessor_jm_getInstance_0() result(jresult)
    class(ModifierBaseProcessor), pointer :: jresult
        jresult => ModifierBaseProcessor_jstatic_instance()
        return
  end function

  recursive subroutine ModifierBaseProcessor_jm_updateColor_5(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_index, j_basicColor)
    class(ModifierBaseProcessor), target :: this
    class(ImageModifierUtil), target, optional :: j_imageModifierUtil
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_imageToShow
    integer(4), value :: j_index
    class(BasicColor), target, optional :: j_basicColor
    continue
  end subroutine

  recursive subroutine ModifierBaseProcessor_jm_updateAlpha_5(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_index, j_alpha)
    class(ModifierBaseProcessor), target :: this
    class(ImageModifierUtil), target, optional :: j_imageModifierUtil
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_imageToShow
    integer(4), value :: j_index
    integer(4), value :: j_alpha
    continue
  end subroutine
end module ModifierBaseProcessor_m

