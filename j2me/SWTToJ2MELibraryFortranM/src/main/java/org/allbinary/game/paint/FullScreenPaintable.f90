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
! package org.allbinary.game.paint
module FullScreenPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use Anchor_m
  use DisplayInfoSingleton_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  use Paintable_m
  implicit none

  type, extends(Paintable) :: FullScreenPaintable
    class(DisplayInfoSingleton), pointer :: f_displayInfo => null()
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    character(len=:), allocatable :: f_FULLSCREEN_TEXT
    integer(4) :: f_anchor = 0
    integer(4) :: f_Y = 0
    integer(4) :: f_beginWidth = 0
  contains
    procedure :: jm_updateMeasurement_1 => FullScreenPaintable_jm_updateMeasurement_1
    procedure :: jm_paint_1 => FullScreenPaintable_jm_paint_1
  end type

  ! FullScreenPaintable used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: FullScreenPaintable_jas_UpdateMyFontInterface
    class(FullScreenPaintable), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => FullScreenPaintable_jas_UpdateMyFontInterface_jm_updat_34db45b8
  end type


contains

  function FullScreenPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FullScreenPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FullScreenPaintable)
      jresult => object
    class is (FullScreenPaintable_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function FullScreenPaintable_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(FullScreenPaintable), target :: object
    class(FullScreenPaintable_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'FullScreenPaintable'
    jresult%jtarget => object
  end function

  recursive subroutine FullScreenPaintable_jas_UpdateMyFontInterface_jm_updat_34db45b8(this, j_graphics)
    class(FullScreenPaintable_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  recursive function FullScreenPaintable_jnew_0() result(this)
    class(FullScreenPaintable), pointer :: this
    allocate(this)
    this%jclass = 'FullScreenPaintable'
    this%f_FULLSCREEN_TEXT = ''
    this%f_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
    this%f_myFontProcessor => UpdateMyFontProcessor_jnew_1(FullScreenPaintable_jas_UpdateMyFontInterface_jnew(this))
    this%f_FULLSCREEN_TEXT = 'F11 - Toggle Fullscreen'
    this%f_anchor = Anchor_jstatic_TOP_LEFT()
    
    
        continue
  end function

  recursive function FullScreenPaintable_jm_getInstance_0() result(jresult)
    class(FullScreenPaintable), pointer :: jresult
        jresult => FullScreenPaintable_jnew_0()
        return
  end function

  recursive subroutine FullScreenPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(FullScreenPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
        j_font => j_graphics%jm_getFont_0()
        this%f_Y = (4 * j_font%jm_getHeight_0())
        this%f_beginWidth = (shifta(j_font%jm_stringWidth_1(this%f_FULLSCREEN_TEXT), iand(1, 31)))
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive subroutine FullScreenPaintable_jm_paint_1(this, j_graphics)
    class(FullScreenPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4) :: j_halfWidth
    integer(4) :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_myFontProcessor%jm_process_1(j_graphics)
        j_halfWidth = this%f_displayInfo%jm_getLastHalfWidth_0()
        j_height = this%f_displayInfo%jm_getLastHeight_0()
        call j_graphics%jm_drawString_4(this%f_FULLSCREEN_TEXT, (j_halfWidth - this%f_beginWidth), (j_height - this%f_Y), this%f_anchor)
  end subroutine
end module FullScreenPaintable_m

function FullScreenPaintable_jnew_0_jext() result(this)
  use FullScreenPaintable_m, only: JObject, FullScreenPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FullScreenPaintable_jnew_0()
end function

