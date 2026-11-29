! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.building
module BuildingInfoHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use NumberStringHud_m
  use NumberStringHudFactory_m
  use SelectionHudPaintable_m
  use CommonStrings_m
  use LogUtil_m
  use BasicHudFactory_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  use BasicColor_m
  use MyFontProcessor_m
  use MathUtil_m
  use BuildingLayer_m
  use Animation_m
  use Health_m
  implicit none

  type, extends(SelectionHudPaintable) :: BuildingInfoHudPaintable
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_HEALTH
    class(NumberStringHud), pointer :: f_productivityHud => null()
    class(NumberStringHud), pointer :: f_efficiencyHud => null()
    class(NumberStringHud), pointer :: f_healthHud => null()
    class(NumberStringHud), pointer :: f_maxHealthHud => null()
    class(PathFindingLayerInterface), pointer :: f_rtsLayer => null()
    integer(4) :: f_currentHealth = 0
  contains
    procedure :: jm_updateMeasurement_1 => BuildingInfoHudPaintable_jm_updateMeasurement_1
    procedure :: jm_setBasicColorP_1 => BuildingInfoHudPaintable_jm_setBasicColorP_1
    procedure :: jm_paint_1 => BuildingInfoHudPaintable_jm_paint_1
    procedure :: jm_updateSelectionInfo_0 => BuildingInfoHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_setRtsLayer_1 => BuildingInfoHudPaintable_jm_setRtsLayer_1
  end type

  class(BuildingInfoHudPaintable), pointer, save :: BuildingInfoHudPaintable_jcell_instance => null()
  logical, save :: BuildingInfoHudPaintable_jset_instance = .false.

