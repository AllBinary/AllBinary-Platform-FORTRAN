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
module AlphaProcessor_m
  use JR_m
  use Image_m
  use ImageModifierUtil_m
  use ModifierBaseProcessor_m
  implicit none

  type, extends(ModifierBaseProcessor) :: AlphaProcessor
  contains
    procedure :: jm_updateAlpha_5 => AlphaProcessor_jm_updateAlpha_5
  end type

  class(AlphaProcessor), pointer, save :: AlphaProcessor_jcell_instanceC => null()
  logical, save :: AlphaProcessor_jset_instanceC = .false.

contains

  function AlphaProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlphaProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlphaProcessor)
      jresult => object
    end select
  end function

  function AlphaProcessor_jstatic_instanceC() result(jresult)
    class(AlphaProcessor), pointer :: jresult
    if (.not. AlphaProcessor_jset_instanceC) then
      AlphaProcessor_jset_instanceC = .true.
      AlphaProcessor_jcell_instanceC => AlphaProcessor_jnew_0()
    end if
    jresult => AlphaProcessor_jcell_instanceC
  end function

  subroutine AlphaProcessor_jsetstatic_instanceC(jvalue)
    class(AlphaProcessor), target, optional :: jvalue
    AlphaProcessor_jset_instanceC = .true.
    if (present(jvalue)) then
      AlphaProcessor_jcell_instanceC => jvalue
    else
      AlphaProcessor_jcell_instanceC => null()
    end if
  end subroutine

  function AlphaProcessor_jnew_0() result(this)
    class(AlphaProcessor), pointer :: this
    allocate(this)
    this%jclass = 'AlphaProcessor'
  end function

  recursive function AlphaProcessor_jm_getInstance_0() result(jresult)
    class(AlphaProcessor), pointer :: jresult
        jresult => AlphaProcessor_jstatic_instanceC()
        return
  end function

  recursive subroutine AlphaProcessor_jm_updateAlpha_5(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_index, j_alpha)
    class(AlphaProcessor), target :: this
    class(ImageModifierUtil), target, optional :: j_imageModifierUtil
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_imageToShow
    integer(4), value :: j_index
    integer(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_imageModifierUtil%jm_setAlpha_4(j_originalImage, j_imageToShow, j_index, j_alpha)
  end subroutine
end module AlphaProcessor_m

function AlphaProcessor_jnew_0_jext() result(this)
  use AlphaProcessor_m, only: JObject, AlphaProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AlphaProcessor_jnew_0()
end function

