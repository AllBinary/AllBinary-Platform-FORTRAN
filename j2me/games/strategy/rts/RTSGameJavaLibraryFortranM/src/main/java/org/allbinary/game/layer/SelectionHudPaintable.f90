! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module SelectionHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use StringUtil_m
  use Animation_m
  use NullAnimationFactory_m
  use BasicColor_m
  use BasicColorFactory_m
  use DisplayInfoSingleton_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  use InitUpdatePaintable_m
  use CommonButtons_m
  use TouchButtonLocationHelper_m
  use PrimitiveLongUtil_m
  implicit none

  type, extends(InitUpdatePaintable) :: SelectionHudPaintable
    integer(4) :: f_y = 0
    class(PrimitiveLongUtil), pointer :: f_primitiveLongUtil => null()
    class(MyFontProcessor), pointer :: f_updateMyFontProcessor => null()
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    integer(4) :: f_x = 0
    integer(4) :: f_textX = 0
    integer(4) :: f_imageX = 0
    class(BasicColor), pointer :: f_basicColor => null()
    integer(4) :: f_color = 0
    integer(4) :: f_width = 0
    integer(4) :: f_height = 0
    character(len=:), allocatable :: f_name
    class(Animation), pointer :: f_animationInterface => null()
    integer(4) :: f_backgroundColor = 0
  contains
    procedure :: jm_updateMeasurement_1 => SelectionHudPaintable_jm_updateMeasurement_1
    procedure :: jm_update_0 => SelectionHudPaintable_jm_update_0
    procedure :: jm_updateSelectionInfo_0 => SelectionHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_updateInfo_0 => SelectionHudPaintable_jm_updateInfo_0
    procedure :: jm_getPrimitiveLongUtil_0 => SelectionHudPaintable_jm_getPrimitiveLongUtil_0
    procedure :: jm_setAnimationInterface_1 => SelectionHudPaintable_jm_setAnimationInterface_1
    procedure :: jm_getAnimationInterface_0 => SelectionHudPaintable_jm_getAnimationInterface_0
    procedure :: jm_setName_1 => SelectionHudPaintable_jm_setName_1
    procedure :: jm_getName_0 => SelectionHudPaintable_jm_getName_0
    procedure :: jm_setBasicColorP_1 => SelectionHudPaintable_jm_setBasicColorP_1
    procedure :: jm_getBasicColorP_0 => SelectionHudPaintable_jm_getBasicColorP_0
    procedure :: jm_setColor_1 => SelectionHudPaintable_jm_setColor_1
    procedure :: jm_getColor_0 => SelectionHudPaintable_jm_getColor_0
    procedure :: jm_getWidth_0 => SelectionHudPaintable_jm_getWidth_0
    procedure :: jm_setHeight_1 => SelectionHudPaintable_jm_setHeight_1
    procedure :: jm_getHeight_0 => SelectionHudPaintable_jm_getHeight_0
    procedure :: jm_getX_0 => SelectionHudPaintable_jm_getX_0
    procedure :: jm_paint_1 => SelectionHudPaintable_jm_paint_1
  end type

  ! SelectionHudPaintable used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: SelectionHudPaintable_jas_UpdateMyFontInterface
    class(SelectionHudPaintable), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => SelectionHudPaintable_jas_UpdateMyFontInterface_jm_upd_993a39a8
  end type


