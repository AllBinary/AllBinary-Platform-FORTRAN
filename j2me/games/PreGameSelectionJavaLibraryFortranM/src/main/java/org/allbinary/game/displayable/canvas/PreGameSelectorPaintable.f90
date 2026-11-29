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
! package org.allbinary.game.displayable.canvas
module PreGameSelectorPaintable_m
  use JR_m
  use Graphics_m
  use BasicColorFactory_m
  use DisplayInfoSingleton_m
  use CanvasDrawLineString_m
  use InitUpdatePaintable_m
  use PreGameScrollSelectionForm_m
  implicit none

  type, extends(InitUpdatePaintable) :: PreGameSelectorPaintable
    character(len=:), allocatable :: f_title
    class(CanvasDrawLineString), pointer :: f_canvasDrawLineString => null()
    class(PreGameScrollSelectionForm), pointer :: f_preGameScrollSelectionForm => null()
  contains
    procedure :: jm_update_0 => PreGameSelectorPaintable_jm_update_0
    procedure :: jm_paint_1 => PreGameSelectorPaintable_jm_paint_1
    procedure :: jm_getPreGameSelectionForm_0 => PreGameSelectorPaintable_jm_getPreGameSelectionForm_0
  end type


contains

  function PreGameSelectorPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreGameSelectorPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreGameSelectorPaintable)
      jresult => object
    end select
  end function

  recursive function PreGameSelectorPaintable_jnew_2(j_title, j_preGameScrollSelectionForm) result(this)
    character(len=*), intent(in) :: j_title
    class(PreGameScrollSelectionForm), target, optional :: j_preGameScrollSelectionForm
    class(PreGameSelectorPaintable), pointer :: this
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    allocate(this)
    this%jclass = 'PreGameSelectorPaintable'
    this%f_title = ''
    
    
    
        this%f_title = j_title
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        this%f_canvasDrawLineString => CanvasDrawLineString_jnew_2(j_displayInfo%jm_getLastHalfWidth_0(), 0)
        this%f_preGameScrollSelectionForm => j_preGameScrollSelectionForm
  end function

  recursive subroutine PreGameSelectorPaintable_jm_update_0(this)
    class(PreGameSelectorPaintable), target :: this
    class(DisplayInfoSingleton), pointer :: j_displayInfo
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        this%f_canvasDrawLineString => CanvasDrawLineString_jnew_2(j_displayInfo%jm_getLastHalfWidth_0(), 0)
  end subroutine

  recursive subroutine PreGameSelectorPaintable_jm_paint_1(this, j_graphics)
    class(PreGameSelectorPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(BasicColorFactory), pointer :: jtemp1
    class(PreGameScrollSelectionForm), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => BasicColorFactory_jm_getInstance_0()
        call j_graphics%jm_setColor_1(jtemp1%f_WHITE%jm_intValue_0())
        call this%f_canvasDrawLineString%jm_paint_3(j_graphics, this%f_title, 0)
        jtemp2 => this%jm_getPreGameSelectionForm_0()
        call jtemp2%jm_paint_1(j_graphics)
  end subroutine

  recursive function PreGameSelectorPaintable_jm_getPreGameSelectionForm_0(this) result(jresult)
    class(PreGameSelectorPaintable), target :: this
    class(PreGameScrollSelectionForm), pointer :: jresult
        jresult => this%f_preGameScrollSelectionForm
        return
  end function
end module PreGameSelectorPaintable_m

