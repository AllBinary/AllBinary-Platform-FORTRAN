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
module UnitWaypointBehavior_m
  use JR_m
  use PrimaryWaypointHelper_m
  use AdvancedRTSGameLayer_m
  use RTSLayerEvent_m
  use SensorAction_m
  use SensorActionFactory_m
  use WaypointBehaviorBase_m
  use BuildingLayer_m
  use CollidableDestroyableDamageableLayer_m
  use WaypointEventListenerInterface_m
  use BasicColorFactory_m
  use AllBinaryLayer_m
  use ForcedLogUtil_m
  use StringMaker_m
  use StringUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  use CommonSeps_m
  use TimeDelayHelper_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use Integer_m
  use UnitWaypointStrings_m
  use UnitLayer_m
  use CaptionAnimationHelperBase_m
  implicit none

  type, extends(WaypointBehaviorBase) :: UnitWaypointBehavior
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(UnitWaypointStrings), pointer :: f_unitWaypointStrings => null()
    integer(4) :: f_longWeaponRange = 0
    class(SensorAction), pointer :: f_sensorAction => null()
    class(TimeDelayHelper), pointer :: f_completeTimeDelayHelper => null()
    class(GeographicMapCellHistory), pointer :: f_currentGeographicMapCellHistoryP => null()
    class(GeographicMapCellPosition), pointer :: f_lastPathGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_currentPathGeographicMapCellPosition => null()
    class(CollidableDestroyableDamageableLayer), pointer :: f_FAKE_WAYPOINT_LAYER => null()
    class(BasicArrayList), pointer :: f_targetList => null()
    class(BasicArrayList), pointer :: f_possibleTargetList => null()
    class(UnitLayer), pointer :: f_associatedAdvancedRTSGameLayer => null()
    logical :: f_moving = .false.
    logical :: f_movingFromStopped = .false.
    class(BasicArrayList), pointer :: f_waypointPathsListP => null()
    integer(4) :: f_currentTargetDistance = 0
    class(CollidableDestroyableDamageableLayer), pointer :: f_currentTargetLayerInterfaceP => null()
    logical :: f_trackingWaypoint = .false.
    class(TimeDelayHelper), pointer :: f_repeatedToLong => null()
  contains
    procedure :: jm_initRange_1 => UnitWaypointBehavior_jm_initRange_1
    procedure :: jm_onEvent_1 => UnitWaypointBehavior_jm_onEvent_1
    procedure :: jm_onWaypointEvent_1 => UnitWaypointBehavior_jm_onWaypointEvent_1
    procedure :: jm_addWaypointFromUser_1 => UnitWaypointBehavior_jm_addWaypointFromUser_1
    procedure :: jm_addWaypointFromBuilding_1 => UnitWaypointBehavior_jm_addWaypointFromBuilding_1
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => UnitWaypointBehavior_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_insertWaypoint_2 => UnitWaypointBehavior_jm_insertWaypoint_2
    procedure :: jm_move_0 => UnitWaypointBehavior_jm_move_0
    procedure :: jm_setRandomGeographicMapCellHistory_1 => UnitWaypointBehavior_jm_setRandomGeographicMapCellHistory_1
    procedure :: jm_setGeographicMapCellHistoryPath_1 => UnitWaypointBehavior_jm_setGeographicMapCellHistoryPath_1
    procedure :: jm_canInsertWaypoint_2 => UnitWaypointBehavior_jm_canInsertWaypoint_2
    procedure :: jm_addBuildingChase_2 => UnitWaypointBehavior_jm_addBuildingChase_2
    procedure :: jm_moveAwayFromBuilding_1 => UnitWaypointBehavior_jm_moveAwayFromBuilding_1
    procedure :: jm_needToMove_0 => UnitWaypointBehavior_jm_needToMove_0
    procedure :: jm_getMovementLogicAsString_0 => UnitWaypointBehavior_jm_getMovementLogicAsString_0
    procedure :: jm_isMovingFromStopped_0 => UnitWaypointBehavior_jm_isMovingFromStopped_0
    procedure :: jm_setMovingFromStopped_1 => UnitWaypointBehavior_jm_setMovingFromStopped_1
    procedure :: jm_setWaypointPathsList_1 => UnitWaypointBehavior_jm_setWaypointPathsList_1
    procedure :: jm_getWaypointPathsList_0 => UnitWaypointBehavior_jm_getWaypointPathsList_0
    procedure :: jm_isMoving_0 => UnitWaypointBehavior_jm_isMoving_0
    procedure :: jm_setMoving_1 => UnitWaypointBehavior_jm_setMoving_1
    procedure :: jm_isTrackingWaypoint_0 => UnitWaypointBehavior_jm_isTrackingWaypoint_0
    procedure :: jm_getPossibleTargetList_0 => UnitWaypointBehavior_jm_getPossibleTargetList_0
    procedure :: jm_setLastPathGeographicMapCellPosition_1 => UnitWaypointBehavior_jm_setLastPathGeographicMapCellPosition_1
    procedure :: jm_getLastPathGeographicMapCellPosition_0 => UnitWaypointBehavior_jm_getLastPathGeographicMapCellPosition_0
    procedure :: jm_setCurrentPathGeographicMapCellPosition_1 => UnitWaypointBehavior_jm_setCurrentPathGeographicMapCel_0e7deb52
    procedure :: jm_getCurrentPathGeographicMapCellPosition_0 => UnitWaypointBehavior_jm_getCurrentPathGeographicMapCel_76fbe745
    procedure :: jm_setSensorAction_1 => UnitWaypointBehavior_jm_setSensorAction_1
    procedure :: jm_getSensorAction_0 => UnitWaypointBehavior_jm_getSensorAction_0
    procedure :: jm_setCurrentTargetLayerInterface_1 => UnitWaypointBehavior_jm_setCurrentTargetLayerInterface_1
    procedure :: jm_getCurrentTargetLayerInterface_0 => UnitWaypointBehavior_jm_getCurrentTargetLayerInterface_0
    procedure :: jm_setCurrentTargetDistance_1 => UnitWaypointBehavior_jm_setCurrentTargetDistance_1
    procedure :: jm_getCurrentTargetDistance_0 => UnitWaypointBehavior_jm_getCurrentTargetDistance_0
    procedure :: jm_getCompleteTimeDelayHelper_0 => UnitWaypointBehavior_jm_getCompleteTimeDelayHelper_0
    procedure :: jm_getCurrentGeographicMapCellHistory_0 => UnitWaypointBehavior_jm_getCurrentGeographicMapCellHistory_0
    procedure :: jm_setTrackingWaypoint_1 => UnitWaypointBehavior_jm_setTrackingWaypoint_1
  end type

  ! UnitWaypointBehavior used as a WaypointEventListenerInterface
  type, extends(WaypointEventListenerInterface) :: UnitWaypointBehavior_jas_WaypointEventListenerInterface
    class(UnitWaypointBehavior), pointer :: jtarget => null()
  contains
    procedure :: jm_onWaypointEvent_1 => UnitWaypointBehavior_jas_WaypointEventListenerInterfac_8ce95278
  end type


