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
module SetColorProcessor_m
  use JR_m
  use Image_m
  use BasicColor_m
  use ImageModifierUtil_m
  use ModifierBaseProcessor_m
  implicit none

  type, extends(ModifierBaseProcessor) :: SetColorProcessor
  contains
    procedure :: jm_updateColor_5 => SetColorProcessor_jm_updateColor_5
  end type

  class(SetColorProcessor), pointer, save :: SetColorProcessor_jcell_instanceC => null()
  logical, save :: SetColorProcessor_jset_instanceC = .false.

contains

  function SetColorProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SetColorProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SetColorProcessor)
      jresult => object
    end select
  end function

  function SetColorProcessor_jstatic_instanceC() result(jresult)
    class(SetColorProcessor), pointer :: jresult
    if (.not. SetColorProcessor_jset_instanceC) then
      SetColorProcessor_jset_instanceC = .true.
      SetColorProcessor_jcell_instanceC => SetColorProcessor_jnew_0()
    end if
    jresult => SetColorProcessor_jcell_instanceC
  end function

  subroutine SetColorProcessor_jsetstatic_instanceC(jvalue)
    class(SetColorProcessor), target, optional :: jvalue
    SetColorProcessor_jset_instanceC = .true.
    if (present(jvalue)) then
      SetColorProcessor_jcell_instanceC => jvalue
    else
      SetColorProcessor_jcell_instanceC => null()
    end if
  end subroutine

  function SetColorProcessor_jnew_0() result(this)
    class(SetColorProcessor), pointer :: this
    allocate(this)
    this%jclass = 'SetColorProcessor'
  end function

  recursive function SetColorProcessor_jm_getInstance_0() result(jresult)
    class(SetColorProcessor), pointer :: jresult
        jresult => SetColorProcessor_jstatic_instanceC()
        return
  end function

  recursive subroutine SetColorProcessor_jm_updateColor_5(this, j_imageModifierUtil, j_originalImage, j_imageToShow, j_index, j_basicColor)
    class(SetColorProcessor), target :: this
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
        call j_imageModifierUtil%jm_setColor_4(j_originalImage, j_imageToShow, j_index, j_basicColor)
  end subroutine
end module SetColorProcessor_m

function SetColorProcessor_jnew_0_jext() result(this)
  use SetColorProcessor_m, only: JObject, SetColorProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SetColorProcessor_jnew_0()
end function