contains

  function BuildingInfoHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingInfoHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingInfoHudPaintable)
      jresult => object
    end select
  end function

  function BuildingInfoHudPaintable_jstatic_instance() result(jresult)
    class(BuildingInfoHudPaintable), pointer :: jresult
    if (.not. BuildingInfoHudPaintable_jset_instance) then
      BuildingInfoHudPaintable_jset_instance = .true.
      BuildingInfoHudPaintable_jcell_instance => BuildingInfoHudPaintable_jnew_0()
    end if
    jresult => BuildingInfoHudPaintable_jcell_instance
  end function

  subroutine BuildingInfoHudPaintable_jsetstatic_instance(jvalue)
    class(BuildingInfoHudPaintable), target, optional :: jvalue
    BuildingInfoHudPaintable_jset_instance = .true.
    if (present(jvalue)) then
      BuildingInfoHudPaintable_jcell_instance => jvalue
    else
      BuildingInfoHudPaintable_jcell_instance => null()
    end if
  end subroutine

  recursive function BuildingInfoHudPaintable_jnew_0() result(this)
    class(BuildingInfoHudPaintable), pointer :: this
    class(NumberStringHudFactory), pointer :: j_numberStringHudFactory
    class(NumberStringHud), pointer :: j_productivityHud
    class(NumberStringHud), pointer :: j_efficiencyHud
    class(NumberStringHud), pointer :: j_healthHud
    class(NumberStringHud), pointer :: j_maxHealthHud
    class(BasicHudFactory), pointer :: j_basicHudFactory
    class(BasicColor), pointer :: j_basicColor
    integer(4) :: j_textX
    integer(4) :: j_y
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BuildingInfoHudPaintable'
    this%f_HEALTH = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_HEALTH = 'Health:'
    
    
    
    
    this%f_rtsLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
    this%f_currentHealth = 0
        j_numberStringHudFactory => NumberStringHudFactory_jm_getInstance_0()
        j_productivityHud => j_numberStringHudFactory%f_NULL_NUMBER_STRING_HUD
        j_efficiencyHud => j_numberStringHudFactory%f_NULL_NUMBER_STRING_HUD
        j_healthHud => j_numberStringHudFactory%f_NULL_NUMBER_STRING_HUD
        j_maxHealthHud => j_numberStringHudFactory%f_NULL_NUMBER_STRING_HUD
        continue ! try
            j_basicHudFactory => BasicHudFactory_jm_getInstance_0()
            j_basicColor => this%jm_getBasicColorP_0()
            j_textX = this%f_textX
            j_y = this%f_y
            j_productivityHud => BuildingNumberHud_jnew_9('Productivity:', 999, j_basicHudFactory, j_basicColor, j_textX, j_y, 1, 0, .true.)
            j_efficiencyHud => BuildingNumberHud_jnew_9('Efficiency:', 999, j_basicHudFactory, j_basicColor, j_textX, j_y, 2, 0, .false.)
            j_healthHud => BuildingNumberHud_jnew_9(this%f_HEALTH, 99999, j_basicHudFactory, j_basicColor, j_textX, j_y, 3, 0, .true.)
            j_maxHealthHud => BuildingNumberHud_jnew_9('/ ', 99999, j_basicHudFactory, j_basicColor, j_textX, j_y, 3, (len(this%f_HEALTH) + 1), .false.)
        this%f_productivityHud => j_productivityHud
        this%f_efficiencyHud => j_efficiencyHud
        this%f_healthHud => j_healthHud
        this%f_maxHealthHud => j_maxHealthHud
  end function

  recursive function BuildingInfoHudPaintable_jm_getInstance_0() result(jresult)
    class(BuildingInfoHudPaintable), pointer :: jresult
        jresult => BuildingInfoHudPaintable_jstatic_instance()
        return
  end function

  recursive subroutine BuildingInfoHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(BuildingInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    integer(4) :: j_totalLength
    class(MathUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_font => j_graphics%jm_getFont_0()
        jtemp1 => MathUtil_jm_getInstance_0()
        j_totalLength = (len(this%f_HEALTH) + jtemp1%jm_getTotalDigits_1(this%f_currentHealth))
        call this%f_maxHealthHud%jm_setX_1((this%f_textX + MyFontProcessor_jm_defaultStringWidth_2(j_font, j_totalLength)))
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive subroutine BuildingInfoHudPaintable_jm_setBasicColorP_1(this, j_basicColor)
    class(BuildingInfoHudPaintable), target :: this
    class(BasicColor), target, optional :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_setBasicColorP_1(j_basicColor)
        call this%f_productivityHud%jm_setBasicColorP_1(j_basicColor)
        call this%f_efficiencyHud%jm_setBasicColorP_1(j_basicColor)
        call this%f_healthHud%jm_setBasicColorP_1(j_basicColor)
        call this%f_maxHealthHud%jm_setBasicColorP_1(j_basicColor)
  end subroutine

  recursive subroutine BuildingInfoHudPaintable_jm_paint_1(this, j_graphics)
    class(BuildingInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Animation), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_paint_1(j_graphics)
        call this%f_myFontProcessor%jm_process_1(j_graphics)
        call this%f_productivityHud%jm_paint_1(j_graphics)
        call this%f_efficiencyHud%jm_paint_1(j_graphics)
        call this%f_healthHud%jm_paint_1(j_graphics)
        call this%f_maxHealthHud%jm_paint_1(j_graphics)
        jtemp2 => this%jm_getAnimationInterface_0()
        call jtemp2%jm_paintXY_3(j_graphics, this%f_imageX, this%f_y)
  end subroutine

  recursive subroutine BuildingInfoHudPaintable_jm_updateSelectionInfo_0(this)
    class(BuildingInfoHudPaintable), target :: this
    class(BuildingLayer), pointer :: j_buildingLayer
    class(Health), pointer :: jtemp3
    class(Health), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buildingLayer => BuildingLayer_jcast(this%f_rtsLayer)
        call this%jm_setName_1(j_buildingLayer%jm_getName_0())
        call this%jm_setAnimationInterface_1(j_buildingLayer%jm_getVerticleBuildAnimationInterface_0())
        call this%f_productivityHud%jm_set_1(j_buildingLayer%jm_getProductivity_0())
        call this%f_efficiencyHud%jm_set_1((j_buildingLayer%jm_getEfficiency_0() / 100))
        jtemp3 => j_buildingLayer%jm_getHealthInterface_0()
        this%f_currentHealth = jtemp3%jm_getHealth_0()
        call this%f_healthHud%jm_set_1(this%f_currentHealth)
        this%f_myFontProcessor => this%f_updateMyFontProcessor
        jtemp4 => j_buildingLayer%jm_getHealthInterface_0()
        call this%f_maxHealthHud%jm_set_1(jtemp4%jm_getMaxHealth_0())
  end subroutine

  recursive subroutine BuildingInfoHudPaintable_jm_setRtsLayer_1(this, j_rtsLayer)
    class(BuildingInfoHudPaintable), target :: this
    class(PathFindingLayerInterface), target, optional :: j_rtsLayer
        this%f_rtsLayer => j_rtsLayer
  end subroutine
end module BuildingInfoHudPaintable_m

function BuildingInfoHudPaintable_jnew_0_jext() result(this)
  use BuildingInfoHudPaintable_m, only: JObject, BuildingInfoHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BuildingInfoHudPaintable_jnew_0()
end function

