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
module BuildingLayer_m
  use JR_m
  use Graphics_m
  use ExplosionBasicSound_m
  use NullAnimationFactory_m
  use NullIndexedAnimationFactory_m
  use GroupFactory_m
  use NullRTSFormInputFactory_m
  use RTSFormInput_m
  use VisibleCellPositionsSingleton_m
  use AdvancedRTSGameLayer_m
  use AdvancedRTSPlayerLayerInterface_m
  use AdvancedRTSProperties_m
  use CollidableRTSBehavior_m
  use RTSLayerUtil_m
  use RTSPlayerLayerInterface_m
  use SelectionHudPaintable_m
  use Waypoint_m
  use TileLayerPositionIntoViewPosition_m
  use RectangleFactory_m
  use StringUtil_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AnimationInterfaceFactoryInterface_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use RotationAnimationInterfaceCompositeInterface_m
  use Direction_m
  use DirectionFactory_m
  use DamageFloaters_m
  use Health_m
  use Group_m
  use GeographicMapCellPositionAreaBase_m
  use NullPathFindingLayer_m
  use TrackingEvent_m
  use TrackingEventHandler_m
  use TrackingEventListenerInterface_m
  use Rectangle_m
  use Paintable_m
  use AllBinaryLayerManager_m
  use SecondaryPlayerQueueFactory_m
  use SelectSound_m
  use GeographicMapCellPosition_m
  use GeographicMapDirectionUtil_m
  use DropCellPositionHistory_m
  use TimeDelayHelper_m
  use BasicArrayListS_m
  use RemoteInfo_m
  use ABHashtable_m
  use RotationAnimation_m
  use SimulatedBuildingPropertiesFactory_m
  use BuildingPropertiesFactory_m
  use BuildingInfoHudPaintable_m
  use WaypointBehaviorBase_m
  use PlayerQueue_m
  implicit none

  type, extends(AdvancedRTSGameLayer) :: BuildingLayer
    integer(4) :: f_buildingLevelCost = 0
    integer(4) :: f_productivity = 0
    integer(4) :: f_efficiency = 0
    integer(4) :: f_efficiencyPerLevel = 0
    class(TrackingEvent), pointer :: f_trackingEvent => null()
    class(DamageFloaters), pointer :: f_damageFloaters => null()
    class(Paintable), pointer :: f_damageFloatersPaintableInterface => null()
    class(Paintable), pointer :: f_healthBar => null()
    class(ABHashtable), pointer :: f_pathsHashtable => null()
    logical :: f_local = .false.
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
  contains
    procedure :: jm_initVisibility_1 => BuildingLayer_jm_initVisibility_1
    procedure :: jm_construct_1 => BuildingLayer_jm_construct_1
    procedure :: jm_onMovement_1 => BuildingLayer_jm_onMovement_1
    procedure :: jm_processBuiltTick_1 => BuildingLayer_jm_processBuiltTick_1
    procedure :: jm_calculateEfficiency_0 => BuildingLayer_jm_calculateEfficiency_0
    procedure :: jm_getCost_0 => BuildingLayer_jm_getCost_0
    procedure :: jm_getDowngradeCost_0 => BuildingLayer_jm_getDowngradeCost_0
    procedure :: jm_getUpgradeCost_0 => BuildingLayer_jm_getUpgradeCost_0
    procedure :: jm_downgrade_0 => BuildingLayer_jm_downgrade_0
    procedure :: jm_upgrade_0 => BuildingLayer_jm_upgrade_0
    procedure :: jm_getBuildingLevelCost_0 => BuildingLayer_jm_getBuildingLevelCost_0
    procedure :: jm_setBuildingLevelCost_1 => BuildingLayer_jm_setBuildingLevelCost_1
    procedure :: jm_getProductivity_0 => BuildingLayer_jm_getProductivity_0
    procedure :: jm_setProductivity_1 => BuildingLayer_jm_setProductivity_1
    procedure :: jm_getEfficiency_0 => BuildingLayer_jm_getEfficiency_0
    procedure :: jm_setEfficiency_1 => BuildingLayer_jm_setEfficiency_1
    procedure :: jm_generateMoveOutOfBuildAreaPaths_0 => BuildingLayer_jm_generateMoveOutOfBuildAreaPaths_0
    procedure :: jm_getMoveOutOfBuildAreaPath_1 => BuildingLayer_jm_getMoveOutOfBuildAreaPath_1
    procedure :: jm_getEndGeographicMapCellPositionList_0 => BuildingLayer_jm_getEndGeographicMapCellPositionList_0
    procedure :: jm_shouldHandleStartSameAsEnd_0 => BuildingLayer_jm_shouldHandleStartSameAsEnd_0
    procedure :: jm_paint_1 => BuildingLayer_jm_paint_1
    procedure :: jm_damage_2 => BuildingLayer_jm_damage_2
    procedure :: jm_getDamage_1 => BuildingLayer_jm_getDamage_1
    procedure :: jm_addVisibility_0 => BuildingLayer_jm_addVisibility_0
    procedure :: jm_removeVisibility_0 => BuildingLayer_jm_removeVisibility_0
    procedure :: jm_setDestroyed_1 => BuildingLayer_jm_setDestroyed_1
    procedure :: jm_createHudPaintable_0 => BuildingLayer_jm_createHudPaintable_0
    procedure :: jm_getHudPaintable_0 => BuildingLayer_jm_getHudPaintable_0
    procedure :: jm_getType_0 => BuildingLayer_jm_getType_0
    procedure :: jm_getRotationAnimationInterface_0 => BuildingLayer_jm_getRotationAnimationInterface_0
    procedure :: jm_setFrame_1 => BuildingLayer_jm_setFrame_1
  end type

  ! BuildingLayer used as a RotationAnimationInterfaceCompositeInterface
  type, extends(RotationAnimationInterfaceCompositeInterface) :: BuildingLayer_jas_RotationAnimationInterfaceCompositeInterface
    class(BuildingLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_getRotationAnimationInterface_0 => BuildingLayer_jas_RotationAnimationInterfaceCompositeI_1c699873
    procedure :: jm_setFrame_1 => BuildingLayer_jas_RotationAnimationInterfaceCompositeI_d17588a4
  end type

  ! BuildingLayer used as a TrackingEventListenerInterface
  type, extends(TrackingEventListenerInterface) :: BuildingLayer_jas_TrackingEventListenerInterface
    class(BuildingLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_onMovement_1 => BuildingLayer_jas_TrackingEventListenerInterface_jm_on_3be8e364
  end type


contains

  function BuildingLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingLayer)
      jresult => object
    class is (BuildingLayer_jas_RotationAnimationInterfaceCompositeInterface)
      jresult => object%jtarget
    class is (BuildingLayer_jas_TrackingEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function BuildingLayer_jas_RotationAnimationInterfaceCompositeI_4322ef8b(object) result(jresult)
    class(BuildingLayer), target :: object
    class(BuildingLayer_jas_RotationAnimationInterfaceCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BuildingLayer'
    jresult%jtarget => object
  end function

  recursive function BuildingLayer_jas_RotationAnimationInterfaceCompositeI_1c699873(this) result(jresult)
    class(BuildingLayer_jas_RotationAnimationInterfaceCompositeInterface), target :: this
    class(RotationAnimation), pointer :: jresult
    jresult => this%jtarget%jm_getRotationAnimationInterface_0()
  end function

  recursive subroutine BuildingLayer_jas_RotationAnimationInterfaceCompositeI_d17588a4(this, j_index)
    class(BuildingLayer_jas_RotationAnimationInterfaceCompositeInterface), target :: this
    integer(4), value :: j_index
    call this%jtarget%jm_setFrame_1(j_index)
  end subroutine

  function BuildingLayer_jas_TrackingEventListenerInterface_jnew(object) result(jresult)
    class(BuildingLayer), target :: object
    class(BuildingLayer_jas_TrackingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BuildingLayer'
    jresult%jtarget => object
  end function

  recursive subroutine BuildingLayer_jas_TrackingEventListenerInterface_jm_on_3be8e364(this, j_trackingEvent)
    class(BuildingLayer_jas_TrackingEventListenerInterface), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    call this%jtarget%jm_onMovement_1(j_trackingEvent)
  end subroutine

  recursive function BuildingLayer_jnew_17(j_remoteInfo, j_buildingPropertiesFactory, j_advancedRTSProperties, j_groupInterface, j_rootName, j_name, j_healthInterface, j_rtsFormInput, j_animationInterfaceFactoryInterface, j_emptyAnimationInterfaceFactoryInterface, j_baseAnimationInterfaceFactoryInterface, j_buildAnimationInterfaceFactoryInterface, j_verticleBuildAnimationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_x, j_y) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(BuildingPropertiesFactory), target, optional :: j_buildingPropertiesFactory
    class(AdvancedRTSProperties), target, optional :: j_advancedRTSProperties
    type(JRef) :: j_groupInterface(:)
    character(len=*), intent(in) :: j_rootName
    character(len=*), intent(in) :: j_name
    class(Health), target, optional :: j_healthInterface
    class(RTSFormInput), target, optional :: j_rtsFormInput
    class(AnimationInterfaceFactoryInterface), target, optional :: j_animationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_emptyAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_baseAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_buildAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_verticleBuildAnimationInterfaceFactoryInterface
    class(ProceduralAnimationInterfaceFactoryInterface), target, optional :: j_proceduralAnimationInterfaceFactoryInterface
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BuildingLayer), pointer :: this
    class(WaypointBehaviorBase), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BuildingLayer'
    
    
    
    
    
    
    
    
    
    
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(3000)
        continue ! super()
        call this%jm_setCollidableInferface_1(CollidableRTSBehavior_jnew_1(.true.))
        jtemp4 => this%jm_getWaypointBehavior_0()
        call jtemp4%jm_setWaypoint_1(Waypoint_jnew_2(this, SelectSound_jm_getInstance_0()))
        this%f_damageFloaters => j_buildingPropertiesFactory%jm_getDamageFloaters_1(this)
        this%f_damageFloatersPaintableInterface => j_buildingPropertiesFactory%f_damageFloatersPaintableInterface
        this%f_healthBar => j_buildingPropertiesFactory%jm_getHealthBar_1(this)
        this%f_pathsHashtable => j_buildingPropertiesFactory%jm_getHashtable_0()
        call this%jm_setMaxLevel_1(30)
        call this%jm_setProductivity_1(1)
        call this%jm_setEfficiency_1(this%jm_calculateEfficiency_0())
        this%f_efficiencyPerLevel = j_buildingPropertiesFactory%jm_getEfficiencyPerLevel_1(this)
        this%f_efficiency = this%f_efficiencyPerLevel
        call this%jm_generateMoveOutOfBuildAreaPaths_0()
        this%f_trackingEvent => j_buildingPropertiesFactory%jm_getTrackingEvent_1(this)
  end function

  recursive function BuildingLayer_jm_createSimulated_0() result(jresult)
    class(BuildingLayer), pointer :: jresult
    class(AnimationInterfaceFactoryInterface), pointer :: j_nullAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), pointer :: j_nullIndexedAnimationInterfaceFactoryInterface
    class(GroupFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
        j_nullAnimationInterfaceFactoryInterface => NullAnimationFactory_jm_getFactoryInstance_0()
        j_nullIndexedAnimationInterfaceFactoryInterface => NullIndexedAnimationFactory_jm_getFactoryInstance_0()
        jtemp1 => GroupFactory_jm_getInstance_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult => BuildingLayer_jnew_17(RemoteInfo_jstatic_REMOTE_INFO(), SimulatedBuildingPropertiesFactory_jm_getInstance_0(), AdvancedRTSProperties_jm_createPropertiesSimulated_0(), jtemp1%f_NULL_GROUP_ARRAY, jtemp2%f_EMPTY_STRING, jtemp3%f_EMPTY_STRING, Health_jstatic_NULL_HEALTH(), NullRTSFormInputFactory_jm_getInstance_0(), j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_jm_getFactoryInstance_0(), RectangleFactory_jstatic_SINGLETON(), 0, 0)
        return
  end function

  recursive subroutine BuildingLayer_jm_initVisibility_1(this, j_rtsPlayerLayerInterface)
    class(BuildingLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AdvancedRTSPlayerLayerInterface), pointer :: j_advancedRTSPlayerLayerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_advancedRTSPlayerLayerInterface => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface)
        if (j_advancedRTSPlayerLayerInterface%jm_isLocalPlayer_0()) then
            this%f_local = .true.
            call this%jm_addVisibility_0()
        else
            this%f_local = .false.
        end if
        call this%AdvancedRTSGameLayer%jm_initVisibility_1(j_rtsPlayerLayerInterface)
  end subroutine

  recursive subroutine BuildingLayer_jm_construct_1(this, j_rtsPlayerLayerInterface)
    class(BuildingLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(TrackingEventHandler), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_construct_1(j_rtsPlayerLayerInterface)
        jtemp5 => TrackingEventHandler_jm_getInstance_0()
        call jtemp5%jm_addListenerInterface_1(this)
  end subroutine

  recursive subroutine BuildingLayer_jm_onMovement_1(this, j_trackingEvent)
    class(BuildingLayer), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    class(AdvancedRTSGameLayer), pointer :: j_layerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_layerInterface => AdvancedRTSGameLayer_jcast(j_trackingEvent%jm_getLayerInterface_0())
            associate (jstaticref1 => j_layerInterface%jm_getGroupInterface_0())
            associate (jstaticref2 => this%jm_getGroupInterface_0())
            if ((jstaticref1((0) + 1) /= jstaticref2((0) + 1))) then
                call j_layerInterface%jm_onMovementFound_1(this%f_trackingEvent)
            end if
            end associate
            end associate
  end subroutine

  recursive subroutine BuildingLayer_jm_processBuiltTick_1(this, j_allBinaryLayerManager)
    class(BuildingLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4) :: j_currentFrame
    integer(4) :: j_size
    class(Health), pointer :: jtemp6
    class(Health), pointer :: jtemp7
    class(PlayerQueue), pointer :: jtemp8
    class(Health), pointer :: jtemp9
    logical :: jsc_N88380
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => this%jm_getHealthInterface_0()
        if (jtemp6%jm_isDamaged_0()) then
            call this%jm_setAnimationInterface_1(this%f_destroyAnimationInterface)
        end if
        jtemp7 => this%jm_getHealthInterface_0()
        if ((.not. jtemp7%jm_isAlive_0())) then
            if (this%jm_isReadyForExplosion_0()) then
                j_currentFrame = this%f_destroyAnimationInterface%jm_getFrame_0()
                j_size = (this%f_destroyAnimationInterface%jm_getSize_0() - 1)
                jsc_N88380 = (j_currentFrame == j_size)
                if (jsc_N88380) then
                    jsc_N88380 = (.not. this%f_timeDelayHelper%jm_isTimeTNT_0())
                end if
                if (jsc_N88380) then
                    jtemp9 => this%jm_getHealthInterface_0()
                    if ((.not. jtemp9%jm_isAlive_0())) then
                        call this%jm_setDestroyed_1(.true.)
                    end if
                else
                    call this%f_destroyAnimationInterface%jm_nextFrame_0()
                end if
            else
                call this%jm_setAnimationInterface_1(this%f_destroyAnimationInterface)
                jtemp8 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                call jtemp8%jm_add_1(ExplosionBasicSound_jm_getInstance_0())
                call this%f_shakeListener%jm_onSmallShakeEvent_0()
                call this%f_vibration%jm_vibrate_3(this%f_duration, 0, 0)
                call this%f_timeDelayHelper%jm_setStartTimeTNT_0()
                call this%jm_setReadyForExplosion_1(.true.)
            end if
        else
            call this%AdvancedRTSGameLayer%jm_processBuiltTick_1(j_allBinaryLayerManager)
        end if
        call this%f_indexedButShouldBeRotationAnimationInterface%jm_nextFrame_0()
  end subroutine

  recursive function BuildingLayer_jm_calculateEfficiency_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_efficiencyPerLevel
        return
  end function

  recursive function BuildingLayer_jm_getCost_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
    integer(8) :: j_total
    class(RTSLayerUtil), pointer :: jtemp10
        jtemp10 => RTSLayerUtil_jm_getInstance_0()
        j_total = jtemp10%jm_getCostExponential_1(int(((this%jm_getLevel_0() * this%jm_getBuildingLevelCost_0())), 8))
        jresult = JR_l2i(j_total)
        return
  end function

  recursive function BuildingLayer_jm_getDowngradeCost_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
    integer(8) :: j_downgradeCost
    class(RTSLayerUtil), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => RTSLayerUtil_jm_getInstance_0()
        j_downgradeCost = jtemp11%jm_getCostExponential_1(int(((((this%jm_getLevel_0() - 1)) * this%jm_getBuildingLevelCost_0())), 8))
        call this%f_logUtil%jm_putF_3(('Cost: ' // JR_longString(j_downgradeCost)), this, 'getDowngradeCost')
        jresult = ((JR_l2i(j_downgradeCost) * 9) / 10)
        return
  end function

  recursive function BuildingLayer_jm_getUpgradeCost_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
    integer(8) :: j_upgradeCost
    class(RTSLayerUtil), pointer :: jtemp12
        jtemp12 => RTSLayerUtil_jm_getInstance_0()
        j_upgradeCost = jtemp12%jm_getCostExponential_1(int(((((this%jm_getLevel_0() + 1)) * this%jm_getBuildingLevelCost_0())), 8))
        jresult = JR_l2i(j_upgradeCost)
        return
  end function

  recursive subroutine BuildingLayer_jm_downgrade_0(this)
    class(BuildingLayer), target :: this
    class(Health), pointer :: jtemp13
    class(Health), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_downgrade_0()
        call this%jm_setProductivity_1((this%jm_getProductivity_0() - 1))
        call this%jm_setEfficiency_1((this%jm_getEfficiency_0() - this%jm_calculateEfficiency_0()))
        jtemp14 => this%jm_getHealthInterface_0()
        jtemp13 => this%jm_getHealthInterface_0()
        call jtemp13%jm_setMaxHealth_1((jtemp14%jm_getMaxHealth_0() - ((((this%jm_getLevel_0() + 1)) * 100))))
  end subroutine

  recursive subroutine BuildingLayer_jm_upgrade_0(this)
    class(BuildingLayer), target :: this
    class(Health), pointer :: jtemp15
    class(Health), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_upgrade_0()
        call this%jm_setProductivity_1((this%jm_getProductivity_0() + 1))
        call this%jm_setEfficiency_1((this%jm_getEfficiency_0() + this%jm_calculateEfficiency_0()))
        jtemp16 => this%jm_getHealthInterface_0()
        jtemp15 => this%jm_getHealthInterface_0()
        call jtemp15%jm_setMaxHealth_1((jtemp16%jm_getMaxHealth_0() + ((this%jm_getLevel_0() * 100))))
  end subroutine

  recursive function BuildingLayer_jm_getBuildingLevelCost_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_buildingLevelCost
        return
  end function

  recursive subroutine BuildingLayer_jm_setBuildingLevelCost_1(this, j_buildingLevelCost)
    class(BuildingLayer), target :: this
    integer(4), value :: j_buildingLevelCost
        this%f_buildingLevelCost = j_buildingLevelCost
  end subroutine

  recursive function BuildingLayer_jm_getProductivity_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_productivity
        return
  end function

  recursive subroutine BuildingLayer_jm_setProductivity_1(this, j_productivity)
    class(BuildingLayer), target :: this
    integer(4), value :: j_productivity
        this%f_productivity = j_productivity
  end subroutine

  recursive function BuildingLayer_jm_getEfficiency_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_efficiency
        return
  end function

  recursive subroutine BuildingLayer_jm_setEfficiency_1(this, j_efficiency)
    class(BuildingLayer), target :: this
    integer(4), value :: j_efficiency
        this%f_efficiency = j_efficiency
  end subroutine

  recursive subroutine BuildingLayer_jm_generateMoveOutOfBuildAreaPaths_0(this)
    class(BuildingLayer), target :: this
    class(BasicArrayList), pointer :: j_occupyList
    class(BasicArrayList), pointer :: j_surroundList
    class(Direction), pointer :: j_NO_DIRECTION
    class(GeographicMapDirectionUtil), pointer :: j_geographicMapDirectionUtil
    class(BasicArrayList), pointer :: j_pathsList
    class(GeographicMapCellPosition), pointer :: j_occupyGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_surroundGeographicMapCellPosition
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_index
    integer(4) :: j_index2
    class(DirectionFactory), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_occupyList => this%f_geographicMapCellPositionAreaBase%jm_getOccupyingGeographicMapCellPositionList_0()
        j_surroundList => this%f_geographicMapCellPositionAreaBase%jm_getSurroundingGeographicMapCellPositionList_0()
        jtemp17 => DirectionFactory_jm_getInstance_0()
        j_NO_DIRECTION => jtemp17%f_NO_DIRECTION
        j_geographicMapDirectionUtil => GeographicMapDirectionUtil_jm_getInstance_0()
        continue
        continue
        continue
        continue
        j_index2 = (j_occupyList%jm_size_0() - 1)
        do while ((j_index2 >= 0))
            j_pathsList => BasicArrayListD_jnew_0()
            j_occupyGeographicMapCellPosition => GeographicMapCellPosition_jcast(j_occupyList%jm_get_1(j_index2))
            j_index = (j_surroundList%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_surroundGeographicMapCellPosition => GeographicMapCellPosition_jcast(j_surroundList%jm_get_1(j_index))
                if ((.not. JR_same(j_geographicMapDirectionUtil%jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2(j_surroundGeographicMapCellPosition, j_occupyGeographicMapCellPosition), j_NO_DIRECTION))) then
                    j_list => BasicArrayListS_jnew_1(1)
                    jdiscardBoolean = j_list%jm_add_1(j_surroundGeographicMapCellPosition)
                    jdiscardBoolean = j_pathsList%jm_add_1(j_list)
                end if
                j_index = j_index - 1
            end do
            jdiscardRef => this%f_pathsHashtable%jm_put_2(j_occupyGeographicMapCellPosition, j_pathsList)
            j_index2 = j_index2 - 1
        end do
  end subroutine

  recursive function BuildingLayer_jm_getMoveOutOfBuildAreaPath_1(this, j_geographicMapCellPosition) result(jresult)
    class(BuildingLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_pathsList
        j_pathsList => BasicArrayList_jcast(this%f_pathsHashtable%jm_get_1(j_geographicMapCellPosition))
        jresult => j_pathsList
        return
  end function

  recursive function BuildingLayer_jm_getEndGeographicMapCellPositionList_0(this) result(jresult)
    class(BuildingLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_geographicMapCellPositionAreaBase%jm_getSurroundingGeographicMapCellPositionList_0()
        return
  end function

  recursive function BuildingLayer_jm_shouldHandleStartSameAsEnd_0(this) result(jresult)
    class(BuildingLayer), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine BuildingLayer_jm_paint_1(this, j_graphics)
    class(BuildingLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%jm_isVisible_0()) then
            call this%AdvancedRTSGameLayer%jm_paint_1(j_graphics)
            call this%f_damageFloatersPaintableInterface%jm_paint_1(j_graphics)
            call this%f_healthBar%jm_paint_1(j_graphics)
        end if
  end subroutine

  recursive subroutine BuildingLayer_jm_damage_2(this, j_damage, j_damageType)
    class(BuildingLayer), target :: this
    integer(4), value :: j_damage
    integer(4), value :: j_damageType
    class(Health), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_damage_2(j_damage, j_damageType)
        call this%f_damageFloaters%jm_add_1(j_damage)
        if ((j_damage > 0)) then
            jtemp18 => this%jm_getHealthInterface_0()
        call jtemp18%jm_damage_1(j_damage)
        end if
  end subroutine

  recursive function BuildingLayer_jm_getDamage_1(this, j_damageType) result(jresult)
    class(BuildingLayer), target :: this
    integer(4), value :: j_damageType
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive subroutine BuildingLayer_jm_addVisibility_0(this)
    class(BuildingLayer), target :: this
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_occupyList
    class(BasicArrayList), pointer :: j_surroundList
    class(VisibleCellPositionsSingleton), pointer :: jtemp19
    class(VisibleCellPositionsSingleton), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionArea => this%f_geographicMapCellPositionAreaBase
        j_occupyList => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        jtemp19 => VisibleCellPositionsSingleton_jm_getInstance_0()
        call jtemp19%jm_addStationaryCellPositions_1(j_occupyList)
        j_surroundList => j_geographicMapCellPositionArea%jm_getSurroundingGeographicMapCellPositionList_0()
        jtemp20 => VisibleCellPositionsSingleton_jm_getInstance_0()
        call jtemp20%jm_addStationaryCellPositions_1(j_surroundList)
  end subroutine

  recursive subroutine BuildingLayer_jm_removeVisibility_0(this)
    class(BuildingLayer), target :: this
    class(BasicArrayList), pointer :: j_occupyList
    class(BasicArrayList), pointer :: j_surroundList
    class(VisibleCellPositionsSingleton), pointer :: jtemp21
    class(VisibleCellPositionsSingleton), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_occupyList => this%f_geographicMapCellPositionAreaBase%jm_getOccupyingGeographicMapCellPositionList_0()
        jtemp21 => VisibleCellPositionsSingleton_jm_getInstance_0()
        call jtemp21%jm_removeStationaryCellPositions_1(j_occupyList)
        j_surroundList => this%f_geographicMapCellPositionAreaBase%jm_getSurroundingGeographicMapCellPositionList_0()
        jtemp22 => VisibleCellPositionsSingleton_jm_getInstance_0()
        call jtemp22%jm_removeStationaryCellPositions_1(j_surroundList)
  end subroutine

  recursive subroutine BuildingLayer_jm_setDestroyed_1(this, j_destroyed)
    class(BuildingLayer), target :: this
    logical, value :: j_destroyed
    integer(4) :: j_damage
    class(DropCellPositionHistory), pointer :: jtemp23
    class(TrackingEventHandler), pointer :: jtemp24
    class(Health), pointer :: jtemp25
    class(Health), pointer :: jtemp26
    class(PlayerQueue), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_setDestroyed_1(j_destroyed)
        if (this%jm_isDestroyed_0()) then
            jtemp23 => DropCellPositionHistory_jm_getInstance_0()
            call jtemp23%jm_removeAll_1(this)
            jtemp24 => TrackingEventHandler_jm_getInstance_0()
            call jtemp24%jm_removeListener_1(this)
            if (this%f_local) then
                call this%jm_removeVisibility_0()
            end if
            jtemp25 => this%jm_getHealthInterface_0()
            if ((.not. jtemp25%jm_isAlive_0())) then
                jtemp26 => this%jm_getHealthInterface_0()
                j_damage = jtemp26%jm_getMaxHealth_0()
                if ((j_damage > 10)) then
                    jtemp27 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                    call jtemp27%jm_add_1(ExplosionBasicSound_jm_getInstance_0())
                    if ((j_damage < 100)) then
                        call this%f_shakeListener%jm_onSmallShakeEvent_0()
                        call this%f_vibration%jm_vibrate_3(this%f_duration, 0, 0)
                    else if ((j_damage < 1000)) then
                        call this%f_shakeListener%jm_onMediumShakeEvent_0()
                        call this%f_vibration%jm_vibrate_3((this%f_duration * 2), 0, 0)
                    else if ((j_damage < 3000)) then
                        call this%f_shakeListener%jm_onLargeShakeEvent_0()
                        call this%f_vibration%jm_vibrate_3((this%f_duration * 4), 0, 0)
                    end if
                end if
            end if
        end if
  end subroutine

  recursive function BuildingLayer_jm_createHudPaintable_0(this) result(jresult)
    class(BuildingLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(BuildingInfoHudPaintable), pointer :: j_buildingInfoHudPaintable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buildingInfoHudPaintable => BuildingInfoHudPaintable_jm_getInstance_0()
        call j_buildingInfoHudPaintable%jm_setBasicColorP_1(this%f_allBinaryGameLayerManagerP%jm_getForegroundBasicColor_0())
        call j_buildingInfoHudPaintable%jm_setRtsLayer_1(this)
        jresult => j_buildingInfoHudPaintable
        return
  end function

  recursive function BuildingLayer_jm_getHudPaintable_0(this) result(jresult)
    class(BuildingLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(BuildingInfoHudPaintable), pointer :: j_buildingInfoHudPaintable
        j_buildingInfoHudPaintable => BuildingInfoHudPaintable_jm_getInstance_0()
        jresult => j_buildingInfoHudPaintable
        return
  end function

  recursive function BuildingLayer_jm_getType_0(this) result(jresult)
    class(BuildingLayer), target :: this
    integer(4) :: jresult
        jresult = BuildingLayer_jm_getStaticType_0()
        return
  end function

  recursive function BuildingLayer_jm_getStaticType_0() result(jresult)
    integer(4) :: jresult
        jresult = 2
        return
  end function

  recursive function BuildingLayer_jm_getRotationAnimationInterface_0(this) result(jresult)
    class(BuildingLayer), target :: this
    class(RotationAnimation), pointer :: jresult
        jresult => this%AdvancedRTSGameLayer%jm_getRotationAnimationInterface_0()
        return
  end function

  recursive subroutine BuildingLayer_jm_setFrame_1(this, j_index)
    class(BuildingLayer), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_setFrame_1(j_index)
  end subroutine
end module BuildingLayer_m

