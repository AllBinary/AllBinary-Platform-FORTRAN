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
module UpgradableRTSLayerHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use CollidableDestroyableDamageableLayer_m
  use CharArrayFactory_m
  use DisplayInfoSingleton_m
  use MyFontProcessor_m
  use CommonButtons_m
  use SelectionHudPaintable_m
  use RTSLayerCompositePaintable_m
  use UpgradableWideRTSLayerPaintable_m
  use RTSLayer_m
  use PrimitiveLongUtil_m
  use Animation_m
  implicit none

  type, extends(SelectionHudPaintable) :: UpgradableRTSLayerHudPaintable
    character(len=:), allocatable :: f_PERCENT
    class(CollidableDestroyableDamageableLayer), pointer :: f_rtsLayer => null()
    integer(4) :: f_costY = 0
    integer(4) :: f_costY1 = 0
    integer(4) :: f_percentCompleteX2 = 0
    class(RTSLayerCompositePaintable), pointer :: f_rtsLayerCompositePaintableLateInit => null()
    integer(4) :: f_charHeight = 0
    integer(4) :: f_charWidth = 0
    integer(4) :: f_percentComplete = 0
    integer(4) :: f_percentCompleteX = 0
    integer(4), allocatable :: f_percentCompleteArray(:)
    integer(4) :: f_currentTotalDigits = 0
  contains
    procedure :: jm_updateMeasurement_1 => UpgradableRTSLayerHudPaintable_jm_updateMeasurement_1
    procedure :: jm_update_0 => UpgradableRTSLayerHudPaintable_jm_update_0
    procedure :: jm_updateSelectionInfo_0 => UpgradableRTSLayerHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_updateInfo_0 => UpgradableRTSLayerHudPaintable_jm_updateInfo_0
    procedure :: jm_paint_1 => UpgradableRTSLayerHudPaintable_jm_paint_1
    procedure :: jm_setRtsLayer_1 => UpgradableRTSLayerHudPaintable_jm_setRtsLayer_1
    procedure :: jm_getRtsLayer_0 => UpgradableRTSLayerHudPaintable_jm_getRtsLayer_0
  end type

  class(UpgradableRTSLayerHudPaintable), pointer, save :: UpgradableRTSLayerHudPaintable_jcell_instance => null()
  logical, save :: UpgradableRTSLayerHudPaintable_jset_instance = .false.

