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
! package org.allbinary.game.layer
module AdvancedRTSGameLayer_m
  use JR_m
  use Canvas_m
  use AnimationInterfaceFactoryInterface_m
  use NullAnimationFactory_m
  use NullIndexedAnimationFactory_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use ShakeAnimationListener_m
  use Direction_m
  use DirectionFactory_m
  use GameTypeFactory_m
  use DestroyedEvent_m
  use DestroyedEventHandler_m
  use DestroyedEventListenerInterface_m
  use Health_m
  use Group_m
  use GroupFactory_m
  use GameKeyEventFactory_m
  use NullRTSFormInputFactory_m
  use RTSFormInput_m
  use BuildingEventHandler_m
  use Waypoint2LogHelper_m
  use Waypoint2SelectedLogHelper_m
  use WaypointBase_m
  use WaypointLogHelper_m
  use WaypointRunnableLogHelper_m
  use WaypointRunnableSelectedLogHelper_m
  use WaypointSelectedLogHelper_m
  use RemoteInfo_m
  use NullTickable_m
  use TickableInterface_m
  use TileLayerPositionIntoViewPosition_m
  use Rectangle_m
  use RectangleFactory_m
  use AllBinaryLayer_m
  use StringUtil_m
  use AngleInfo_m
  use FrameUtil_m
  use AllBinaryVibrationME_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use GeographicMapDirectionUtil_m
  use BasicArrayList_m
  use ViewPositionBase_m
  use RTSLayer_m
  use NullPathFindingLayer_m
  use AdvancedRTSProperties_m
  use PathFindingLayerInterface_m
  use WaypointBehaviorBase_m
  use AdvancedRTSPlayerLayerInterface_m
  use RTSPlayerLayerInterface_m
  use RTSLayerUtil_m
  use RotationAnimation_m
  implicit none

  type, extends(RTSLayer) :: AdvancedRTSGameLayer
    class(ShakeAnimationListener), pointer :: f_shakeListener => null()
    class(AllBinaryVibrationME), pointer :: f_vibration => null()
    integer(4) :: f_duration = 0
    class(PathFindingLayerInterface), pointer :: f_parentLayer => null()
    class(TickableInterface), pointer :: f_waypointBehaviorBase => null()
  contains
    procedure :: jm_updateWaypointBehavior_1 => AdvancedRTSGameLayer_jm_updateWaypointBehavior_1
    procedure :: jm_initVisibility_1 => AdvancedRTSGameLayer_jm_initVisibility_1
    procedure :: jm_construct_1 => AdvancedRTSGameLayer_jm_construct_1
    procedure :: jm_setDestroyed_1 => AdvancedRTSGameLayer_jm_setDestroyed_1
    procedure :: jm_getParentLayer_0 => AdvancedRTSGameLayer_jm_getParentLayer_0
    procedure :: jm_setParentLayer_1 => AdvancedRTSGameLayer_jm_setParentLayer_1
    procedure :: jm_getWaypointBehavior_0 => AdvancedRTSGameLayer_jm_getWaypointBehavior_0
    procedure :: jm_setWaypointBehavior_1 => AdvancedRTSGameLayer_jm_setWaypointBehavior_1
    procedure :: jm_getWaypointLogHelper_0 => AdvancedRTSGameLayer_jm_getWaypointLogHelper_0
    procedure :: jm_getWaypoint2LogHelper_0 => AdvancedRTSGameLayer_jm_getWaypoint2LogHelper_0
    procedure :: jm_getWaypointRunnableLogHelper_0 => AdvancedRTSGameLayer_jm_getWaypointRunnableLogHelper_0
    procedure :: jm_shouldAddWaypointFromBuilding_0 => AdvancedRTSGameLayer_jm_shouldAddWaypointFromBuilding_0
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => AdvancedRTSGameLayer_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_buildingChase_2 => AdvancedRTSGameLayer_jm_buildingChase_2
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => AdvancedRTSGameLayer_jm_getSurroundingGeographicMapCel_6d635304
    procedure :: jm_setSelected_1 => AdvancedRTSGameLayer_jm_setSelected_1
    procedure :: jm_onDestroyed_1 => AdvancedRTSGameLayer_jm_onDestroyed_1
  end type

  ! AdvancedRTSGameLayer used as a DestroyedEventListenerInterface
  type, extends(DestroyedEventListenerInterface) :: AdvancedRTSGameLayer_jas_DestroyedEventListenerInterface
    class(AdvancedRTSGameLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_onDestroyed_1 => AdvancedRTSGameLayer_jas_DestroyedEventListenerInterfa_80b2b67d
  end type


contains

  function AdvancedRTSGameLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSGameLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSGameLayer)
      jresult => object
    class is (AdvancedRTSGameLayer_jas_DestroyedEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function AdvancedRTSGameLayer_jas_DestroyedEventListenerInterface_jnew(object) result(jresult)
    class(AdvancedRTSGameLayer), target :: object
    class(AdvancedRTSGameLayer_jas_DestroyedEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AdvancedRTSGameLayer'
    jresult%jtarget => object
  end function

  recursive subroutine AdvancedRTSGameLayer_jas_DestroyedEventListenerInterfa_80b2b67d(this, j_destroyedEvent)
    class(AdvancedRTSGameLayer_jas_DestroyedEventListenerInterface), target :: this
    class(DestroyedEvent), target, optional :: j_destroyedEvent
    call this%jtarget%jm_onDestroyed_1(j_destroyedEvent)
  end subroutine

  recursive function AdvancedRTSGameLayer_jnew_18(j_remoteInfo, j_parentLayer, j_advancedRTSProperties, j_groupInterface, j_rootName, j_name, j_healthInterface, j_rtsFormInput, j_animationInterfaceFactoryInterface, j_emptyAnimationInterfaceFactoryInterface, j_baseAnimationInterfaceFactoryInterface, j_buildAnimationInterfaceFactoryInterface, j_verticleBuildAnimationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_x, j_y, j_viewPosition) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(PathFindingLayerInterface), target, optional :: j_parentLayer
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
    class(ViewPositionBase), target, optional :: j_viewPosition
    class(AdvancedRTSGameLayer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdvancedRTSGameLayer'
    
    
    
    this%f_parentLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
    this%f_waypointBehaviorBase => NullTickable_jm_getInstance_0()
        continue ! super()
        call this%jm_setVisible_1(.false.)
        call this%jm_setWaypointBehavior_1(WaypointBehaviorBase_jnew_0())
        this%f_shakeListener => j_advancedRTSProperties%f_shakeListener
        this%f_vibration => j_advancedRTSProperties%f_vibration
        this%f_duration = j_advancedRTSProperties%f_duration
        call this%jm_setParentLayer_1(j_parentLayer)
  end function

  recursive function AdvancedRTSGameLayer_jm_createSimulated_0() result(jresult)
    class(AdvancedRTSGameLayer), pointer :: jresult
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
        jresult => AdvancedRTSGameLayer_jnew_18(RemoteInfo_jstatic_REMOTE_INFO(), NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER(), AdvancedRTSProperties_jm_createPropertiesSimulated_0(), jtemp1%f_NULL_GROUP_ARRAY, jtemp2%f_EMPTY_STRING, jtemp3%f_EMPTY_STRING, Health_jstatic_NULL_HEALTH(), NullRTSFormInputFactory_jm_getInstance_0(), j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_jm_getFactoryInstance_0(), RectangleFactory_jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition_jnew_0())
        return
  end function

  recursive subroutine AdvancedRTSGameLayer_jm_updateWaypointBehavior_1(this, j_geographicMapInterface)
    class(AdvancedRTSGameLayer), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(WaypointBase), pointer :: jtemp4
    class(WaypointBehaviorBase), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSLayer%jm_updateWaypointBehavior_1(j_geographicMapInterface)
        jtemp5 => this%jm_getWaypointBehavior_0()
        jtemp4 => jtemp5%jm_getWaypoint_0()
        call jtemp4%jm_setAllBinaryGameLayerManager_1(this%f_allBinaryGameLayerManagerP)
  end subroutine

  recursive subroutine AdvancedRTSGameLayer_jm_initVisibility_1(this, j_rtsPlayerLayerInterface)
    class(AdvancedRTSGameLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AdvancedRTSPlayerLayerInterface), pointer :: j_advancedRTSPlayerLayerInterface
    class(GameTypeFactory), pointer :: jtemp6
    logical :: jsc_N93711
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_advancedRTSPlayerLayerInterface => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface)
        jsc_N93711 = j_advancedRTSPlayerLayerInterface%jm_isLocalPlayer_0()
        if (.not. jsc_N93711) then
            jtemp6 => GameTypeFactory_jm_getInstance_0()
            jsc_N93711 = (j_advancedRTSPlayerLayerInterface%jm_getGameType_0() == jtemp6%f_BOT)
        end if
        if (jsc_N93711) then
            call this%jm_setVisible_1(.true.)
        else
            call this%jm_setVisible_1(.false.)
        end if
  end subroutine

  recursive subroutine AdvancedRTSGameLayer_jm_construct_1(this, j_rtsPlayerLayerInterface)
    class(AdvancedRTSGameLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(BuildingEventHandler), pointer :: jtemp7
    class(WaypointBehaviorBase), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSLayer%jm_construct_1(j_rtsPlayerLayerInterface)
        call this%jm_initVisibility_1(j_rtsPlayerLayerInterface)
        jtemp8 => this%jm_getWaypointBehavior_0()
        jtemp7 => BuildingEventHandler_jm_getInstance_0()
        call jtemp7%jm_addListenerInterface_1(jtemp8%jm_getWaypoint_0())
  end subroutine

  recursive subroutine AdvancedRTSGameLayer_jm_setDestroyed_1(this, j_destroyed)
    class(AdvancedRTSGameLayer), target :: this
    logical, value :: j_destroyed
    class(BuildingEventHandler), pointer :: jtemp9
    class(WaypointBehaviorBase), pointer :: jtemp10
    class(BuildingEventHandler), pointer :: jtemp11
    class(DestroyedEventHandler), pointer :: jtemp12
    class(RTSLayerUtil), pointer :: jtemp13
    class(WaypointBehaviorBase), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSLayer%jm_setDestroyed_1(j_destroyed)
        if (this%jm_isDestroyed_0()) then
            jtemp10 => this%jm_getWaypointBehavior_0()
            jtemp9 => BuildingEventHandler_jm_getInstance_0()
            call jtemp9%jm_removeListener_1(jtemp10%jm_getWaypoint_0())
            jtemp11 => BuildingEventHandler_jm_getInstance_0()
            call jtemp11%jm_removeListener_1(this)
            jtemp12 => DestroyedEventHandler_jm_getInstance_0()
            call jtemp12%jm_addListener_1(this)
            jtemp14 => this%jm_getWaypointBehavior_0()
            jtemp13 => RTSLayerUtil_jm_getInstance_0()
            call jtemp13%jm_destroyAndClear_1(jtemp14%jm_getOwnedWaypointList_0())
        end if
  end subroutine

  recursive function AdvancedRTSGameLayer_jm_getParentLayer_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        jresult => this%f_parentLayer
        return
  end function

  recursive subroutine AdvancedRTSGameLayer_jm_setParentLayer_1(this, j_parentLayer)
    class(AdvancedRTSGameLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_parentLayer
        this%f_parentLayer => j_parentLayer
  end subroutine

  recursive function AdvancedRTSGameLayer_jm_getWaypointBehavior_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(WaypointBehaviorBase), pointer :: jresult
        jresult => WaypointBehaviorBase_jcast(this%f_waypointBehaviorBase)
        return
  end function

  recursive subroutine AdvancedRTSGameLayer_jm_setWaypointBehavior_1(this, j_unitWaypointHelper)
    class(AdvancedRTSGameLayer), target :: this
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointHelper
        this%f_waypointBehaviorBase => j_unitWaypointHelper
  end subroutine

  recursive function AdvancedRTSGameLayer_jm_getWaypointLogHelper_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(WaypointLogHelper), pointer :: jresult
        jresult => this%f_waypointLogHelperP
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_getWaypoint2LogHelper_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(Waypoint2LogHelper), pointer :: jresult
        jresult => this%f_waypoint2LogHelperP
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_getWaypointRunnableLogHelper_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(WaypointRunnableLogHelper), pointer :: jresult
        jresult => this%f_waypointRunnableLogHelperP
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_shouldAddWaypointFromBuilding_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    logical :: jresult
    class(AdvancedRTSGameLayer), pointer :: j_parentAdvancedRTSGameLayer
        if ((.not. JR_same(this%f_parentLayer, NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()))) then
            j_parentAdvancedRTSGameLayer => AdvancedRTSGameLayer_jcast(this%f_parentLayer)
            if ((j_parentAdvancedRTSGameLayer%jm_getType_0() /= 1)) then
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    logical :: jresult
        if ((this%jm_getType_0() /= 1)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_buildingChase_2(this, j_allbinaryLayer, j_cellPosition) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    logical :: jresult
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(Direction), pointer :: j_buildingDirection
    class(AngleInfo), pointer :: j_angleInfo
    integer(4) :: j_angle
    class(GameKeyEventFactory), pointer :: j_gameKeyEventFactory
    class(GeographicMapDirectionUtil), pointer :: jtemp15
    class(RotationAnimation), pointer :: jtemp16
    class(FrameUtil), pointer :: jtemp17
    class(DirectionFactory), pointer :: jtemp18
    class(DirectionFactory), pointer :: jtemp19
    class(DirectionFactory), pointer :: jtemp20
    class(DirectionFactory), pointer :: jtemp21
    class(BasicArrayList), pointer :: jtemp22
    class(BasicArrayList), pointer :: jtemp23
    class(BasicArrayList), pointer :: jtemp24
    class(BasicArrayList), pointer :: jtemp25
    class(BasicArrayList), pointer :: jtemp26
    class(BasicArrayList), pointer :: jtemp27
    class(BasicArrayList), pointer :: jtemp28
    class(BasicArrayList), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => this%jm_getCurrentGeographicMapCellPosition_0()
        jtemp15 => GeographicMapDirectionUtil_jm_getInstance_0()
        j_buildingDirection => jtemp15%jm_getDirectionFromCellPositionToAdjacentCellPosition_2(j_geographicMapCellPosition, j_cellPosition)
        jtemp16 => this%jm_getRotationAnimationInterface_0()
        j_angleInfo => jtemp16%jm_getAngleInfoP_0()
        jtemp17 => FrameUtil_jm_getInstance_0()
        j_angle = jtemp17%jm_adjustAngleToFrameAngle_1((j_angleInfo%jm_getAngle_0() + 90))
        j_gameKeyEventFactory => GameKeyEventFactory_jm_getInstance_0()
        jtemp18 => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_buildingDirection, jtemp18%f_UP)) then
            call this%f_rtsLayer2LogHelper%jm_buildingAbove_1(this)
            if (((j_angle > 180) .and. (j_angle < 360))) then
                call this%f_rtsLayer2LogHelper%jm_buildingChaseLeft_2(this, j_angle)
                jtemp29 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp29%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_LEFT()))
                if ((j_angle <= 190)) then
                    jresult = .true.
                    return
                end if
            else
                call this%f_rtsLayer2LogHelper%jm_buildingChaseRight_2(this, j_angle)
                jtemp28 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp28%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_RIGHT()))
                if ((j_angle >= 170)) then
                    jresult = .true.
                    return
                end if
            end if
        else
            jtemp19 => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_buildingDirection, jtemp19%f_DOWN)) then
            call this%f_rtsLayer2LogHelper%jm_buildingDown_1(this)
            if (((j_angle > 180) .and. (j_angle < 360))) then
                call this%f_rtsLayer2LogHelper%jm_buildingChaseLeft_2(this, j_angle)
                jtemp27 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp27%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_RIGHT()))
                if ((j_angle > 315)) then
                    jresult = .true.
                    return
                end if
            else
                call this%f_rtsLayer2LogHelper%jm_buildingChaseRight_2(this, j_angle)
                jtemp26 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp26%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_LEFT()))
                if ((j_angle < 45)) then
                    jresult = .true.
                    return
                end if
            end if
        else
            jtemp20 => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_buildingDirection, jtemp20%f_LEFT)) then
            call this%f_rtsLayer2LogHelper%jm_buildingLeft_0()
            if (((j_angle > 90) .and. (j_angle < 270))) then
                call this%f_rtsLayer2LogHelper%jm_buildingChaseDown_2(this, j_angle)
                jtemp25 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp25%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_LEFT()))
                if ((j_angle < 135)) then
                    jresult = .true.
                    return
                end if
            else
                call this%f_rtsLayer2LogHelper%jm_buildingChaseUp_2(this, j_angle)
                jtemp24 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp24%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_RIGHT()))
                if ((j_angle > 45)) then
                    jresult = .true.
                    return
                end if
            end if
        else
            jtemp21 => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_buildingDirection, jtemp21%f_RIGHT)) then
            call this%f_rtsLayer2LogHelper%jm_buildingRight_0()
            if (((j_angle > 90) .and. (j_angle < 270))) then
                call this%f_rtsLayer2LogHelper%jm_buildingChaseDown_2(this, j_angle)
                jtemp23 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp23%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_RIGHT()))
                if ((j_angle > 225)) then
                    jresult = .true.
                    return
                end if
            else
                call this%f_rtsLayer2LogHelper%jm_buildingChaseUp_2(this, j_angle)
                jtemp22 => this%jm_getGameKeyEventList_0()
                jdiscardBoolean = jtemp22%jm_add_1(j_gameKeyEventFactory%jm_getInstanceForKey_2(this, Canvas_jstatic_LEFT()))
                if (((j_angle < 315) .and. (j_angle > 180))) then
                    jresult = .true.
                    return
                end if
            end if
        else
            jresult = .true.
            return
        end if
        end if
        end if
        end if
        jresult = .false.
        return
  end function

  recursive function AdvancedRTSGameLayer_jm_getSurroundingGeographicMapCel_6d635304(this) result(jresult)
    class(AdvancedRTSGameLayer), target :: this
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        call this%f_geographicMapCellPositionAreaBase%jm_update_1(j_geographicMapInterface)
        jresult => this%f_geographicMapCellPositionAreaBase%jm_getSurroundingGeographicMapCellPositionList_0()
        return
  end function

  recursive subroutine AdvancedRTSGameLayer_jm_setSelected_1(this, j_selected)
    class(AdvancedRTSGameLayer), target :: this
    logical, value :: j_selected
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSLayer%jm_setSelected_1(j_selected)
        if (this%f_debug) then
            if (j_selected) then
                this%f_waypointLogHelperP => WaypointSelectedLogHelper_jm_getInstance_0()
                this%f_waypoint2LogHelperP => Waypoint2SelectedLogHelper_jm_getInstance_0()
                this%f_waypointRunnableLogHelperP => WaypointRunnableSelectedLogHelper_jm_getInstance_0()
            else
                this%f_waypointLogHelperP => WaypointLogHelper_jm_getInstance_0()
                this%f_waypoint2LogHelperP => Waypoint2LogHelper_jm_getInstance_0()
                this%f_waypointRunnableLogHelperP => WaypointRunnableLogHelper_jm_getInstance_0()
            end if
        end if
  end subroutine

  recursive subroutine AdvancedRTSGameLayer_jm_onDestroyed_1(this, j_destroyedEvent)
    class(AdvancedRTSGameLayer), target :: this
    class(DestroyedEvent), target, optional :: j_destroyedEvent
    class(AllBinaryLayer), pointer :: j_layerInterface
    class(WaypointBase), pointer :: j_waypoint
    class(DestroyedEventHandler), pointer :: jtemp30
    class(WaypointBehaviorBase), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_layerInterface => j_destroyedEvent%jm_getLayerInterface_0()
            if (JR_same(j_layerInterface, this)) then
                jtemp30 => DestroyedEventHandler_jm_getInstance_0()
                call jtemp30%jm_removeListener_1(this)
                jtemp31 => this%jm_getWaypointBehavior_0()
                j_waypoint => WaypointBase_jcast(jtemp31%jm_getWaypoint_0())
                call j_waypoint%jm_reset_0()
            end if
  end subroutine
end module AdvancedRTSGameLayer_m