contains

  function SelectionHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectionHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectionHudPaintable)
      jresult => object
    class is (SelectionHudPaintable_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function SelectionHudPaintable_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(SelectionHudPaintable), target :: object
    class(SelectionHudPaintable_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SelectionHudPaintable'
    jresult%jtarget => object
  end function

  recursive subroutine SelectionHudPaintable_jas_UpdateMyFontInterface_jm_upd_993a39a8(this, j_graphics)
    class(SelectionHudPaintable_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  recursive function SelectionHudPaintable_jnew_0() result(this)
    class(SelectionHudPaintable), pointer :: this
    class(CommonButtons), pointer :: jtemp1
    class(BasicColorFactory), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(NullAnimationFactory), pointer :: jtemp4
    class(BasicColorFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SelectionHudPaintable'
    this%f_name = ''
    jtemp1 => CommonButtons_jm_getInstance_0()
    this%f_y = (jtemp1%f_STANDARD_BUTTON_SIZE + 17)
    
    this%f_updateMyFontProcessor => UpdateMyFontProcessor_jnew_1(SelectionHudPaintable_jas_UpdateMyFontInterface_jnew(this))
    this%f_myFontProcessor => this%f_updateMyFontProcessor
    
    
    
    jtemp2 => BasicColorFactory_jm_getInstance_0()
    this%f_basicColor => jtemp2%f_BLACK
    
    
    
    jtemp3 => StringUtil_jm_getInstance_0()
    this%f_name = jtemp3%f_EMPTY_STRING
    jtemp4 => NullAnimationFactory_jm_getFactoryInstance_0()
    this%f_animationInterface => jtemp4%jm_getInstance_1(0)
    jtemp5 => BasicColorFactory_jm_getInstance_0()
    this%f_backgroundColor = jtemp5%f_GREY%jm_intValue_0()
        call this%jm_update_0()
        this%f_primitiveLongUtil => PrimitiveLongUtil_jm_createPowerOfTen_1(10000)
  end function

  recursive subroutine SelectionHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(SelectionHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(CommonButtons), pointer :: j_commonButtons
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonButtons => CommonButtons_jm_getInstance_0()
        j_font => j_graphics%jm_getFont_0()
        call this%jm_setHeight_1((j_commonButtons%f_STANDARD_BUTTON_SIZE + j_font%jm_getHeight_0()))
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive subroutine SelectionHudPaintable_jm_update_0(this)
    class(SelectionHudPaintable), target :: this
    class(CommonButtons), pointer :: j_commonButtons
    class(TouchButtonLocationHelper), pointer :: j_touchButtonLocationHelper
    class(DisplayInfoSingleton), pointer :: j_displayInfoSingleton
        j_commonButtons => CommonButtons_jm_getInstance_0()
        j_touchButtonLocationHelper => TouchButtonLocationHelper_jnew_0()
        j_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
        this%f_x = (j_commonButtons%f_STANDARD_BUTTON_SIZE + j_touchButtonLocationHelper%jm_getColumnsRemainderHalf_0())
        this%f_textX = (this%jm_getX_0() + 4)
        this%f_width = (j_displayInfoSingleton%jm_getLastWidth_0() - (this%jm_getX_0() * 2))
        this%f_imageX = ((this%jm_getWidth_0() + j_touchButtonLocationHelper%jm_getColumnsRemainderHalf_0()) - 10)
        this%f_myFontProcessor => this%f_updateMyFontProcessor
  end subroutine

  recursive subroutine SelectionHudPaintable_jm_updateSelectionInfo_0(this)
    class(SelectionHudPaintable), target :: this
    continue
  end subroutine

  recursive subroutine SelectionHudPaintable_jm_updateInfo_0(this)
    class(SelectionHudPaintable), target :: this
    continue
  end subroutine

  recursive function SelectionHudPaintable_jm_getPrimitiveLongUtil_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    class(PrimitiveLongUtil), pointer :: jresult
        jresult => this%f_primitiveLongUtil
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_setAnimationInterface_1(this, j_animationInterface)
    class(SelectionHudPaintable), target :: this
    class(Animation), target, optional :: j_animationInterface
        this%f_animationInterface => j_animationInterface
  end subroutine

  recursive function SelectionHudPaintable_jm_getAnimationInterface_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    class(Animation), pointer :: jresult
        jresult => this%f_animationInterface
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_setName_1(this, j_name)
    class(SelectionHudPaintable), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function SelectionHudPaintable_jm_getName_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_setBasicColorP_1(this, j_basicColor)
    class(SelectionHudPaintable), target :: this
    class(BasicColor), target, optional :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_basicColor => j_basicColor
        call this%jm_setColor_1(j_basicColor%jm_intValue_0())
  end subroutine

  recursive function SelectionHudPaintable_jm_getBasicColorP_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_basicColor
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_setColor_1(this, j_color)
    class(SelectionHudPaintable), target :: this
    integer(4), value :: j_color
        this%f_color = j_color
  end subroutine

  recursive function SelectionHudPaintable_jm_getColor_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    integer(4) :: jresult
        jresult = this%f_color
        return
  end function

  recursive function SelectionHudPaintable_jm_getWidth_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    integer(4) :: jresult
        jresult = this%f_width
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_setHeight_1(this, j_height)
    class(SelectionHudPaintable), target :: this
    integer(4), value :: j_height
        this%f_height = j_height
  end subroutine

  recursive function SelectionHudPaintable_jm_getHeight_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    integer(4) :: jresult
        jresult = this%f_height
        return
  end function

  recursive function SelectionHudPaintable_jm_getX_0(this) result(jresult)
    class(SelectionHudPaintable), target :: this
    integer(4) :: jresult
        jresult = this%f_x
        return
  end function

  recursive subroutine SelectionHudPaintable_jm_paint_1(this, j_graphics)
    class(SelectionHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_myFontProcessor%jm_process_1(j_graphics)
        call j_graphics%jm_setColor_1(this%f_backgroundColor)
        call j_graphics%jm_drawRect_4(this%jm_getX_0(), this%f_y, this%jm_getWidth_0(), this%jm_getHeight_0())
        call j_graphics%jm_setColor_1(this%jm_getColor_0())
        call j_graphics%jm_drawString_4(this%jm_getName_0(), this%f_textX, this%f_y, 0)
  end subroutine
end module SelectionHudPaintable_m

function SelectionHudPaintable_jnew_0_jext() result(this)
  use SelectionHudPaintable_m, only: JObject, SelectionHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SelectionHudPaintable_jnew_0()
end function