contains

  function UpgradableRTSLayerHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpgradableRTSLayerHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpgradableRTSLayerHudPaintable)
      jresult => object
    end select
  end function

  function UpgradableRTSLayerHudPaintable_jstatic_instance() result(jresult)
    class(UpgradableRTSLayerHudPaintable), pointer :: jresult
    if (.not. UpgradableRTSLayerHudPaintable_jset_instance) then
      UpgradableRTSLayerHudPaintable_jset_instance = .true.
      UpgradableRTSLayerHudPaintable_jcell_instance => UpgradableRTSLayerHudPaintable_jnew_0()
    end if
    jresult => UpgradableRTSLayerHudPaintable_jcell_instance
  end function

  subroutine UpgradableRTSLayerHudPaintable_jsetstatic_instance(jvalue)
    class(UpgradableRTSLayerHudPaintable), target, optional :: jvalue
    UpgradableRTSLayerHudPaintable_jset_instance = .true.
    if (present(jvalue)) then
      UpgradableRTSLayerHudPaintable_jcell_instance => jvalue
    else
      UpgradableRTSLayerHudPaintable_jcell_instance => null()
    end if
  end subroutine

  recursive function UpgradableRTSLayerHudPaintable_jnew_0() result(this)
    class(UpgradableRTSLayerHudPaintable), pointer :: this
    class(CharArrayFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UpgradableRTSLayerHudPaintable'
    this%f_PERCENT = ''
    this%f_PERCENT = '%'
    this%f_rtsLayer => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
    
    
    
    
    
    
    
    
    jtemp1 => CharArrayFactory_jm_getInstance_0()
    this%f_percentCompleteArray = jtemp1%jm_getZeroCharArray_0()
    
        continue
  end function

  recursive function UpgradableRTSLayerHudPaintable_jm_getInstance_0() result(jresult)
    class(UpgradableRTSLayerHudPaintable), pointer :: jresult
        jresult => UpgradableRTSLayerHudPaintable_jstatic_instance()
        return
  end function

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_updateMeasurement_1(j_graphics)
        j_font => j_graphics%jm_getFont_0()
        this%f_charHeight = j_font%jm_getHeight_0()
        this%f_charWidth = MyFontProcessor_jm_defaultCharWidth_1(j_font)
  end subroutine

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_update_0(this)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(CommonButtons), pointer :: j_commonButtons
    class(DisplayInfoSingleton), pointer :: j_displayInfoSingleton
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_update_0()
        j_commonButtons => CommonButtons_jm_getInstance_0()
        this%f_costY = ((this%f_y + j_commonButtons%f_STANDARD_BUTTON_SIZE))
        this%f_costY1 = (((this%f_y + j_commonButtons%f_STANDARD_BUTTON_SIZE) - this%f_charHeight))
        this%f_percentCompleteX2 = ((this%f_imageX + j_commonButtons%f_STANDARD_BUTTON_SIZE) - this%f_charWidth)
        j_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
        if ((j_displayInfoSingleton%jm_getLastWidth_0() > 320)) then
            this%f_rtsLayerCompositePaintableLateInit => UpgradableWideRTSLayerPaintable_jnew_1(this)
        else
            this%f_rtsLayerCompositePaintableLateInit => RTSLayerCompositePaintable_jnew_1(this)
        end if
  end subroutine

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_updateSelectionInfo_0(this)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(RTSLayer), pointer :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rtsLayer => RTSLayer_jcast(this%jm_getRtsLayer_0())
        call this%f_rtsLayerCompositePaintableLateInit%jm_update_1(j_rtsLayer)
        call this%jm_setAnimationInterface_1(j_rtsLayer%jm_getVerticleBuildAnimationInterface_0())
        call this%jm_setName_1(j_rtsLayer%jm_getName_0())
  end subroutine

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_updateInfo_0(this)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(RTSLayer), pointer :: j_rtsLayer
    class(PrimitiveLongUtil), pointer :: jtemp2
    class(PrimitiveLongUtil), pointer :: jtemp3
        j_rtsLayer => RTSLayer_jcast(this%jm_getRtsLayer_0())
        this%f_percentComplete = j_rtsLayer%jm_getPercentComplete_0()
        if ((this%f_percentComplete < 10)) then
            this%f_percentCompleteX = 32
        else if ((this%f_percentComplete < 100)) then
            this%f_percentCompleteX = 24
        else
            this%f_percentCompleteX = 16
        end if
        jtemp2 => this%jm_getPrimitiveLongUtil_0()
        this%f_percentCompleteArray = jtemp2%jm_getCharArray_1(this%f_percentComplete)
        jtemp3 => this%jm_getPrimitiveLongUtil_0()
        this%f_currentTotalDigits = jtemp3%jm_getCurrentTotalDigits_0()
  end subroutine

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_paint_1(this, j_graphics)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Animation), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_paint_1(j_graphics)
        call this%f_rtsLayerCompositePaintableLateInit%jm_paint_1(j_graphics)
        call j_graphics%jm_drawChars_6(this%f_percentCompleteArray, 0, this%f_currentTotalDigits, (this%f_imageX + this%f_percentCompleteX), this%f_costY, 0)
        call j_graphics%jm_drawString_4(this%f_PERCENT, this%f_percentCompleteX2, this%f_costY, 0)
        jtemp4 => this%jm_getAnimationInterface_0()
        call jtemp4%jm_paintXY_3(j_graphics, this%f_imageX, this%f_y)
  end subroutine

  recursive subroutine UpgradableRTSLayerHudPaintable_jm_setRtsLayer_1(this, j_rtsLayer)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
        this%f_rtsLayer => j_rtsLayer
  end subroutine

  recursive function UpgradableRTSLayerHudPaintable_jm_getRtsLayer_0(this) result(jresult)
    class(UpgradableRTSLayerHudPaintable), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        jresult => this%f_rtsLayer
        return
  end function
end module UpgradableRTSLayerHudPaintable_m

function UpgradableRTSLayerHudPaintable_jnew_0_jext() result(this)
  use UpgradableRTSLayerHudPaintable_m, only: JObject, UpgradableRTSLayerHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UpgradableRTSLayerHudPaintable_jnew_0()
end function

