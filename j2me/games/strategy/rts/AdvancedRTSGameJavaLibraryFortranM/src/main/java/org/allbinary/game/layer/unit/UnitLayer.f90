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
! package org.allbinary.game.layer.unit
module UnitLayer_m
  use JR_m
  use Canvas_m
  use Graphics_m
  use J2MEUtil_m
  use ExplosionBasicSound_m
  use Animation_m
  use AnimationInterfaceFactoryInterface_m
  use FeaturedAnimationInterfaceFactoryInterfaceFactory_m
  use IndexedAnimation_m
  use NullAnimationFactory_m
  use NullIndexedAnimationFactory_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use RotationAnimation_m
  use CaptionAnimationHelper_m
  use CaptionAnimationHelperBase_m
  use AdjustedCircleAnimation_m
  use Direction_m
  use DamageFloaters_m
  use PtsDamageFloaters_m
  use WeaponProperties_m
  use Features_m
  use GameFeatureFactory_m
  use BasicHudFactory_m
  use Health_m
  use HealthBar_m
  use HealthBarTwodAnimation_m
  use Group_m
  use GroupCommonFactory_m
  use GameKeyEvent_m
  use GameKeyEventFactory_m
  use GameKeyEventUtil_m
  use VisibleCellPositionsSingleton_m
  use WaypointRTSFormInput_m
  use AdvancedRTSGameLayer_m
  use AdvancedRTSProperties_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use LayerCaptionResources_m
  use LinePathRelativeAnimation_m
  use PathAnimation_m
  use PathFindingLayerInterface_m
  use RTSLayer2LogHelper_m
  use RTSLayer2SelectedLogHelper_m
  use RTSLayerEvent_m
  use RTSLayerHudPaintable_m
  use RTSLayerLogHelper_m
  use RTSLayerSelectedLogHelper_m
  use RTSPlayerLayerInterface_m
  use SelectionHudPaintable_m
  use SensorActionFactory_m
  use SteeringVisitor_m
  use TiledLayerUtil_m
  use VehicleFrictionProperties_m
  use VehicleProperties_m
  use WaypointBehaviorBase_m
  use BuildingLayer_m
  use BuildingEventHandler_m
  use BuildingEventListenerInterface_m
  use CapitalEvent_m
  use CapitalEventHandlerFactory_m
  use LayerPartialCellPositionsUtil_m
  use SpecialDownGameInputProcessor_m
  use SpecialFireGameInputProcessor_m
  use SpecialLeftGameInputProcessor_m
  use SpecialRightGameInputProcessor_m
  use SpecialUpGameInputProcessor_m
  use MultipassNoCacheWaypoint_m
  use NoCacheWaypoint_m
  use WaypointBase_m
  use WaypointEventHandlerFactory_m
  use RemoteInfo_m
  use BasicWeaponPart_m
  use SalvoInterface_m
  use VelocityProperties_m
  use TrackingEvent_m
  use TrackingEventHandler_m
  use TrackingEventListenerInterface_m
  use CellPositionFactory_m
  use GPoint_m
  use Rectangle_m
  use BasicColorFactory_m
  use NullPaintable_m
  use Paintable_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use ABLayer_m
  use LayerInterfaceFactoryInterface_m
  use StdUtil_m
  use BasicDecimal_m
  use SmallIntegerSingletonFactory_m
  use AngleFactory_m
  use AngleInfo_m
  use FrameUtil_m
  use LayerDistanceUtil_m
  use NamedAngle_m
  use AttackSound_m
  use SecondaryPlayerQueueFactory_m
  use Sound_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use SimpleGeographicMapCellPositionFactory_m
  use DropCellPositionHistory_m
  use RaceTrackGeographicMap_m
  use CommonPhoneStrings_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListS_m
  use ViewPositionBase_m
  use Integer_m
  use CollidableUnitBehavior_m
  use UnitWaypointBehavior2_m
  use UnitWaypointBehavior_m
  use WaypointEventHandler_m
  use PlayerQueue_m
  use Angle_m
  use CapitalEventHandler_m
  implicit none

  type, extends(AdvancedRTSGameLayer) :: UnitLayer
    class(BasicColorFactory), pointer :: f_basicColorFactory => null()
    class(GroupCommonFactory), pointer :: f_groupCommonFactory => null()
    class(LayerPartialCellPositionsUtil), pointer :: f_layerPartialCellPositionsUtil => null()
    class(AngleFactory), pointer :: f_angleFactory => null()
    class(CellPositionFactory), pointer :: f_cellPositionFactory => null()
    integer(4) :: f_maxResourceLoad = 0
    class(VehicleProperties), pointer :: f_vehicleProperties => null()
    class(BasicDecimal), pointer :: f_accelerationBasicDecimal => null()
    class(BasicDecimal), pointer :: f_decelerationBasicDecimal => null()
    class(TrackingEvent), pointer :: f_trackingEvent => null()
    class(DamageFloaters), pointer :: f_damageFloaters => null()
    class(Paintable), pointer :: f_damageFloatersPaintableInterface => null()
    class(Paintable), pointer :: f_healthBar => null()
    class(Sound), pointer :: f_moveSoundInterface => null()
    class(RotationAnimation), pointer :: f_initResourceAnimation => null()
    class(IndexedAnimation), pointer :: f_resourceAnimation => null()
    class(PathAnimation), pointer :: f_initPathAnimation => null()
    class(Animation), pointer :: f_pathAnimation => null()
    class(CaptionAnimationHelperBase), pointer :: f_captionAnimationHelper => null()
    class(RotationAnimation), pointer :: f_decalAnimation => null()
    class(LayerInterfaceFactoryInterface), pointer :: f_waypointLayerInterfaceFactoryInterface => null()
    integer(4) :: f_resourceLoad = 0
    integer(4) :: f_weaponRange = 0
    class(RTSLayerLogHelper), pointer :: f_rtsLogHelper => null()
    class(RotationAnimation), pointer :: f_rotationAnimationInterfaceP => null()
    class(NamedAngle), pointer :: f_movementAngle => null()
    class(GeographicMapCellPosition), pointer :: f_steeringInsideGeographicMapCellPosition => null()
    class(BasicArrayList), pointer :: f_sensorGeographicMapCellPositionList => null()
    class(CapitalEvent), pointer :: f_CAPITAL_EVENT => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => UnitLayer_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_updateWaypointBehavior_1 => UnitLayer_jm_updateWaypointBehavior_1
    procedure :: jm_construct_1 => UnitLayer_jm_construct_1
    procedure :: jm_updateSensorGeographicMapCellPositionList_0 => UnitLayer_jm_updateSensorGeographicMapCellPositionList_0
    procedure :: jm_getSensorGeographicMapCellPositionList_0 => UnitLayer_jm_getSensorGeographicMapCellPositionList_0
    procedure :: jm_select_0 => UnitLayer_jm_select_0
    procedure :: jm_deselect_0 => UnitLayer_jm_deselect_0
    procedure :: jm_setSelected_1 => UnitLayer_jm_setSelected_1
    procedure :: jm_setClosestGeographicMapCellHistory_1 => UnitLayer_jm_setClosestGeographicMapCellHistory_1
    procedure :: jm_init_2 => UnitLayer_jm_init_2
    procedure :: jm_onMovement_1 => UnitLayer_jm_onMovement_1
    procedure :: jm_onMovementFound_1 => UnitLayer_jm_onMovementFound_1
    procedure :: jm_initRangeHack_0 => UnitLayer_jm_initRangeHack_0
    procedure :: jm_processBuiltTick_1 => UnitLayer_jm_processBuiltTick_1
    procedure :: jm_teleportTo_1 => UnitLayer_jm_teleportTo_1
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => UnitLayer_jm_getCurrentGeographicMapCellPosition_0
    procedure :: jm_fire_2 => UnitLayer_jm_fire_2
    procedure :: jm_left_0 => UnitLayer_jm_left_0
    procedure :: jm_right_0 => UnitLayer_jm_right_0
    procedure :: jm_down_0 => UnitLayer_jm_down_0
    procedure :: jm_up_0 => UnitLayer_jm_up_0
    procedure :: jm_initInputProcessors_0 => UnitLayer_jm_initInputProcessors_0
    procedure :: jm_processInput_1 => UnitLayer_jm_processInput_1
    procedure :: jm_accelerate_1 => UnitLayer_jm_accelerate_1
    procedure :: jm_fireAll_1 => UnitLayer_jm_fireAll_1
    procedure :: jm_downgrade_0 => UnitLayer_jm_downgrade_0
    procedure :: jm_upgrade_0 => UnitLayer_jm_upgrade_0
    procedure :: jm_groundFriction_0 => UnitLayer_jm_groundFriction_0
    procedure :: jm_trackTo_1 => UnitLayer_jm_trackTo_1
    procedure :: jm_trackToDXY_2 => UnitLayer_jm_trackToDXY_2
    procedure :: jm_turnTo_3 => UnitLayer_jm_turnTo_3
    procedure :: jm_handleDeltalX_2 => UnitLayer_jm_handleDeltalX_2
    procedure :: jm_handleDeltalY_2 => UnitLayer_jm_handleDeltalY_2
    procedure :: jm_trackToDXYTargetAngle_3 => UnitLayer_jm_trackToDXYTargetAngle_3
    procedure :: jm_fireOrMove_0 => UnitLayer_jm_fireOrMove_0
    procedure :: jm_move_0 => UnitLayer_jm_move_0
    procedure :: jm_allStop_0 => UnitLayer_jm_allStop_0
    procedure :: jm_paint_1 => UnitLayer_jm_paint_1
    procedure :: jm_onBuildingEvent_1 => UnitLayer_jm_onBuildingEvent_1
    procedure :: jm_getVehicleProperties_0 => UnitLayer_jm_getVehicleProperties_0
    procedure :: jm_damage_2 => UnitLayer_jm_damage_2
    procedure :: jm_getDamage_1 => UnitLayer_jm_getDamage_1
    procedure :: jm_setDestroyed_1 => UnitLayer_jm_setDestroyed_1
    procedure :: jm_getLoad_0 => UnitLayer_jm_getLoad_0
    procedure :: jm_clearResourceAnimation_0 => UnitLayer_jm_clearResourceAnimation_0
    procedure :: jm_setLoad_1 => UnitLayer_jm_setLoad_1
    procedure :: jm_addLoad_1 => UnitLayer_jm_addLoad_1
    procedure :: jm_handleCost_1 => UnitLayer_jm_handleCost_1
    procedure :: jm_createHudPaintable_0 => UnitLayer_jm_createHudPaintable_0
    procedure :: jm_getHudPaintable_0 => UnitLayer_jm_getHudPaintable_0
    procedure :: jm_getType_0 => UnitLayer_jm_getType_0
    procedure :: jm_getUnitWaypointBehavior_0 => UnitLayer_jm_getUnitWaypointBehavior_0
    procedure :: jm_getTrackingEvent_0 => UnitLayer_jm_getTrackingEvent_0
    procedure :: jm_getCaptionAnimationHelper_0 => UnitLayer_jm_getCaptionAnimationHelper_0
    procedure :: jm_isSelfUpgradeable_0 => UnitLayer_jm_isSelfUpgradeable_0
    procedure :: jm_getMaxResourceLoad_0 => UnitLayer_jm_getMaxResourceLoad_0
  end type

  ! UnitLayer used as a BuildingEventListenerInterface
  type, extends(BuildingEventListenerInterface) :: UnitLayer_jas_BuildingEventListenerInterface
    class(UnitLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_onBuildingEvent_1 => UnitLayer_jas_BuildingEventListenerInterface_jm_onBuil_dd3778a8
  end type

  ! UnitLayer used as a TrackingEventListenerInterface
  type, extends(TrackingEventListenerInterface) :: UnitLayer_jas_TrackingEventListenerInterface
    class(UnitLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_onMovement_1 => UnitLayer_jas_TrackingEventListenerInterface_jm_onMovement_1
  end type

  class(BasicArrayList), pointer, save :: UnitLayer_jcell_partialPositionList => null()
  logical, save :: UnitLayer_jset_partialPositionList = .false.
  integer(4), save :: UnitLayer_jcell_SENSOR_RANGE_MULTIPLIER
  logical, save :: UnitLayer_jset_SENSOR_RANGE_MULTIPLIER = .false.
  character(len=:), allocatable, save :: UnitLayer_jcell_MOVE
  logical, save :: UnitLayer_jset_MOVE = .false.

contains

  function UnitLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitLayer)
      jresult => object
    class is (UnitLayer_jas_BuildingEventListenerInterface)
      jresult => object%jtarget
    class is (UnitLayer_jas_TrackingEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function UnitLayer_jas_BuildingEventListenerInterface_jnew(object) result(jresult)
    class(UnitLayer), target :: object
    class(UnitLayer_jas_BuildingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UnitLayer'
    jresult%jtarget => object
  end function

  recursive subroutine UnitLayer_jas_BuildingEventListenerInterface_jm_onBuil_dd3778a8(this, j_event)
    class(UnitLayer_jas_BuildingEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    call this%jtarget%jm_onBuildingEvent_1(j_event)
  end subroutine

  function UnitLayer_jas_TrackingEventListenerInterface_jnew(object) result(jresult)
    class(UnitLayer), target :: object
    class(UnitLayer_jas_TrackingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UnitLayer'
    jresult%jtarget => object
  end function

  recursive subroutine UnitLayer_jas_TrackingEventListenerInterface_jm_onMovement_1(this, j_trackingEvent)
    class(UnitLayer_jas_TrackingEventListenerInterface), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    call this%jtarget%jm_onMovement_1(j_trackingEvent)
  end subroutine

  function UnitLayer_jstatic_partialPositionList() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. UnitLayer_jset_partialPositionList) then
      UnitLayer_jset_partialPositionList = .true.
      UnitLayer_jcell_partialPositionList => BasicArrayListS_jnew_1(4)
    end if
    jresult => UnitLayer_jcell_partialPositionList
  end function

  subroutine UnitLayer_jsetstatic_partialPositionList(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    UnitLayer_jset_partialPositionList = .true.
    if (present(jvalue)) then
      UnitLayer_jcell_partialPositionList => jvalue
    else
      UnitLayer_jcell_partialPositionList => null()
    end if
  end subroutine

  function UnitLayer_jstatic_SENSOR_RANGE_MULTIPLIER() result(jresult)
    integer(4) :: jresult
    if (.not. UnitLayer_jset_SENSOR_RANGE_MULTIPLIER) then
      UnitLayer_jset_SENSOR_RANGE_MULTIPLIER = .true.
      UnitLayer_jcell_SENSOR_RANGE_MULTIPLIER = 6
    end if
    jresult = UnitLayer_jcell_SENSOR_RANGE_MULTIPLIER
  end function

  subroutine UnitLayer_jsetstatic_SENSOR_RANGE_MULTIPLIER(jvalue)
    integer(4), value :: jvalue
    UnitLayer_jset_SENSOR_RANGE_MULTIPLIER = .true.
    UnitLayer_jcell_SENSOR_RANGE_MULTIPLIER = jvalue
  end subroutine

  function UnitLayer_jstatic_MOVE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitLayer_jset_MOVE) then
      UnitLayer_jset_MOVE = .true.
      UnitLayer_jcell_MOVE = 'Moving'
    end if
    jresult = UnitLayer_jcell_MOVE
  end function

  subroutine UnitLayer_jsetstatic_MOVE(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitLayer_jset_MOVE = .true.
    UnitLayer_jcell_MOVE = jvalue
  end subroutine

  recursive function UnitLayer_jnew_25(j_remoteInfo, j_parentLayer, j_advancedRTSProperties, j_groupInterface, j_rootName, j_name, j_vehicleProperties, j_healthInterface, j_maxResourceLoad, j_moveSoundInterface, j_waypointLayerInterfaceFactoryInterface, j_animationInterfaceFactoryInterface, j_emptyAnimationInterfaceFactoryInterface, j_baseAnimationInterfaceFactoryInterface, j_buildAnimationInterfaceFactoryInterface, j_verticleBuildAnimationInterfaceFactoryInterface, j_decalAnimationInterfaceFactoryInterface, j_resourceAnimationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_direction, j_x, j_y, j_z, j_viewPosition) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(PathFindingLayerInterface), target, optional :: j_parentLayer
    class(AdvancedRTSProperties), target, optional :: j_advancedRTSProperties
    type(JRef) :: j_groupInterface(:)
    character(len=*), intent(in) :: j_rootName
    character(len=*), intent(in) :: j_name
    class(VehicleProperties), target, optional :: j_vehicleProperties
    class(Health), target, optional :: j_healthInterface
    integer(4), value :: j_maxResourceLoad
    class(Sound), target, optional :: j_moveSoundInterface
    class(LayerInterfaceFactoryInterface), target, optional :: j_waypointLayerInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_animationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_emptyAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_baseAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_buildAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_verticleBuildAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_decalAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_resourceAnimationInterfaceFactoryInterface
    class(ProceduralAnimationInterfaceFactoryInterface), target, optional :: j_proceduralAnimationInterfaceFactoryInterface
    class(Rectangle), target, optional :: j_rectangle
    class(Direction), target, optional :: j_direction
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(ViewPositionBase), target, optional :: j_viewPosition
    class(UnitLayer), pointer :: this
    class(Features), pointer :: jtemp6
    class(GameFeatureFactory), pointer :: jtemp7
    class(Features), pointer :: jtemp8
    class(GameFeatureFactory), pointer :: jtemp9
    class(BasicHudFactory), pointer :: jtemp10
    class(NullIndexedAnimationFactory), pointer :: jtemp1
    class(NullAnimationFactory), pointer :: jtemp2
    class(AnimationInterfaceFactoryInterface), pointer :: jtemp3
    class(FeaturedAnimationInterfaceFactoryInterfaceFactory), pointer :: jtemp4
    class(LayerCaptionResources), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UnitLayer'
    this%f_basicColorFactory => BasicColorFactory_jm_getInstance_0()
    this%f_groupCommonFactory => GroupCommonFactory_jm_getInstance_0()
    this%f_layerPartialCellPositionsUtil => LayerPartialCellPositionsUtil_jm_getInstance_0()
    this%f_layerDistanceUtil => LayerDistanceUtil_jm_getInstance_0()
    this%f_angleFactory => AngleFactory_jm_getInstance_0()
    this%f_cellPositionFactory => CellPositionFactory_jm_getInstance_0()
    
    
    this%f_accelerationBasicDecimal => BasicDecimal_jnew_1(int(1600, 8))
    this%f_decelerationBasicDecimal => BasicDecimal_jnew_1(int((-1000), 8))
    
    
    
    
    
    
    jtemp1 => NullIndexedAnimationFactory_jm_getFactoryInstance_0()
    this%f_resourceAnimation => IndexedAnimation_jcast(jtemp1%jm_getInstance_1(0))
    
    jtemp2 => NullAnimationFactory_jm_getFactoryInstance_0()
    this%f_pathAnimation => jtemp2%jm_getInstance_1(0)
    jtemp5 => LayerCaptionResources_jm_getInstance_0()
    jtemp4 => FeaturedAnimationInterfaceFactoryInterfaceFactory_jm_g_3effc227()
    jtemp3 => jtemp4%jm_get_1(jtemp5%f_RESOURCE)
    this%f_captionAnimationHelper => CaptionAnimationHelper_jnew_5(jtemp3%jm_getInstance_1(0), (-23), (-25), 6, 0)
    
    
    this%f_resourceLoad = 0
    
    this%f_rtsLogHelper => RTSLayerLogHelper_jm_getInstance_0()
    
    this%f_movementAngle => this%f_angleFactory%f_NOT_ANGLE
    this%f_steeringInsideGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_sensorGeographicMapCellPositionList => BasicArrayListD_jnew_0()
    this%f_CAPITAL_EVENT => CapitalEvent_jnew_1(this)
        continue ! super()
        call this%jm_setCollidableInferface_1(CollidableUnitBehavior_jnew_1(.true.))
        this%f_waypointLayerInterfaceFactoryInterface => j_waypointLayerInterfaceFactoryInterface
        this%f_maxResourceLoad = int(j_maxResourceLoad, 4)
        this%f_moveSoundInterface => j_moveSoundInterface
        jtemp7 => GameFeatureFactory_jm_getInstance_0()
        jtemp6 => Features_jm_getInstance_0()
        if (jtemp6%jm_isFeature_1(jtemp7%f_DAMAGE_FLOATERS)) then
            this%f_damageFloaters => PtsDamageFloaters_jnew_1(this)
            this%f_damageFloatersPaintableInterface => this%f_damageFloaters
        else
            this%f_damageFloatersPaintableInterface => NullPaintable_jm_getInstance_0()
            this%f_damageFloaters => DamageFloaters_jnew_0()
        end if
        jtemp9 => GameFeatureFactory_jm_getInstance_0()
        jtemp8 => Features_jm_getInstance_0()
        if (jtemp8%jm_isFeature_1(jtemp9%f_HEALTH_BARS)) then
            jtemp10 => BasicHudFactory_jm_getInstance_0()
            this%f_healthBar => HealthBar_jnew_4(this, this%jm_getHealthInterface_0(), HealthBarTwodAnimation_jnew_2(AllBinaryLayer_jcast(this), jtemp10%f_BOTTOMLEFT), (-1))
        else
            this%f_healthBar => NullPaintable_jm_getInstance_0()
        end if
        this%f_decalAnimation => RotationAnimation_jcast(j_decalAnimationInterfaceFactoryInterface%jm_getInstance_1(0))
        this%f_initResourceAnimation => RotationAnimation_jcast(j_resourceAnimationInterfaceFactoryInterface%jm_getInstance_1(0))
        call this%f_initResourceAnimation%jm_setFrameByDirection_1(j_direction)
        call this%f_decalAnimation%jm_setFrameByDirection_1(j_direction)
        this%f_rotationAnimationInterfaceP => RotationAnimation_jcast(this%f_indexedButShouldBeRotationAnimationInterface)
        call this%f_rotationAnimationInterfaceP%jm_setFrameByDirection_1(j_direction)
        call this%jm_setMaxLevel_1(12)
        this%f_vehicleProperties => j_vehicleProperties
        this%f_trackingEvent => TrackingEvent_jnew_1(this)
        this%f_initPathAnimation => PathAnimation_jnew_2(this, LinePathRelativeAnimation_jm_getInstance_0())
  end function

  recursive subroutine UnitLayer_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(UnitLayer), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        call this%f_initPathAnimation%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
  end subroutine

  recursive subroutine UnitLayer_jm_updateWaypointBehavior_1(this, j_geographicMapInterface)
    class(UnitLayer), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(ABHashtable), pointer :: j_hashtable
    class(Features), pointer :: j_features
    class(WaypointBase), pointer :: j_waypoint
    class(StdUtil), pointer :: jtemp11
    class(WaypointBehaviorBase), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => StdUtil_jm_getInstance_0()
        j_hashtable => jtemp11%jm_createHashtable_0()
        jdiscardRef => j_hashtable%jm_put_2(this%f_groupCommonFactory%f_ID, this%jm_getGroupInterface_0())
        jdiscardRef => j_hashtable%jm_put_2(ABLayer_jstatic_ID(), this)
        jdiscardRef => j_hashtable%jm_put_2(AllBinaryGameLayerManager_jstatic_ID(), this%f_allBinaryGameLayerManagerP)
        call this%jm_setWaypointBehavior_1(UnitWaypointBehavior2_jnew_2(this, AdvancedRTSGameLayer_jcast(this%f_waypointLayerInterfaceFactoryInterface%jm_getNextInstance_4(j_hashtable, this%f_x, this%f_y, this%f_z))))
        j_features => Features_jm_getInstance_0()
        j_waypoint => merge(MultipassNoCacheWaypoint_jnew_2(this, AttackSound_jm_getInstance_0()), NoCacheWaypoint_jnew_2(this, AttackSound_jm_getInstance_0()), J2MEUtil_jm_isHTML_0())
        jtemp12 => this%jm_getWaypointBehavior_0()
        call jtemp12%jm_setWaypoint_1(j_waypoint)
        call this%AdvancedRTSGameLayer%jm_updateWaypointBehavior_1(j_geographicMapInterface)
        call this%jm_initRangeHack_0()
  end subroutine

  recursive subroutine UnitLayer_jm_construct_1(this, j_rtsPlayerLayerInterface)
    class(UnitLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(TrackingEventHandler), pointer :: jtemp13
    class(WaypointEventHandler), pointer :: jtemp14
    class(BuildingEventHandler), pointer :: jtemp15
    class(UnitWaypointBehavior), pointer :: jtemp16
    class(UnitWaypointBehavior), pointer :: jtemp17
    class(UnitWaypointBehavior), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_construct_1(j_rtsPlayerLayerInterface)
        jtemp13 => TrackingEventHandler_jm_getInstance_0()
        call jtemp13%jm_addListenerInterface_1(this)
        associate (jstaticref1 => this%jm_getGroupInterface_0())
        jtemp14 => WaypointEventHandlerFactory_jm_getInstance_1(jstaticref1((0) + 1))
        end associate
        call jtemp14%jm_addListenerInterface_1(this%jm_getUnitWaypointBehavior_0())
        jtemp15 => BuildingEventHandler_jm_getInstance_0()
        call jtemp15%jm_addListenerInterface_1(this)
        jtemp16 => this%jm_getUnitWaypointBehavior_0()
        call jtemp16%jm_setCurrentPathGeographicMapCellPosition_1(this%jm_getCurrentGeographicMapCellPosition_0())
        call this%jm_updateSensorGeographicMapCellPositionList_0()
        jtemp18 => this%jm_getUnitWaypointBehavior_0()
        jtemp17 => this%jm_getUnitWaypointBehavior_0()
        call jtemp17%jm_setLastPathGeographicMapCellPosition_1(jtemp18%jm_getCurrentPathGeographicMapCellPosition_0())
  end subroutine

  recursive subroutine UnitLayer_jm_updateSensorGeographicMapCellPositionList_0(this)
    class(UnitLayer), target :: this
    class(GeographicMapCellPosition), pointer :: j_currentGeographicMapCellPosition
    integer(4) :: j_sensorRange
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_totalCells
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    integer(4) :: j_column
    integer(4) :: j_row
    integer(4) :: j_lastColumn
    integer(4) :: j_lastRow
    integer(4) :: j_firstColumn
    integer(4) :: j_firstRow
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index2
    integer(4) :: j_index
    class(VisibleCellPositionsSingleton), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp19 => VisibleCellPositionsSingleton_jm_getInstance_0()
        if (jtemp19%jm_shouldProcess_0()) then
            j_currentGeographicMapCellPosition => this%jm_getCurrentGeographicMapCellPosition_0()
            call this%f_sensorGeographicMapCellPositionList%jm_clear_0()
            jdiscardBoolean = this%f_sensorGeographicMapCellPositionList%jm_add_1(j_currentGeographicMapCellPosition)
            j_sensorRange = (this%f_weaponRange * UnitLayer_jstatic_SENSOR_RANGE_MULTIPLIER())
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
            associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref2((0) + 1)
            end associate
            j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            j_totalCells = (((j_sensorRange / j_tiledLayer%jm_getCellHeight_0())) / 2)
            j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
            j_column = j_currentGeographicMapCellPosition%jm_getColumn_0()
            j_row = j_currentGeographicMapCellPosition%jm_getRow_0()
            j_lastColumn = (j_column + j_totalCells)
            j_lastRow = (j_row + j_totalCells)
            if ((j_lastColumn > j_tiledLayer%jm_getColumns_0())) then
                j_lastColumn = j_tiledLayer%jm_getColumns_0()
            end if
            if ((j_lastRow > j_tiledLayer%jm_getRows_0())) then
                j_lastRow = j_tiledLayer%jm_getRows_0()
            end if
            j_firstColumn = (j_column - j_totalCells)
            j_firstRow = (j_row - j_totalCells)
            if ((j_firstColumn < 0)) then
                j_firstColumn = 0
            end if
            if ((j_firstRow < 0)) then
                j_firstRow = 0
            end if
            j_index = (j_lastColumn - 1)
            do while ((j_index >= j_firstColumn))
                j_index2 = (j_lastRow - 1)
                do while ((j_index2 >= j_firstRow))
                    j_geographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_index, j_index2)
                    if ((.not. this%f_sensorGeographicMapCellPositionList%jm_contains_1(j_geographicMapCellPosition))) then
                        jdiscardBoolean = this%f_sensorGeographicMapCellPositionList%jm_add_1(j_geographicMapCellPosition)
                    end if
                    j_index2 = j_index2 - 1
                end do
                j_index = j_index - 1
            end do
        end if
  end subroutine

  recursive function UnitLayer_jm_getSensorGeographicMapCellPositionList_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_sensorGeographicMapCellPositionList
        return
  end function

  recursive subroutine UnitLayer_jm_select_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_pathAnimation => this%f_initPathAnimation
        call this%AdvancedRTSGameLayer%jm_select_0()
  end subroutine

  recursive subroutine UnitLayer_jm_deselect_0(this)
    class(UnitLayer), target :: this
    class(NullAnimationFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp20 => NullAnimationFactory_jm_getFactoryInstance_0()
        this%f_pathAnimation => jtemp20%jm_getInstance_1(0)
        call this%AdvancedRTSGameLayer%jm_deselect_0()
  end subroutine

  recursive subroutine UnitLayer_jm_setSelected_1(this, j_selected)
    class(UnitLayer), target :: this
    logical, value :: j_selected
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_setSelected_1(j_selected)
        if (j_selected) then
            if (this%f_debug) then
                this%f_rtsLogHelper => RTSLayerSelectedLogHelper_jm_getInstance_0()
            end if
            this%f_rtsLayer2LogHelper => RTSLayer2SelectedLogHelper_jm_getInstance_0()
        else
            if (this%f_debug) then
                this%f_rtsLogHelper => RTSLayerLogHelper_jm_getInstance_0()
            end if
            this%f_rtsLayer2LogHelper => RTSLayer2LogHelper_jm_getInstance_0()
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_setClosestGeographicMapCellHistory_1(this, j_pathsList)
    class(UnitLayer), target :: this
    class(BasicArrayList), target, optional :: j_pathsList
    integer(4) :: j_closestIndex
    integer(4) :: j_shortestDistance
    integer(4) :: j_currentDistance
    class(BasicArrayList), pointer :: j_geographicMapCellPositionBasicArrayList
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_rtsLogHelper%jm_setClosestGeographicMapCellHistory_2(this, j_pathsList)
        j_closestIndex = (-1)
        j_shortestDistance = Integer_jstatic_MAX_VALUE()
        j_currentDistance = Integer_jstatic_MAX_VALUE()
        j_index = (j_pathsList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_geographicMapCellPositionBasicArrayList => BasicArrayList_jcast(j_pathsList%jm_get_1(j_index))
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_geographicMapCellPositionBasicArrayList%jm_get_1((j_geographicMapCellPositionBasicArrayList%jm_size_0() - 1)))
            j_currentDistance = this%f_layerDistanceUtil%jm_getDistanceAt_2(this, j_geographicMapCellPosition%jm_getMidPoint_0())
            if ((j_currentDistance < j_shortestDistance)) then
                j_shortestDistance = j_currentDistance
                j_closestIndex = j_index
            end if
            j_index = j_index - 1
        end do
        if ((j_closestIndex >= 0)) then
            j_geographicMapCellPositionBasicArrayList => BasicArrayList_jcast(j_pathsList%jm_get_1(j_closestIndex))
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_geographicMapCellPositionBasicArrayList%jm_get_1(0))
            call this%jm_teleportTo_1(j_geographicMapCellPosition)
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_init_2(this, j_geographicMapCellHistory, j_geographicMapCellPositionBasicArrayList)
    class(UnitLayer), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_geographicMapCellHistory%jm_trackAll_1(j_geographicMapCellPositionBasicArrayList)
  end subroutine

  recursive subroutine UnitLayer_jm_onMovement_1(this, j_trackingEvent)
    class(UnitLayer), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    class(AdvancedRTSGameLayer), pointer :: j_layerInterface
    class(BasicArrayList), pointer :: jtemp21
    class(UnitWaypointBehavior), pointer :: jtemp22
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
            associate (jstaticref3 => j_layerInterface%jm_getGroupInterface_0())
            associate (jstaticref4 => this%jm_getGroupInterface_0())
            if ((jstaticref3((0) + 1) /= jstaticref4((0) + 1))) then
                jtemp22 => this%jm_getUnitWaypointBehavior_0()
                jtemp21 => jtemp22%jm_getPossibleTargetList_0()
                jdiscardBoolean = jtemp21%jm_add_1(j_layerInterface)
                call j_layerInterface%jm_onMovementFound_1(this%jm_getTrackingEvent_0())
            end if
            end associate
            end associate
  end subroutine

  recursive subroutine UnitLayer_jm_onMovementFound_1(this, j_trackingEvent)
    class(UnitLayer), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    class(AdvancedRTSGameLayer), pointer :: j_layerInterface
    class(BasicArrayList), pointer :: jtemp23
    class(UnitWaypointBehavior), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_layerInterface => AdvancedRTSGameLayer_jcast(j_trackingEvent%jm_getLayerInterface_0())
        associate (jstaticref5 => j_layerInterface%jm_getGroupInterface_0())
        associate (jstaticref6 => this%jm_getGroupInterface_0())
        if ((jstaticref5((0) + 1) /= jstaticref6((0) + 1))) then
            jtemp24 => this%jm_getUnitWaypointBehavior_0()
            jtemp23 => jtemp24%jm_getPossibleTargetList_0()
            jdiscardBoolean = jtemp23%jm_add_1(j_layerInterface)
        end if
        end associate
        end associate
  end subroutine

  recursive subroutine UnitLayer_jm_initRangeHack_0(this)
    class(UnitLayer), target :: this
    class(BasicWeaponPart), pointer :: j_basicWeaponPart
    class(WeaponProperties), pointer :: j_weaponProperties
    integer(4) :: j_sensorRange
    class(UnitWaypointBehavior), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref7 => this%jm_getPartInterfaceArray_0())
        j_basicWeaponPart => BasicWeaponPart_jcast(jstaticref7((0) + 1))
        end associate
        j_weaponProperties => j_basicWeaponPart%jm_getWeaponProperties_0()
        this%f_weaponRange = j_weaponProperties%jm_getRange_0()
        this%f_initRangeAnimation => AdjustedCircleAnimation_jm_createW_4(this%f_weaponRange, this%f_weaponRange, this%jm_getWidth_0(), this%f_basicColorFactory%f_GREEN)
        j_sensorRange = (this%f_weaponRange * UnitLayer_jstatic_SENSOR_RANGE_MULTIPLIER())
        this%f_initSensorRangeAnimation => AdjustedCircleAnimation_jm_createW_4(j_sensorRange, j_sensorRange, this%jm_getWidth_0(), this%f_basicColorFactory%f_RED)
        jtemp25 => this%jm_getUnitWaypointBehavior_0()
        call jtemp25%jm_initRange_1(this%f_weaponRange)
        this%f_fireTimeHelper%f_delay = (JR_l2i(j_weaponProperties%jm_getReloadTime_0()))
  end subroutine

  recursive subroutine UnitLayer_jm_processBuiltTick_1(this, j_allBinaryLayerManager)
    class(UnitLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4) :: j_currentFrame
    integer(4) :: j_size
    class(Health), pointer :: jtemp26
    class(PlayerQueue), pointer :: jtemp27
    class(Health), pointer :: jtemp28
    class(UnitWaypointBehavior), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp26 => this%jm_getHealthInterface_0()
        if ((.not. jtemp26%jm_isAlive_0())) then
            if (this%jm_isReadyForExplosion_0()) then
                j_currentFrame = this%f_destroyAnimationInterface%jm_getFrame_0()
                j_size = (this%f_destroyAnimationInterface%jm_getSize_0() - 1)
                if ((j_currentFrame == j_size)) then
                    jtemp28 => this%jm_getHealthInterface_0()
                    if ((.not. jtemp28%jm_isAlive_0())) then
                        call this%jm_setDestroyed_1(.true.)
                    end if
                else
                    call this%f_destroyAnimationInterface%jm_nextFrame_0()
                end if
            else
                call this%jm_setAnimationInterface_1(this%f_destroyAnimationInterface)
                jtemp27 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                call jtemp27%jm_add_1(ExplosionBasicSound_jm_getInstance_0())
                call this%f_shakeListener%jm_onSmallShakeEvent_0()
                call this%f_vibration%jm_vibrate_3(this%f_duration, 0, 0)
                call this%jm_setReadyForExplosion_1(.true.)
            end if
        else
            call this%AdvancedRTSGameLayer%jm_processBuiltTick_1(j_allBinaryLayerManager)
        end if
        call this%f_captionAnimationHelper%jm_tick_0()
        jtemp29 => this%jm_getUnitWaypointBehavior_0()
        call jtemp29%jm_processTick_1(j_allBinaryLayerManager)
  end subroutine

  recursive subroutine UnitLayer_jm_teleportTo_1(this, j_geographicMapCellPosition)
    class(UnitLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_point
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_point => j_geographicMapCellPosition%jm_getMidPoint_0()
        call this%jm_setPosition_3((j_point%jm_getX_0() - this%jm_getHalfWidth_0()), (j_point%jm_getY_0() - this%jm_getHalfHeight_0()), this%f_z)
  end subroutine

  recursive function UnitLayer_jm_getCurrentGeographicMapCellPosition_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(RaceTrackGeographicMap), pointer :: j_raceTrackGeographicMap
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
        associate (jstaticref8 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref8((0) + 1)
        end associate
        j_geographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2((this%f_x + this%jm_getHalfWidth_0()), (this%f_y + this%jm_getHalfHeight_0()))
        j_raceTrackGeographicMap => RaceTrackGeographicMap_jcast(j_geographicMapInterface)
        if ((.not. j_raceTrackGeographicMap%jm_isValid_1(j_geographicMapCellPosition))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_geographicMapCellPosition
        return
  end function

  recursive subroutine UnitLayer_jm_fire_2(this, j_layerManager, j_gameKeyEvent)
    class(UnitLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_fireTimeHelper%jm_isTimeTNT_0()) then
            call this%jm_fireAll_1(j_layerManager)
        else
            call this%jm_reload_0()
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_left_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_initResourceAnimation%jm_previousRotation_0()
        call this%f_decalAnimation%jm_previousRotation_0()
        call this%f_rotationAnimationInterfaceP%jm_previousRotation_0()
  end subroutine

  recursive subroutine UnitLayer_jm_right_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_initResourceAnimation%jm_nextRotation_0()
        call this%f_decalAnimation%jm_nextRotation_0()
        call this%f_rotationAnimationInterfaceP%jm_nextRotation_0()
  end subroutine

  recursive subroutine UnitLayer_jm_down_0(this)
    class(UnitLayer), target :: this
    class(VelocityProperties), pointer :: j_velocityProperties
    class(VehicleProperties), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp30 => this%jm_getVehicleProperties_0()
        j_velocityProperties => jtemp30%jm_getVelocityProperties_0()
        if ((.not. j_velocityProperties%jm_isOverXYMaxForwardVelocity_0())) then
            call this%jm_accelerate_1(this%f_decelerationBasicDecimal)
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_up_0(this)
    class(UnitLayer), target :: this
    class(VelocityProperties), pointer :: j_velocityProperties
    class(VehicleProperties), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp31 => this%jm_getVehicleProperties_0()
        j_velocityProperties => jtemp31%jm_getVelocityProperties_0()
        if ((.not. j_velocityProperties%jm_isOverXYMaxForwardVelocity_0())) then
            call this%jm_accelerate_1(this%f_accelerationBasicDecimal)
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_initInputProcessors_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_inputProcessorArray((Canvas_jstatic_RIGHT()) + 1)%v => SpecialRightGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_LEFT()) + 1)%v => SpecialLeftGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM0()) + 1)%v => SpecialFireGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_POUND()) + 1)%v => GameInputProcessor_jcast(this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM0()) + 1)%v)
        this%f_inputProcessorArray((Canvas_jstatic_DOWN()) + 1)%v => SpecialDownGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_UP()) + 1)%v => SpecialUpGameInputProcessor_jnew_1(this)
        call this%AdvancedRTSGameLayer%jm_initInputProcessors_0()
  end subroutine

  recursive subroutine UnitLayer_jm_processInput_1(this, j_allBinaryLayerManager)
    class(UnitLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    integer(4) :: j_key
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => this%jm_getGameKeyEventList_0()
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_anyType => j_list%jm_get_1(j_index)
            j_key = GameKeyEventUtil_jm_getKey_1(j_anyType)
            associate (jstaticref9 => GameInputProcessor_jcast(this%f_inputProcessorArray((j_key) + 1)%v))
            call jstaticref9%jm_processEvent_2(j_allBinaryLayerManager, GameKeyEvent_jstatic_NONE())
            end associate
            j_index = j_index + 1
        end do
        call j_list%jm_clear_0()
        call this%jm_groundFriction_0()
        call this%jm_move_0()
  end subroutine

  recursive subroutine UnitLayer_jm_accelerate_1(this, j_accelerate)
    class(UnitLayer), target :: this
    class(BasicDecimal), target, optional :: j_accelerate
    class(VelocityProperties), pointer :: jtemp32
    class(VehicleProperties), pointer :: jtemp33
    class(AngleInfo), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp34 => this%f_rotationAnimationInterfaceP%jm_getAngleInfoP_0()
        jtemp33 => this%jm_getVehicleProperties_0()
        jtemp32 => jtemp33%jm_getVelocityProperties_0()
        call jtemp32%jm_addVelocityi_3(j_accelerate%jm_getUnscaled_0(), jtemp34%jm_getAngle_0(), 90)
  end subroutine

  recursive subroutine UnitLayer_jm_fireAll_1(this, j_layerManager)
    class(UnitLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(AngleInfo), pointer :: j_angleInfo
    integer(4) :: j_angle
    class(SalvoInterface), pointer :: j_salvoInterface
    class(SmallIntegerSingletonFactory), pointer :: jtemp35
    class(SmallIntegerSingletonFactory), pointer :: jtemp36
    class(Angle), pointer :: jtemp37
    class(AngleFactory), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_angleInfo => this%f_rotationAnimationInterfaceP%jm_getAngleInfoP_0()
        j_angle = ((j_angleInfo%jm_getAngle_0() + this%f_slightAngle))
        jtemp38 => AngleFactory_jm_getInstance_0()
        jtemp37 => jtemp38%jm_getAt_1(j_angle)
        jtemp35 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp36 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jdiscardRef => this%f_hashtable%jm_put_2(jtemp35%jm_getAt_1(1), jtemp36%jm_getAt_1(jtemp37%jm_getValue_0()))
        associate (jstaticref10 => this%jm_getPartInterfaceArray_0())
        j_salvoInterface => SalvoInterface_jcast(jstaticref10((0) + 1))
        end associate
        call j_salvoInterface%jm_process_3(j_layerManager, JR_i16(j_angle), JR_i16(90))
  end subroutine

  recursive subroutine UnitLayer_jm_downgrade_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%jm_getLevel_0() > 1)) then
            call this%AdvancedRTSGameLayer%jm_downgrade_0()
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_upgrade_0(this)
    class(UnitLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_upgrade_0()
        call this%jm_initRangeHack_0()
  end subroutine

  recursive subroutine UnitLayer_jm_groundFriction_0(this)
    class(UnitLayer), target :: this
    class(VehicleFrictionProperties), pointer :: j_vehicleFrictionProperties
    class(VehicleProperties), pointer :: jtemp39
    class(VehicleFrictionProperties), pointer :: jtemp40
    class(VehicleProperties), pointer :: jtemp41
    class(VehicleProperties), pointer :: jtemp42
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp39 => this%jm_getVehicleProperties_0()
        j_vehicleFrictionProperties => jtemp39%jm_getVehicleFrictionProperties_0()
        jtemp42 => this%jm_getVehicleProperties_0()
        jtemp41 => this%jm_getVehicleProperties_0()
        jtemp40 => jtemp41%jm_getVehicleFrictionProperties_0()
        call jtemp40%jm_friction_2(jtemp42%jm_getVelocityProperties_0(), j_vehicleFrictionProperties%jm_getTireFrictionNominator_0())
  end subroutine

  recursive subroutine UnitLayer_jm_trackTo_1(this, j_reason)
    class(UnitLayer), target :: this
    character(len=*), intent(in) :: j_reason
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(GeographicMapCellPosition), pointer :: j_nextUnvisitedPathGeographicMapCellPosition
    class(GPoint), pointer :: j_point
    integer(4) :: j_dx
    integer(4) :: j_dy
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_waypointBehaviorBase => WaypointBehaviorBase_jcast(this%f_waypointBehaviorBase)
        j_nextUnvisitedPathGeographicMapCellPosition => j_waypointBehaviorBase%jm_getNextUnvisitedPathGeographicMapCellPosition_0()
        j_point => j_nextUnvisitedPathGeographicMapCellPosition%jm_getMidPoint_0()
        j_dx = (((this%jm_getXP_0() + this%jm_getHalfWidth_0())) - j_point%jm_getX_0())
        j_dy = (((this%jm_getYP_0() + this%jm_getHalfHeight_0())) - j_point%jm_getY_0())
        call this%f_rtsLogHelper%jm_trackTo_5(this, j_nextUnvisitedPathGeographicMapCellPosition, j_dx, j_dy, j_reason)
        call this%jm_trackToDXY_2(j_dx, j_dy)
  end subroutine

  recursive subroutine UnitLayer_jm_trackToDXY_2(this, j_dx, j_dy)
    class(UnitLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4) :: j_angleOfTarget
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_angleOfTarget = 0
        call this%jm_trackToDXYTargetAngle_3(j_dx, j_dy, j_angleOfTarget)
  end subroutine

  recursive function UnitLayer_jm_turnTo_3(this, j_dx, j_dy, j_targetAngle) result(jresult)
    class(UnitLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_targetAngle
    logical :: jresult
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(GeographicMapCellPosition), pointer :: j_nextUnvisitedPathGeographicMapCellPosition
    logical :: j_evading
    class(AngleInfo), pointer :: j_angleInfo
    integer(4) :: j_angle
    class(GameKeyEventFactory), pointer :: j_gameKeyEventFactory
    integer(4) :: j_deltaAngle2
    class(UnitWaypointBehavior), pointer :: jtemp43
    class(SensorActionFactory), pointer :: jtemp44
    class(FrameUtil), pointer :: jtemp45
    class(BasicArrayList), pointer :: jtemp46
    class(BasicArrayList), pointer :: jtemp47
    logical :: jsc_N114086
    logical :: jsc_N114191
    logical :: jsc_N114296
    logical :: jsc_N114401
    logical :: jsc_N114535
    logical :: jsc_N114613
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_waypointBehaviorBase => WaypointBehaviorBase_jcast(this%f_waypointBehaviorBase)
        j_nextUnvisitedPathGeographicMapCellPosition => j_waypointBehaviorBase%jm_getNextUnvisitedPathGeographicMapCellPosition_0()
        j_evading = .false.
        jtemp43 => this%jm_getUnitWaypointBehavior_0()
        jtemp44 => SensorActionFactory_jm_getInstance_0()
        if ((jtemp43%jm_getSensorAction_0() == jtemp44%f_EVADE)) then
            call this%f_rtsLogHelper%jm_evade_1(this)
            j_evading = .true.
            j_targetAngle = (j_targetAngle + 180)
        end if
        j_angleInfo => this%f_rotationAnimationInterfaceP%jm_getAngleInfoP_0()
        jtemp45 => FrameUtil_jm_getInstance_0()
        j_angle = jtemp45%jm_adjustAngleToFrameAngle_1((j_angleInfo%jm_getAngle_0() - 270))
        call this%f_rtsLogHelper%jm_turnTo_8(this, j_dx, j_dy, j_angleInfo, j_angle, this%f_movementAngle, j_evading, j_targetAngle)
        j_gameKeyEventFactory => GameKeyEventFactory_jm_getInstance_0()
        if (((j_dx == 0) .and. (j_dy == 0))) then
            call this%f_rtsLogHelper%jm_doneMoving_1(this)
            jresult = .true.
            return
        else if (((this%f_movementAngle%jm_getValue_0()) == j_angle)) then
            jsc_N114086 = (j_dx > 0)
            if (jsc_N114086) then
                jsc_N114086 = JR_same(this%f_movementAngle, this%f_angleFactory%f_LEFT)
            end if
            if (jsc_N114086) then
                call this%f_rtsLogHelper%jm_movingLeft_1(this)
                jresult = .false.
                return
            end if
            jsc_N114191 = (j_dx < 0)
            if (jsc_N114191) then
                jsc_N114191 = JR_same(this%f_movementAngle, this%f_angleFactory%f_RIGHT)
            end if
            if (jsc_N114191) then
                call this%f_rtsLogHelper%jm_movingRight_1(this)
                jresult = .false.
                return
            end if
            jsc_N114296 = (j_dy > 0)
            if (jsc_N114296) then
                jsc_N114296 = JR_same(this%f_movementAngle, this%f_angleFactory%f_UP)
            end if
            if (jsc_N114296) then
                call this%f_rtsLogHelper%jm_movingUp_1(this)
                jresult = .false.
                return
            end if
            jsc_N114401 = (j_dy < 0)
            if (jsc_N114401) then
                jsc_N114401 = JR_same(this%f_movementAngle, this%f_angleFactory%f_DOWN)
            end if
            if (jsc_N114401) then
                call this%f_rtsLogHelper%jm_movingDown_1(this)
                jresult = .false.
                return
            end if
            call this%f_rtsLogHelper%jm_currentMoveEnded_1(this)
            jsc_N114535 = JR_same(this%f_movementAngle, this%f_angleFactory%f_LEFT)
            if (.not. jsc_N114535) then
                jsc_N114535 = JR_same(this%f_movementAngle, this%f_angleFactory%f_RIGHT)
            end if
            if (jsc_N114535) then
                call this%jm_handleDeltalY_2(j_dx, j_dy)
            else
                jsc_N114613 = JR_same(this%f_movementAngle, this%f_angleFactory%f_UP)
            if (.not. jsc_N114613) then
                jsc_N114613 = JR_same(this%f_movementAngle, this%f_angleFactory%f_DOWN)
            end if
            if (jsc_N114613) then
                call this%jm_handleDeltalX_2(j_dx, j_dy)
            end if
            end if
            jresult = .true.
            return
        else
            if ((.not. JR_same(j_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
                if ((.not. JR_same(this%f_steeringInsideGeographicMapCellPosition, j_nextUnvisitedPathGeographicMapCellPosition))) then
                    if (((abs(j_dx) > abs(j_dy)) .and. (j_dy /= 0))) then
                        call this%jm_handleDeltalY_2(j_dx, j_dy)
                    else if ((j_dx /= 0)) then
                        call this%jm_handleDeltalX_2(j_dx, j_dy)
                    else
                        call this%jm_handleDeltalY_2(j_dx, j_dy)
                    end if
                end if
                j_deltaAngle2 = (this%f_movementAngle%jm_getValue_0() - j_angle)
                if ((j_deltaAngle2 > 0)) then
                    call this%f_rtsLogHelper%jm_rotateRight_1(this)
                    jtemp47 => this%jm_getGameKeyEventList_0()
                    jdiscardBoolean = jtemp47%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_RIGHT()))
                else
                    call this%f_rtsLogHelper%jm_rotateLeft_1(this)
                    jtemp46 => this%jm_getGameKeyEventList_0()
                    jdiscardBoolean = jtemp46%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_LEFT()))
                end if
                jresult = .true.
                return
            else
                call this%f_rtsLogHelper%jm_noRotation_1(this)
            end if
            jresult = .false.
            return
        end if
  end function

  recursive subroutine UnitLayer_jm_handleDeltalX_2(this, j_dx, j_dy)
    class(UnitLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(GeographicMapCellPosition), pointer :: j_nextUnvisitedPathGeographicMapCellPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_waypointBehaviorBase => WaypointBehaviorBase_jcast(this%f_waypointBehaviorBase)
        j_nextUnvisitedPathGeographicMapCellPosition => j_waypointBehaviorBase%jm_getNextUnvisitedPathGeographicMapCellPosition_0()
        if ((j_dx > 0)) then
            this%f_movementAngle => this%f_angleFactory%f_LEFT
            this%f_steeringInsideGeographicMapCellPosition => j_nextUnvisitedPathGeographicMapCellPosition
        else
            this%f_movementAngle => this%f_angleFactory%f_RIGHT
            this%f_steeringInsideGeographicMapCellPosition => j_nextUnvisitedPathGeographicMapCellPosition
        end if
        call this%f_rtsLogHelper%jm_handle_2(this, this%f_movementAngle)
  end subroutine

  recursive subroutine UnitLayer_jm_handleDeltalY_2(this, j_dx, j_dy)
    class(UnitLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(GeographicMapCellPosition), pointer :: j_nextUnvisitedPathGeographicMapCellPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_waypointBehaviorBase => WaypointBehaviorBase_jcast(this%f_waypointBehaviorBase)
        j_nextUnvisitedPathGeographicMapCellPosition => j_waypointBehaviorBase%jm_getNextUnvisitedPathGeographicMapCellPosition_0()
        if ((j_dy > 0)) then
            this%f_movementAngle => this%f_angleFactory%f_UP
            this%f_steeringInsideGeographicMapCellPosition => j_nextUnvisitedPathGeographicMapCellPosition
        else
            this%f_movementAngle => this%f_angleFactory%f_DOWN
            this%f_steeringInsideGeographicMapCellPosition => j_nextUnvisitedPathGeographicMapCellPosition
        end if
        call this%f_rtsLogHelper%jm_handle_2(this, this%f_movementAngle)
  end subroutine

  recursive subroutine UnitLayer_jm_trackToDXYTargetAngle_3(this, j_dx, j_dy, j_targetAngle)
    class(UnitLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_targetAngle
    class(BasicArrayList), pointer :: j_list
    class(SteeringVisitor), pointer :: j_steeringVisitor
    class(JObject), pointer :: j_anyType
    integer(4) :: j_index
    class(UnitWaypointBehavior), pointer :: jtemp48
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp48 => this%jm_getUnitWaypointBehavior_0()
        j_list => jtemp48%jm_getSteeringVisitorList_0()
        if ((j_list%jm_size_0() > 0)) then
            j_index = (j_list%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_steeringVisitor => SteeringVisitor_jcast(j_list%jm_get_1(j_index))
                j_anyType => j_steeringVisitor%jm_visit_1(this)
                if ((.not. associated(j_anyType))) then
                    jdiscardRef => j_list%jm_removeAt_1(j_index)
                end if
                j_index = j_index - 1
            end do
            call this%jm_fireOrMove_0()
        else if ((.not. this%jm_turnTo_3(j_dx, j_dy, j_targetAngle))) then
            call this%jm_fireOrMove_0()
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_fireOrMove_0(this)
    class(UnitLayer), target :: this
    class(GameKeyEventFactory), pointer :: j_gameKeyEventFactory
    class(UnitWaypointBehavior), pointer :: jtemp49
    class(CommonPhoneStrings), pointer :: jtemp50
    class(BasicArrayList), pointer :: jtemp51
    class(TrackingEventHandler), pointer :: jtemp52
    class(BasicArrayList), pointer :: jtemp53
    logical :: jsc_N116640
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_gameKeyEventFactory => GameKeyEventFactory_jm_getInstance_0()
        jtemp49 => this%jm_getUnitWaypointBehavior_0()
        if (jtemp49%jm_needToMove_0()) then
            call this%f_rtsLayer2LogHelper%jm_steeringUp_1(this)
            jsc_N116640 = this%f_showMoreCaptionStates
            if (jsc_N116640) then
                jsc_N116640 = (.not. this%f_captionAnimationHelper%jm_isShowing_0())
            end if
            if (jsc_N116640) then
                call this%f_captionAnimationHelper%jm_update_2(UnitLayer_jstatic_MOVE(), this%f_basicColorFactory%f_GREEN)
            end if
            jtemp53 => this%jm_getGameKeyEventList_0()
            jdiscardBoolean = jtemp53%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_UP()))
        else
            jtemp50 => CommonPhoneStrings_jm_getInstance_0()
            call this%f_captionAnimationHelper%jm_update_2(jtemp50%f_FIRE, this%f_basicColorFactory%f_RED)
            call this%f_rtsLayer2LogHelper%jm_steeringFireOrStop_1(this)
            call this%jm_allStop_0()
            jtemp51 => this%jm_getGameKeyEventList_0()
            jdiscardBoolean = jtemp51%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_KEY_NUM0()))
            jtemp52 => TrackingEventHandler_jm_getInstance_0()
            call jtemp52%jm_fireEvent_1(this%jm_getTrackingEvent_0())
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_move_0(this)
    class(UnitLayer), target :: this
    class(VelocityProperties), pointer :: j_velocityProperties
    integer(8) :: j_velocityXScaled
    integer(8) :: j_velocityYScaled
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(GeographicMapCellPosition), pointer :: j_cellPosition
    class(AllBinaryLayer), pointer :: j_allbinaryLayer
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(TiledLayerUtil), pointer :: j_tiledLayerUtil
    integer(4) :: j_x
    integer(4) :: j_y
    class(VehicleProperties), pointer :: jtemp54
    class(BasicDecimal), pointer :: jtemp55
    class(BasicDecimal), pointer :: jtemp56
    class(UnitWaypointBehavior), pointer :: jtemp57
    class(UnitWaypointBehavior), pointer :: jtemp58
    class(DropCellPositionHistory), pointer :: jtemp59
    class(DropCellPositionHistory), pointer :: jtemp60
    class(UnitWaypointBehavior), pointer :: jtemp61
    class(UnitWaypointBehavior), pointer :: jtemp62
    class(UnitWaypointBehavior), pointer :: jtemp63
    class(UnitWaypointBehavior), pointer :: jtemp64
    class(TrackingEventHandler), pointer :: jtemp65
    class(UnitWaypointBehavior), pointer :: jtemp66
    class(PlayerQueue), pointer :: jtemp67
    logical :: jsc_N118125
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp54 => this%jm_getVehicleProperties_0()
            j_velocityProperties => jtemp54%jm_getVelocityProperties_0()
            jtemp55 => j_velocityProperties%jm_getVelocityXBasicDecimalP_0()
            j_velocityXScaled = int(jtemp55%jm_getScaled_0(), 8)
            jtemp56 => j_velocityProperties%jm_getVelocityYBasicDecimalP_0()
            j_velocityYScaled = int(jtemp56%jm_getScaled_0(), 8)
            jtemp57 => this%jm_getUnitWaypointBehavior_0()
            call jtemp57%jm_move_0()
            if (((j_velocityXScaled /= 0_8) .or. (j_velocityYScaled /= 0_8))) then
                jtemp58 => this%jm_getUnitWaypointBehavior_0()
                call jtemp58%jm_setMoving_1(.true.)
                j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
                associate (jstaticref11 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
                j_geographicMapInterface => jstaticref11((0) + 1)
                end associate
                jdiscardRef => this%f_layerPartialCellPositionsUtil%jm_getAllDXY_5(j_geographicMapInterface, this, JR_l2i(j_velocityXScaled), JR_l2i(j_velocityYScaled), UnitLayer_jm_getPartialpositionlist_0())
                jtemp59 => DropCellPositionHistory_jm_getInstance_0()
                j_cellPosition => GeographicMapCellPosition_jcast(jtemp59%jm_getCellPositionWithDrop_1(UnitLayer_jm_getPartialpositionlist_0()))
                if (JR_same(j_cellPosition, this%f_cellPositionFactory%f_NONE)) then
                    j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
                    j_tiledLayerUtil => TiledLayerUtil_jm_getInstance_0()
                    j_x = (this%f_x + JR_l2i(j_velocityXScaled))
                    j_y = (this%f_y + JR_l2i(j_velocityYScaled))
                    j_x = j_tiledLayerUtil%jm_keepOnMapX_3(j_tiledLayer, j_x, this%jm_getWidth_0())
                    j_y = j_tiledLayerUtil%jm_keepOnMapY_3(j_tiledLayer, j_y, this%jm_getHeight_0())
                    call this%jm_setPosition_3(j_x, j_y, this%f_z)
                else
                    jtemp60 => DropCellPositionHistory_jm_getInstance_0()
                    j_allbinaryLayer => jtemp60%jm_getLayerInterface_1(j_cellPosition)
                    jtemp61 => this%jm_getUnitWaypointBehavior_0()
                    call jtemp61%jm_setMovingFromStopped_1(.false.)
                    jtemp62 => this%jm_getUnitWaypointBehavior_0()
                    call jtemp62%jm_addBuildingChase_2(j_allbinaryLayer, j_cellPosition)
                end if
            end if
            jtemp63 => this%jm_getUnitWaypointBehavior_0()
            if (jtemp63%jm_isMoving_0()) then
                jtemp65 => TrackingEventHandler_jm_getInstance_0()
                call jtemp65%jm_fireEvent_1(this%jm_getTrackingEvent_0())
            else
                jtemp64 => this%jm_getUnitWaypointBehavior_0()
                call jtemp64%jm_setMovingFromStopped_1(.false.)
            end if
            jtemp66 => this%jm_getUnitWaypointBehavior_0()
            jsc_N118125 = jtemp66%jm_isMovingFromStopped_0()
            if (jsc_N118125) then
                jsc_N118125 = this%jm_isVisible_0()
            end if
            if (jsc_N118125) then
                jtemp67 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                call jtemp67%jm_add_1(this%f_moveSoundInterface)
            end if
  end subroutine

  recursive subroutine UnitLayer_jm_allStop_0(this)
    class(UnitLayer), target :: this
    class(VelocityProperties), pointer :: j_velocityProperties
    class(VehicleProperties), pointer :: jtemp68
    class(BasicDecimal), pointer :: jtemp69
    class(BasicDecimal), pointer :: jtemp70
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp68 => this%jm_getVehicleProperties_0()
        j_velocityProperties => jtemp68%jm_getVelocityProperties_0()
        jtemp69 => j_velocityProperties%jm_getVelocityXBasicDecimalP_0()
        call jtemp69%jm_setint_1(0)
        jtemp70 => j_velocityProperties%jm_getVelocityYBasicDecimalP_0()
        call jtemp70%jm_setint_1(0)
  end subroutine

  recursive subroutine UnitLayer_jm_paint_1(this, j_graphics)
    class(UnitLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(ViewPositionBase), pointer :: j_viewPosition
    integer(4) :: j_viewX
    integer(4) :: j_viewY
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
            j_viewPosition => this%jm_getViewPosition_0()
            j_viewX = j_viewPosition%jm_getX_0()
            j_viewY = j_viewPosition%jm_getY_0()
            call this%f_decalAnimation%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
            call this%f_rangeAnimation%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
            call this%f_sensorRangeAnimation%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
            call this%f_damageFloatersPaintableInterface%jm_paint_1(j_graphics)
            call this%f_healthBar%jm_paint_1(j_graphics)
            call this%f_captionAnimationHelper%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
            call this%f_pathAnimation%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
            call this%f_resourceAnimation%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
        end if
  end subroutine

  recursive subroutine UnitLayer_jm_onBuildingEvent_1(this, j_event)
    class(UnitLayer), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    class(BuildingLayer), pointer :: j_buildingLayer
    class(UnitWaypointBehavior), pointer :: jtemp71
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buildingLayer => BuildingLayer_jcast(j_event%jm_getRtsLayer_0())
        jtemp71 => this%jm_getUnitWaypointBehavior_0()
        call jtemp71%jm_moveAwayFromBuilding_1(j_buildingLayer)
  end subroutine

  recursive function UnitLayer_jm_getVehicleProperties_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(VehicleProperties), pointer :: jresult
        jresult => this%f_vehicleProperties
        return
  end function

  recursive subroutine UnitLayer_jm_damage_2(this, j_damage, j_damageType)
    class(UnitLayer), target :: this
    integer(4), value :: j_damage
    integer(4), value :: j_damageType
    class(Health), pointer :: jtemp72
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
            jtemp72 => this%jm_getHealthInterface_0()
            call jtemp72%jm_damage_1(j_damage)
        end if
  end subroutine

  recursive function UnitLayer_jm_getDamage_1(this, j_damageType) result(jresult)
    class(UnitLayer), target :: this
    integer(4), value :: j_damageType
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive subroutine UnitLayer_jm_setDestroyed_1(this, j_destroyed)
    class(UnitLayer), target :: this
    logical, value :: j_destroyed
    integer(4) :: j_damage
    class(WaypointEventHandler), pointer :: jtemp73
    class(TrackingEventHandler), pointer :: jtemp74
    class(BuildingEventHandler), pointer :: jtemp75
    class(Health), pointer :: jtemp76
    class(Health), pointer :: jtemp77
    class(PlayerQueue), pointer :: jtemp78
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'setDestroyed')
        call this%AdvancedRTSGameLayer%jm_setDestroyed_1(j_destroyed)
        if (this%jm_isDestroyed_0()) then
            associate (jstaticref12 => this%jm_getGroupInterface_0())
            jtemp73 => WaypointEventHandlerFactory_jm_getInstance_1(jstaticref12((0) + 1))
            end associate
            call jtemp73%jm_removeListener_1(this%jm_getUnitWaypointBehavior_0())
            jtemp74 => TrackingEventHandler_jm_getInstance_0()
            call jtemp74%jm_removeListener_1(this)
            jtemp75 => BuildingEventHandler_jm_getInstance_0()
            call jtemp75%jm_removeListener_1(this)
            jtemp76 => this%jm_getHealthInterface_0()
            if ((.not. jtemp76%jm_isAlive_0())) then
                jtemp77 => this%jm_getHealthInterface_0()
                j_damage = jtemp77%jm_getMaxHealth_0()
                if ((j_damage > 10)) then
                    jtemp78 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                    call jtemp78%jm_add_1(ExplosionBasicSound_jm_getInstance_0())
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

  recursive function UnitLayer_jm_getLoad_0(this) result(jresult)
    class(UnitLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_resourceLoad
        return
  end function

  recursive subroutine UnitLayer_jm_clearResourceAnimation_0(this)
    class(UnitLayer), target :: this
    class(NullIndexedAnimationFactory), pointer :: jtemp79
        jtemp79 => NullIndexedAnimationFactory_jm_getFactoryInstance_0()
        this%f_resourceAnimation => IndexedAnimation_jcast(jtemp79%jm_getInstance_1(0))
  end subroutine

  recursive subroutine UnitLayer_jm_setLoad_1(this, j_resource)
    class(UnitLayer), target :: this
    integer(4), value :: j_resource
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((j_resource > 0)) then
            this%f_resourceAnimation => this%f_initResourceAnimation
        else
            call this%jm_clearResourceAnimation_0()
        end if
        this%f_resourceLoad = j_resource
  end subroutine

  recursive subroutine UnitLayer_jm_addLoad_1(this, j_resource)
    class(UnitLayer), target :: this
    integer(4), value :: j_resource
        this%f_resourceLoad = (this%f_resourceLoad + j_resource)
  end subroutine

  recursive subroutine UnitLayer_jm_handleCost_1(this, j_ownerLayer)
    class(UnitLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    class(CapitalEventHandler), pointer :: jtemp80
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%jm_getLoad_0() > 0)) then
            call this%f_CAPITAL_EVENT%jm_setValue_1(this%jm_getLoad_0())
            associate (jstaticref13 => j_ownerLayer%jm_getGroupInterface_0())
            jtemp80 => CapitalEventHandlerFactory_jm_getInstance_1(jstaticref13((0) + 1))
            end associate
            call jtemp80%jm_fireEvent_1(this%f_CAPITAL_EVENT)
            call this%jm_setLoad_1(0)
        end if
  end subroutine

  recursive function UnitLayer_jm_createHudPaintable_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(RTSLayerHudPaintable), pointer :: j_rtsLayerHudPaintable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rtsLayerHudPaintable => RTSLayerHudPaintable_jm_getInstance_0()
        call j_rtsLayerHudPaintable%jm_setBasicColorP_1(this%f_allBinaryGameLayerManagerP%jm_getForegroundBasicColor_0())
        call j_rtsLayerHudPaintable%jm_setRtsLayer_1(this)
        jresult => j_rtsLayerHudPaintable
        return
  end function

  recursive function UnitLayer_jm_getHudPaintable_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    class(RTSLayerHudPaintable), pointer :: j_rtsLayerHudPaintable
        j_rtsLayerHudPaintable => RTSLayerHudPaintable_jm_getInstance_0()
        jresult => j_rtsLayerHudPaintable
        return
  end function

  recursive function UnitLayer_jm_getType_0(this) result(jresult)
    class(UnitLayer), target :: this
    integer(4) :: jresult
        jresult = 1
        return
  end function

  recursive function UnitLayer_jm_getStaticType_0() result(jresult)
    integer(4) :: jresult
        jresult = 1
        return
  end function

  recursive function UnitLayer_jm_getUnitWaypointBehavior_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(UnitWaypointBehavior), pointer :: jresult
        jresult => UnitWaypointBehavior_jcast(this%jm_getWaypointBehavior_0())
        return
  end function

  recursive function UnitLayer_jm_getTrackingEvent_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(TrackingEvent), pointer :: jresult
        jresult => this%f_trackingEvent
        return
  end function

  recursive function UnitLayer_jm_getCaptionAnimationHelper_0(this) result(jresult)
    class(UnitLayer), target :: this
    class(CaptionAnimationHelperBase), pointer :: jresult
        jresult => this%f_captionAnimationHelper
        return
  end function

  recursive function UnitLayer_jm_isSelfUpgradeable_0(this) result(jresult)
    class(UnitLayer), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function UnitLayer_jm_getMaxResourceLoad_0(this) result(jresult)
    class(UnitLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_maxResourceLoad
        return
  end function

  recursive function UnitLayer_jm_getPartialpositionlist_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
        jresult => UnitLayer_jstatic_partialPositionList()
        return
  end function
end module UnitLayer_m

