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
module ChangeColorProcessor_m
  use JR_m
  use Image_m
  use BasicColor_m
  use ImageModifierUtil_m
  use ModifierBaseProcessor_m
  implicit none

  type, extends(ModifierBaseProcessor) :: ChangeColorProcessor
  contains
    procedure :: jm_updateColor_5 => ChangeColorProcessor_jm_updateColor_5
  end type

  class(ChangeColorProcessor), pointer, save :: ChangeColorProcessor_jcell_instanceC => null()
  logical, save :: ChangeColorProcessor_jset_instanceC = .false.

contains

  function ChangeColorProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ChangeColorProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ChangeColorProcessor)
      jresult => object
    end select
  end function

  function ChangeColorProcessor_jstatic_instanceC() result(jresult)
    class(ChangeColorProcessor), pointer :: jresult
    if (.not. ChangeColorProcessor_jset_instanceC) then
      ChangeColorProcessor_jset_instanceC = .true.
      ChangeColorProcessor_jcell_instanceC => ChangeColorProcessor_jnew_0()
    end if
    jresult => ChangeColorProcessor_jcell_instanceC
  end function

  subroutine ChangeColorProcessor_jsetstatic_instanceC(jvalue)
    class(ChangeColorProcessor), target, optional :: jvalue
    ChangeColorProcessor_jset_instanceC = .true.
    if (present(jvalue)) then
      ChangeColorProcessor_jcell_instanceC => jvalue
    else
      ChangeColorProcessor_jcell_instanceC => null()
    end if
  end subroutine

  function ChangeColorProcessor_jnew_0() result(this)
    class(ChangeColorProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ChangeColorProcessor'
  end function

  recursive function ChangeColorProcessor_jm_getInstance_0() result(jresult)
    class(ChangeColorProcessor), pointer :: jresult
        jresult => ChangeColorProcessor_jstatic_instanceC()
        return
  end function

  recursive subroutine ChangeColorProcessor_jm_updateColor_5(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_index, j_basicColor)
    class(ChangeColorProcessor), target :: this
    class(ImageModifierUtil), target, optional :: j_imageModifierUtil
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_imageToShow
    integer(4), value :: j_index
    class(BasicColor), target, optional :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_imageModifierUtil%jm_changeColor_4(j_originalImage, j_imageToShow, j_index, j_basicColor)
  end subroutine
end module ChangeColorProcessor_m

function ChangeColorProcessor_jnew_0_jext() result(this)
  use ChangeColorProcessor_m, only: JObject, ChangeColorProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ChangeColorProcessor_jnew_0()
end function