contains

  function UnitWaypointBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitWaypointBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitWaypointBehavior)
      jresult => object
    class is (UnitWaypointBehavior_jas_WaypointEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function UnitWaypointBehavior_jas_WaypointEventListenerInterface_jnew(object) result(jresult)
    class(UnitWaypointBehavior), target :: object
    class(UnitWaypointBehavior_jas_WaypointEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UnitWaypointBehavior'
    jresult%jtarget => object
  end function

  recursive subroutine UnitWaypointBehavior_jas_WaypointEventListenerInterfac_8ce95278(this, j_event)
    class(UnitWaypointBehavior_jas_WaypointEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    call this%jtarget%jm_onWaypointEvent_1(j_event)
  end subroutine

  recursive function UnitWaypointBehavior_jnew_2(j_associatedAdvancedRTSGameLayer, j_fakeWaypoint) result(this)
    class(UnitLayer), target, optional :: j_associatedAdvancedRTSGameLayer
    class(CollidableDestroyableDamageableLayer), target, optional :: j_fakeWaypoint
    class(UnitWaypointBehavior), pointer :: this
    class(BasicArrayListUtil), pointer :: jtemp3
    class(SensorActionFactory), pointer :: jtemp1
    class(BasicArrayListUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UnitWaypointBehavior'
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_unitWaypointStrings => UnitWaypointStrings_jm_getInstance_0()
    this%f_longWeaponRange = 0
    jtemp1 => SensorActionFactory_jm_getInstance_0()
    this%f_sensorAction => jtemp1%f_ATTACK
    
    
    this%f_lastPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_currentPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    
    
    
    
    this%f_moving = .false.
    this%f_movingFromStopped = .false.
    jtemp2 => BasicArrayListUtil_jm_getInstance_0()
    this%f_waypointPathsListP => jtemp2%jm_getImmutableInstance_0()
    this%f_currentTargetDistance = Integer_jstatic_MAX_VALUE()
    this%f_currentTargetLayerInterfaceP => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
    
    this%f_repeatedToLong => TimeDelayHelper_jnew_1(22000)
        this%f_associatedAdvancedRTSGameLayer => j_associatedAdvancedRTSGameLayer
        this%f_completeTimeDelayHelper => TimeDelayHelper_jnew_1(30000)
        this%f_targetList => BasicArrayListD_jnew_0()
        this%f_possibleTargetList => BasicArrayListD_jnew_0()
        jtemp3 => BasicArrayListUtil_jm_getInstance_0()
        call this%jm_setWaypointPathsList_1(jtemp3%jm_getImmutableInstance_0())
        this%f_currentGeographicMapCellHistoryP => GeographicMapCellHistory_jnew_0()
        this%f_FAKE_WAYPOINT_LAYER => j_fakeWaypoint
  end function

  recursive subroutine UnitWaypointBehavior_jm_initRange_1(this, j_weaponRange)
    class(UnitWaypointBehavior), target :: this
    integer(4), value :: j_weaponRange
        this%f_longWeaponRange = (j_weaponRange / 2)
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_onEvent_1(this, j_eventObject)
    class(UnitWaypointBehavior), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp4%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_onWaypointEvent_1(this, j_event)
    class(UnitWaypointBehavior), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    class(AdvancedRTSGameLayer), pointer :: j_advancedRTSGameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_advancedRTSGameLayer => AdvancedRTSGameLayer_jcast(j_event%jm_getRtsLayer_0())
        call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_onWaypointEvent_2(this%f_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
        if (this%f_associatedAdvancedRTSGameLayer%jm_isSelected_0()) then
            call this%jm_addWaypointFromUser_1(j_advancedRTSGameLayer)
        else if (j_advancedRTSGameLayer%jm_shouldAddWaypointFromBuilding_0()) then
            call this%jm_addWaypointFromBuilding_1(j_advancedRTSGameLayer)
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_addWaypointFromUser_1(this, j_advancedRTSGameLayer)
    class(UnitWaypointBehavior), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_advancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_addWaypointFromBuilding_1(this, j_advancedRTSGameLayer)
    class(UnitWaypointBehavior), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_advancedRTSGameLayer
    class(PrimaryWaypointHelper), pointer :: jtemp5
    logical :: jsc_N80934
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => PrimaryWaypointHelper_jm_getInstance_0()
        jsc_N80934 = JR_same(j_advancedRTSGameLayer, jtemp5%jm_getWaypointLayer_0())
        if (.not. jsc_N80934) then
            jsc_N80934 = (j_advancedRTSGameLayer%jm_getParentLayer_0() == this%f_associatedAdvancedRTSGameLayer%jm_getParentLayer_0())
        end if
        if (jsc_N80934) then
            if ((.not. this%f_targetList%jm_contains_1(j_advancedRTSGameLayer))) then
                call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_addWaypointFromBuilding_2(this%f_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
                if (j_advancedRTSGameLayer%jm_isDestroyed_0()) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jdiscardBoolean = this%f_targetList%jm_add_1(j_advancedRTSGameLayer)
                call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_addWaypointFromBuildingList_3(this%f_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer, this%f_targetList)
            end if
        end if
  end subroutine

  recursive function UnitWaypointBehavior_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function UnitWaypointBehavior_jm_insertWaypoint_2(this, j_index, j_rtsLayer) result(jresult)
    class(UnitWaypointBehavior), target :: this
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%jm_canInsertWaypoint_2(j_index, j_rtsLayer)) then
            call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_insertWaypoint_4(this%f_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, this%jm_getName_0())
            if (j_rtsLayer%jm_isDestroyed_0()) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            call this%f_targetList%jm_addAt_2(j_index, j_rtsLayer)
            call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_insertWaypointList_5(this%f_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, this%jm_getName_0(), this%f_targetList)
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_move_0(this)
    class(UnitWaypointBehavior), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%jm_isMoving_0()) then
            call this%jm_setMovingFromStopped_1(.false.)
        else
            call this%jm_setMovingFromStopped_1(.true.)
        end if
        call this%jm_setMoving_1(.false.)
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_setRandomGeographicMapCellHistory_1(this, j_pathsList)
    class(UnitWaypointBehavior), target :: this
    class(BasicArrayList), target, optional :: j_pathsList
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_geographicMapCellPositionBasicArrayList
    class(BasicArrayListUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_pathsList%jm_size_0()
        call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_setRandomGeographicMapCellHistoryList_2(this%f_associatedAdvancedRTSGameLayer, j_pathsList)
        if ((j_size > 0)) then
            jtemp6 => BasicArrayListUtil_jm_getInstance_0()
            j_geographicMapCellPositionBasicArrayList => BasicArrayList_jcast(jtemp6%jm_getRandom_1(j_pathsList))
            call this%jm_setGeographicMapCellHistoryPath_1(j_geographicMapCellPositionBasicArrayList)
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_setGeographicMapCellHistoryPath_1(this, j_geographicMapCellPositionBasicArrayList)
    class(UnitWaypointBehavior), target :: this
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
    class(CaptionAnimationHelperBase), pointer :: jtemp7
    class(BasicColorFactory), pointer :: jtemp8
    class(TimeDelayHelper), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_lastPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        if (this%f_associatedAdvancedRTSGameLayer%f_showMoreCaptionStates) then
            jtemp8 => BasicColorFactory_jm_getInstance_0()
            jtemp7 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
            call jtemp7%jm_update_2(this%f_unitWaypointStrings%f_PATHING, jtemp8%f_GREEN)
        end if
        call this%f_currentGeographicMapCellHistoryP%jm_init_0()
        call this%f_associatedAdvancedRTSGameLayer%jm_init_2(this%f_currentGeographicMapCellHistoryP, j_geographicMapCellPositionBasicArrayList)
        call this%jm_setTrackingWaypoint_1(.true.)
        jtemp9 => this%jm_getCompleteTimeDelayHelper_0()
        call jtemp9%jm_setStartTimeTNT_0()
  end subroutine

  recursive function UnitWaypointBehavior_jm_canInsertWaypoint_2(this, j_index, j_rtsLayer) result(jresult)
    class(UnitWaypointBehavior), target :: this
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    logical :: jresult
        if ((this%f_targetList%jm_size_0() > 4)) then
            continue
        else if (this%f_targetList%jm_contains_1(j_rtsLayer)) then
            continue
        else
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_addBuildingChase_2(this, j_allbinaryLayer, j_cellPosition)
    class(UnitWaypointBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    continue
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_moveAwayFromBuilding_1(this, j_buildingLayer)
    class(UnitWaypointBehavior), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: j_list
    class(BasicArrayList), pointer :: j_pathsList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => this%f_associatedAdvancedRTSGameLayer%jm_getCurrentGeographicMapCellPosition_0()
        j_list => j_buildingLayer%f_geographicMapCellPositionAreaBase%jm_getOccupyingGeographicMapCellPositionList_0()
        if (j_list%jm_contains_1(j_geographicMapCellPosition)) then
            if (this%jm_insertWaypoint_2(0, this%f_FAKE_WAYPOINT_LAYER)) then
                call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_moveAwayFromBuilding_1(this%f_associatedAdvancedRTSGameLayer)
                call this%jm_setCurrentTargetLayerInterface_1(CollidableDestroyableDamageableLayer_jcast(this%f_FAKE_WAYPOINT_LAYER))
                j_pathsList => j_buildingLayer%jm_getMoveOutOfBuildAreaPath_1(j_geographicMapCellPosition)
                call this%f_associatedAdvancedRTSGameLayer%jm_setClosestGeographicMapCellHistory_1(j_pathsList)
            end if
        end if
  end subroutine

  recursive function UnitWaypointBehavior_jm_needToMove_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_message
    class(SensorActionFactory), pointer :: jtemp10
    logical :: jsc_N83321
    logical :: jsc_N83325
    logical :: jsc_N83384
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_associatedAdvancedRTSGameLayer%f_waypointLogHelperP%jm_needToMove_2(this%f_associatedAdvancedRTSGameLayer, this)
        jsc_N83325 = this%jm_isTrackingWaypoint_0()
        if (.not. jsc_N83325) then
            jtemp10 => SensorActionFactory_jm_getInstance_0()
            jsc_N83325 = JR_same(this%f_sensorAction, jtemp10%f_EVADE)
        end if
        jsc_N83321 = jsc_N83325
        if (.not. jsc_N83321) then
            jsc_N83384 = (.not. JR_same(this%f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))
            if (jsc_N83384) then
                jsc_N83384 = (this%jm_getCurrentTargetDistance_0() >= (this%f_longWeaponRange + this%f_currentTargetLayerInterfaceP%jm_getHalfHeight_0()))
            end if
            jsc_N83321 = (jsc_N83384)
        end if
        if (jsc_N83321) then
            call this%f_repeatedToLong%jm_setStartTimeTNT_0()
            jresult = .true.
            return
        end if
        if (this%f_repeatedToLong%jm_isTimeTNT_0()) then
            j_message = ('Repeating too long: ' // JR_toString(this%jm_getMovementLogicAsString_0()))
            call ForcedLogUtil_jm_log_2(j_message, this%f_associatedAdvancedRTSGameLayer)
        end if
        jresult = .false.
        return
  end function

  recursive function UnitWaypointBehavior_jm_getMovementLogicAsString_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('isTrackingWaypoint: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isTrackingWaypoint_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' sensorAction: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sensorAction%f_name)
        jdiscardRef => j_stringBuffer%jm_append_1(' getCurrentTargetLayerInterface: ')
        jtemp11 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%jm_toString_1(this%f_currentTargetLayerInterfaceP))
        if ((.not. JR_same(this%f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))) then
            jdiscardRef => j_stringBuffer%jm_append_1(' Target Range: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getCurrentTargetDistance_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' >= ')
            jdiscardRef => j_stringBuffer%jm_appendint_1((this%f_longWeaponRange + this%f_currentTargetLayerInterfaceP%jm_getHalfHeight_0()))
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function UnitWaypointBehavior_jm_isMovingFromStopped_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    logical :: jresult
        jresult = this%f_movingFromStopped
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setMovingFromStopped_1(this, j_movingFromStopped)
    class(UnitWaypointBehavior), target :: this
    logical, value :: j_movingFromStopped
        this%f_movingFromStopped = j_movingFromStopped
  end subroutine

  recursive subroutine UnitWaypointBehavior_jm_setWaypointPathsList_1(this, j_waypointPathsList)
    class(UnitWaypointBehavior), target :: this
    class(BasicArrayList), target, optional :: j_waypointPathsList
        this%f_waypointPathsListP => j_waypointPathsList
  end subroutine

  recursive function UnitWaypointBehavior_jm_getWaypointPathsList_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_waypointPathsListP
        return
  end function

  recursive function UnitWaypointBehavior_jm_isMoving_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    logical :: jresult
        jresult = this%f_moving
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setMoving_1(this, j_moving)
    class(UnitWaypointBehavior), target :: this
    logical, value :: j_moving
        this%f_moving = j_moving
  end subroutine

  recursive function UnitWaypointBehavior_jm_isTrackingWaypoint_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    logical :: jresult
        jresult = this%f_trackingWaypoint
        return
  end function

  recursive function UnitWaypointBehavior_jm_getPossibleTargetList_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_possibleTargetList
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setLastPathGeographicMapCellPosition_1(this, j_lastPathGeographicMapCellPosition)
    class(UnitWaypointBehavior), target :: this
    class(GeographicMapCellPosition), target, optional :: j_lastPathGeographicMapCellPosition
        this%f_lastPathGeographicMapCellPosition => j_lastPathGeographicMapCellPosition
  end subroutine

  recursive function UnitWaypointBehavior_jm_getLastPathGeographicMapCellPosition_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_lastPathGeographicMapCellPosition
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setCurrentPathGeographicMapCel_0e7deb52(this, j_currentPathGeographicMapCellPosition)
    class(UnitWaypointBehavior), target :: this
    class(GeographicMapCellPosition), target, optional :: j_currentPathGeographicMapCellPosition
        this%f_currentPathGeographicMapCellPosition => j_currentPathGeographicMapCellPosition
  end subroutine

  recursive function UnitWaypointBehavior_jm_getCurrentPathGeographicMapCel_76fbe745(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_currentPathGeographicMapCellPosition
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setSensorAction_1(this, j_sensorAction)
    class(UnitWaypointBehavior), target :: this
    class(SensorAction), target, optional :: j_sensorAction
        this%f_sensorAction => j_sensorAction
  end subroutine

  recursive function UnitWaypointBehavior_jm_getSensorAction_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(SensorAction), pointer :: jresult
        jresult => this%f_sensorAction
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setCurrentTargetLayerInterface_1(this, j_currentTargetLayerInterface)
    class(UnitWaypointBehavior), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_currentTargetLayerInterface
        this%f_currentTargetLayerInterfaceP => j_currentTargetLayerInterface
  end subroutine

  recursive function UnitWaypointBehavior_jm_getCurrentTargetLayerInterface_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        jresult => this%f_currentTargetLayerInterfaceP
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setCurrentTargetDistance_1(this, j_currentTargetDistance)
    class(UnitWaypointBehavior), target :: this
    integer(4), value :: j_currentTargetDistance
        this%f_currentTargetDistance = j_currentTargetDistance
  end subroutine

  recursive function UnitWaypointBehavior_jm_getCurrentTargetDistance_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    integer(4) :: jresult
        jresult = this%f_currentTargetDistance
        return
  end function

  recursive function UnitWaypointBehavior_jm_getCompleteTimeDelayHelper_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(TimeDelayHelper), pointer :: jresult
        jresult => this%f_completeTimeDelayHelper
        return
  end function

  recursive function UnitWaypointBehavior_jm_getCurrentGeographicMapCellHistory_0(this) result(jresult)
    class(UnitWaypointBehavior), target :: this
    class(GeographicMapCellHistory), pointer :: jresult
        jresult => this%f_currentGeographicMapCellHistoryP
        return
  end function

  recursive subroutine UnitWaypointBehavior_jm_setTrackingWaypoint_1(this, j_trackingWaypoint)
    class(UnitWaypointBehavior), target :: this
    logical, value :: j_trackingWaypoint
        this%f_trackingWaypoint = j_trackingWaypoint
  end subroutine
end module UnitWaypointBehavior_m

