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
module UnitWaypointBehavior2_m
  use JR_m
  use J2MEUtil_m
  use Features_m
  use SteeringVisitor_m
  use AdvancedRTSGameLayer_m
  use MultipassWaypointPathRunnable_m
  use RTSLayer_m
  use WaypointPathRunnable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CommonStrings_m
  use StringMaker_m
  use LogUtil_m
  use PathFindingLayerInterface_m
  use WaypointPathRunnableBase_m
  use CollidableDestroyableDamageableLayer_m
  use WaypointBase_m
  use TrackingEventHandler_m
  use GPoint_m
  use BasicColorFactory_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use NullUtil_m
  use BooleanFactory_m
  use LayerDistanceUtil_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  use PathFindingThreadPool_m
  use ThreadPool_m
  use TimeDelayHelper_m
  use Integer_m
  use UnitWaypointBehavior_m
  use UnitWaypointStrings_m
  use UnitLayer_m
  use CaptionAnimationHelperBase_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(UnitWaypointBehavior) :: UnitWaypointBehavior2
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicColorFactory), pointer :: f_basicColorFactory => null()
    class(LayerDistanceUtil), pointer :: f_layerDistanceUtil => null()
    class(ThreadPool), pointer :: f_pathFindingThreadPool => null()
    class(TimeDelayHelper), pointer :: f_progressTimeDelayHelper => null()
    class(BasicArrayList), pointer :: f_wanderPathsList => null()
    class(WaypointPathRunnableBase), pointer :: f_waypointPathRunnable => null()
    integer(4) :: f_sensorRange = 0
    integer(4) :: f_closeRange = 0
    class(GeographicMapCellPosition), pointer :: f_nextUnvisitedPathGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_afterNextUnvisitedPathGeographicMapCellPosition => null()
    logical :: f_waitingOnTargetPath = .false.
    logical :: f_waitingOnWaypointPath = .false.
    class(CollidableDestroyableDamageableLayer), pointer :: f_targetWithoutCachedPathLayerInterface => null()
    class(BuildingSteeringVisitor), pointer :: f_buildingSteeringVisitor => null()
  contains
    procedure :: jm_initRange_1 => UnitWaypointBehavior2_jm_initRange_1
    procedure :: jm_getNextUnvisitedPathGeographicMapCellPosition_0 => UnitWaypointBehavior2_jm_getNextUnvisitedPathGeographi_38b972bc
    procedure :: jm_isRunning_0 => UnitWaypointBehavior2_jm_isRunning_0
    procedure :: jm_processTick_1 => UnitWaypointBehavior2_jm_processTick_1
    procedure :: jm_onEnemyMovement_1 => UnitWaypointBehavior2_jm_onEnemyMovement_1
    procedure :: jm_processPossibleTarget_2 => UnitWaypointBehavior2_jm_processPossibleTarget_2
    procedure :: jm_teleportIfNoProgress_0 => UnitWaypointBehavior2_jm_teleportIfNoProgress_0
    procedure :: jm_setTarget_2 => UnitWaypointBehavior2_jm_setTarget_2
    procedure :: jm_setTargetPath_0 => UnitWaypointBehavior2_jm_setTargetPath_0
    procedure :: jm_setGeographicMapCellHistoryPath_1 => UnitWaypointBehavior2_jm_setGeographicMapCellHistoryPath_1
    procedure :: jm_processWaypoint_0 => UnitWaypointBehavior2_jm_processWaypoint_0
    procedure :: jm_wander_0 => UnitWaypointBehavior2_jm_wander_0
    procedure :: jm_visitIfAtMidPoint_1 => UnitWaypointBehavior2_jm_visitIfAtMidPoint_1
    procedure :: jm_processTargetList_0 => UnitWaypointBehavior2_jm_processTargetList_0
    procedure :: jm_processTargeting_0 => UnitWaypointBehavior2_jm_processTargeting_0
    procedure :: jm_updateCurrentPathGeographicMapCellPosition_0 => UnitWaypointBehavior2_jm_updateCurrentPathGeographicMa_41f86f84
    procedure :: jm_setWaypointPath_1 => UnitWaypointBehavior2_jm_setWaypointPath_1
    procedure :: jm_runWaypointPathTask_1 => UnitWaypointBehavior2_jm_runWaypointPathTask_1
    procedure :: jm_removeWaypoint_2 => UnitWaypointBehavior2_jm_removeWaypoint_2
    procedure :: jm_clearTarget_0 => UnitWaypointBehavior2_jm_clearTarget_0
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => UnitWaypointBehavior2_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_isCloseRange_2 => UnitWaypointBehavior2_jm_isCloseRange_2
    procedure :: jm_isInSensorRange_2 => UnitWaypointBehavior2_jm_isInSensorRange_2
    procedure :: jm_getCurrentTargetingStateString_0 => UnitWaypointBehavior2_jm_getCurrentTargetingStateString_0
    procedure :: jm_addWaypointFromUser_1 => UnitWaypointBehavior2_jm_addWaypointFromUser_1
    procedure :: jm_addBuildingChase_2 => UnitWaypointBehavior2_jm_addBuildingChase_2
    procedure :: jm_buildingChase_2 => UnitWaypointBehavior2_jm_buildingChase_2
  end type

  class(BasicArrayList), pointer, save :: UnitWaypointBehavior2_jcell_runningWaypointPathList => null()
  logical, save :: UnitWaypointBehavior2_jset_runningWaypointPathList = .false.
  character(len=:), allocatable, save :: UnitWaypointBehavior2_jcell_TARGET_DISTANCE
  logical, save :: UnitWaypointBehavior2_jset_TARGET_DISTANCE = .false.
  character(len=:), allocatable, save :: UnitWaypointBehavior2_jcell_TARGET_LAYER
  logical, save :: UnitWaypointBehavior2_jset_TARGET_LAYER = .false.

contains

  function UnitWaypointBehavior2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitWaypointBehavior2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitWaypointBehavior2)
      jresult => object
    end select
  end function

  function UnitWaypointBehavior2_jstatic_runningWaypointPathList() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. UnitWaypointBehavior2_jset_runningWaypointPathList) then
      UnitWaypointBehavior2_jset_runningWaypointPathList = .true.
      UnitWaypointBehavior2_jcell_runningWaypointPathList => BasicArrayListD_jnew_0()
    end if
    jresult => UnitWaypointBehavior2_jcell_runningWaypointPathList
  end function

  subroutine UnitWaypointBehavior2_jsetstatic_runningWaypointPathList(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    UnitWaypointBehavior2_jset_runningWaypointPathList = .true.
    if (present(jvalue)) then
      UnitWaypointBehavior2_jcell_runningWaypointPathList => jvalue
    else
      UnitWaypointBehavior2_jcell_runningWaypointPathList => null()
    end if
  end subroutine

  function UnitWaypointBehavior2_jstatic_TARGET_DISTANCE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitWaypointBehavior2_jset_TARGET_DISTANCE) then
      UnitWaypointBehavior2_jset_TARGET_DISTANCE = .true.
      UnitWaypointBehavior2_jcell_TARGET_DISTANCE = 'Target Distance'
    end if
    jresult = UnitWaypointBehavior2_jcell_TARGET_DISTANCE
  end function

  subroutine UnitWaypointBehavior2_jsetstatic_TARGET_DISTANCE(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitWaypointBehavior2_jset_TARGET_DISTANCE = .true.
    UnitWaypointBehavior2_jcell_TARGET_DISTANCE = jvalue
  end subroutine

  function UnitWaypointBehavior2_jstatic_TARGET_LAYER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UnitWaypointBehavior2_jset_TARGET_LAYER) then
      UnitWaypointBehavior2_jset_TARGET_LAYER = .true.
      UnitWaypointBehavior2_jcell_TARGET_LAYER = 'Target Layer'
    end if
    jresult = UnitWaypointBehavior2_jcell_TARGET_LAYER
  end function

  subroutine UnitWaypointBehavior2_jsetstatic_TARGET_LAYER(jvalue)
    character(len=*), intent(in) :: jvalue
    UnitWaypointBehavior2_jset_TARGET_LAYER = .true.
    UnitWaypointBehavior2_jcell_TARGET_LAYER = jvalue
  end subroutine

  recursive function UnitWaypointBehavior2_jnew_2(j_ownerAdvancedRTSGameLayer, j_fakeWaypoint) result(this)
    class(UnitLayer), target, optional :: j_ownerAdvancedRTSGameLayer
    class(AdvancedRTSGameLayer), target, optional :: j_fakeWaypoint
    class(UnitWaypointBehavior2), pointer :: this
    class(Features), pointer :: j_features
    allocate(this)
    this%jclass = 'UnitWaypointBehavior2'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_unitWaypointStrings => UnitWaypointStrings_jm_getInstance_0()
    this%f_basicColorFactory => BasicColorFactory_jm_getInstance_0()
    this%f_layerDistanceUtil => LayerDistanceUtil_jm_getInstance_0()
    this%f_pathFindingThreadPool => PathFindingThreadPool_jm_getInstance_0()
    
    
    
    this%f_sensorRange = 0
    this%f_closeRange = 0
    this%f_nextUnvisitedPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_afterNextUnvisitedPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    
    
    this%f_targetWithoutCachedPathLayerInterface => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
    this%f_buildingSteeringVisitor => BuildingSteeringVisitor_jnew_0()
        continue ! super()
        this%f_progressTimeDelayHelper => TimeDelayHelper_jnew_1(5000)
        this%f_wanderPathsList => BasicArrayListD_jnew_0()
        j_features => Features_jm_getInstance_0()
        this%f_waypointPathRunnable => merge(MultipassWaypointPathRunnable_jnew_0(), WaypointPathRunnable_jnew_0(), J2MEUtil_jm_isHTML_0())
  end function

  recursive subroutine UnitWaypointBehavior2_jm_initRange_1(this, j_weaponRange)
    class(UnitWaypointBehavior2), target :: this
    integer(4), value :: j_weaponRange
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%UnitWaypointBehavior%jm_initRange_1(j_weaponRange)
        this%f_closeRange = j_weaponRange
        this%f_sensorRange = (j_weaponRange * 4)
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_initRange_3(this%f_associatedAdvancedRTSGameLayer, this%f_closeRange, this%f_sensorRange)
  end subroutine

  recursive function UnitWaypointBehavior2_jm_getNextUnvisitedPathGeographi_38b972bc(this) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_nextUnvisitedPathGeographicMapCellPosition
        return
  end function

  recursive function UnitWaypointBehavior2_jm_isRunning_0(this) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    logical :: jresult
        if (this%f_waypointPathRunnable%jm_isRunning_0()) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine UnitWaypointBehavior2_jm_processTick_1(this, j_allBinaryLayerManager)
    class(UnitWaypointBehavior2), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_waypointPathRunnable%jm_isRunning_0()) then
            if ((.not. JR_same(this%f_waypointPathsListP, UnitWaypointBehavior2_jstatic_runningWaypointPathList()))) then
                call this%f_waypointPathRunnable%jm_setRunning_1(.false.)
                if (this%f_waitingOnTargetPath) then
                    call this%jm_setTargetPath_0()
                else if (this%f_waitingOnWaypointPath) then
                    call this%jm_setWaypointPath_1(AdvancedRTSGameLayer_jcast(this%f_waypointPathRunnable%jm_getTargetLayer_0()))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            else
                return
            end if
        end if
        call this%jm_processTargetList_0()
        if ((.not. this%f_waypointPathRunnable%jm_isRunning_0())) then
            call this%jm_processWaypoint_0()
        else
            return
        end if
        if ((.not. this%f_waypointPathRunnable%jm_isRunning_0())) then
            call this%jm_processTargeting_0()
        else
            return
        end if
        if ((.not. this%f_waypointPathRunnable%jm_isRunning_0())) then
            call this%jm_teleportIfNoProgress_0()
        else
            return
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_onEnemyMovement_1(this, j_layerInterface)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_layerInterface
    integer(4) :: j_anotherTargetDistance
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anotherTargetDistance = this%f_layerDistanceUtil%jm_getDistance_2(this%f_associatedAdvancedRTSGameLayer, j_layerInterface)
        if (JR_same(j_layerInterface, this%f_currentTargetLayerInterfaceP)) then
            call this%jm_setCurrentTargetDistance_1(j_anotherTargetDistance)
        else
            call this%jm_processPossibleTarget_2(j_layerInterface, j_anotherTargetDistance)
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_processPossibleTarget_2(this, j_layerInterface, j_anotherTargetDistance)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    logical :: j_isShorterThanCurrentTargetDistance
    logical :: j_isCurrentTargetDestroyed
    logical :: jsc_N83563
    logical :: jsc_N83718
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isShorterThanCurrentTargetDistance = (this%jm_getCurrentTargetDistance_0() > j_anotherTargetDistance)
        jsc_N83563 = (this%f_currentTargetLayerInterfaceP /= CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        if (jsc_N83563) then
            jsc_N83563 = this%f_currentTargetLayerInterfaceP%jm_isDestroyed_0()
        end if
        j_isCurrentTargetDestroyed = jsc_N83563
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processPossibleTarget_6(this%f_associatedAdvancedRTSGameLayer, this, j_layerInterface, j_anotherTargetDistance, j_isShorterThanCurrentTargetDistance, j_isCurrentTargetDestroyed)
        jsc_N83718 = this%jm_isWaypointListEmptyOrOnlyTargets_0()
        if (jsc_N83718) then
            jsc_N83718 = this%jm_isInSensorRange_2(j_layerInterface, j_anotherTargetDistance)
        end if
        if ((jsc_N83718 .and. ((j_isShorterThanCurrentTargetDistance .or. j_isCurrentTargetDestroyed)))) then
            call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processSetTarget_4(this%f_associatedAdvancedRTSGameLayer, this, j_layerInterface, j_anotherTargetDistance)
            call this%jm_setTarget_2(j_layerInterface, j_anotherTargetDistance)
        else if ((this%jm_isCloseRange_2(j_layerInterface, j_anotherTargetDistance) .and. ((j_isShorterThanCurrentTargetDistance .or. j_isCurrentTargetDestroyed)))) then
            call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processPossibleTargetCloser_4(this%f_associatedAdvancedRTSGameLayer, this, j_layerInterface, j_anotherTargetDistance)
            call this%jm_setTarget_2(j_layerInterface, j_anotherTargetDistance)
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_teleportIfNoProgress_0(this)
    class(UnitWaypointBehavior2), target :: this
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(PathFindingLayerInterface), pointer :: jtemp1
    class(TimeDelayHelper), pointer :: jtemp2
    class(BasicArrayList), pointer :: jtemp3
    logical :: jsc_N84167
    logical :: jsc_N84218
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N84167 = this%jm_isTrackingWaypoint_0()
        if (.not. jsc_N84167) then
            jtemp1 => this%f_associatedAdvancedRTSGameLayer%jm_getParentLayer_0()
            jsc_N84167 = jtemp1%jm_isDestroyed_0()
        end if
        if (jsc_N84167) then
            jsc_N84218 = this%f_progressTimeDelayHelper%jm_isTimeTNT_0()
            if (jsc_N84218) then
                jsc_N84218 = (.not. JR_same(this%f_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))
            end if
            if (jsc_N84218) then
                call this%f_associatedAdvancedRTSGameLayer%jm_teleportTo_1(this%f_nextUnvisitedPathGeographicMapCellPosition)
            end if
            jtemp2 => this%jm_getCompleteTimeDelayHelper_0()
            if (jtemp2%jm_isTimeTNT_0()) then
                jtemp3 => this%f_currentGeographicMapCellHistoryP%jm_getTracked_0()
                j_geographicMapCellPosition => GeographicMapCellPosition_jcast(jtemp3%jm_get_1((this%f_currentGeographicMapCellHistoryP%jm_getSize_0() - 1)))
                call this%f_associatedAdvancedRTSGameLayer%jm_teleportTo_1(j_geographicMapCellPosition)
            end if
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_setTarget_2(this, j_layerInterface, j_anotherTargetDistance)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(PathFindingLayerInterface), pointer :: j_pathFindingLayerInterface
    class(WaypointBase), pointer :: j_waypoint
    class(BasicArrayList), pointer :: j_list
    class(CaptionAnimationHelperBase), pointer :: jtemp4
    class(BasicColorFactory), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    logical :: jsc_N84817
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_setTarget_4(this%f_associatedAdvancedRTSGameLayer, this, j_layerInterface, j_anotherTargetDistance)
        jtemp5 => BasicColorFactory_jm_getInstance_0()
        jtemp4 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
        call jtemp4%jm_update_2(this%f_unitWaypointStrings%f_TARGET, jtemp5%f_GREEN)
        call this%f_associatedAdvancedRTSGameLayer%jm_setLoad_1(0)
        call this%jm_setCurrentTargetDistance_1(j_anotherTargetDistance)
        call this%jm_setCurrentTargetLayerInterface_1(j_layerInterface)
        call this%jm_setTrackingWaypoint_1(.false.)
        call this%f_targetList%jm_clear_0()
        jsc_N84817 = (.not. this%jm_isCloseRange_2(j_layerInterface, j_anotherTargetDistance))
        if (jsc_N84817) then
            jsc_N84817 = this%jm_canInsertWaypoint_2(0, this%f_currentTargetLayerInterfaceP)
        end if
        if (jsc_N84817) then
            j_geographicMapCellPosition => this%f_associatedAdvancedRTSGameLayer%jm_getCurrentGeographicMapCellPosition_0()
            j_pathFindingLayerInterface => PathFindingLayerInterface_jcast(this%f_currentTargetLayerInterfaceP)
            jtemp6 => j_pathFindingLayerInterface%jm_getWaypointBehavior_0()
            j_waypoint => jtemp6%jm_getWaypoint_0()
            j_list => j_waypoint%jm_getPathsListFromCacheOnly_1(j_geographicMapCellPosition)
            call this%jm_setWaypointPathsList_1(j_list)
            if ((.not. associated(this%f_waypointPathsListP))) then
                this%f_targetWithoutCachedPathLayerInterface => this%f_currentTargetLayerInterfaceP
            else if ((this%f_waypointPathsListP%jm_size_0() /= 0)) then
                call this%jm_setTargetPath_0()
            end if
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_setTargetPath_0(this)
    class(UnitWaypointBehavior2), target :: this
    class(CaptionAnimationHelperBase), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_currentTargetLayerInterfaceP /= CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
            if (this%f_currentTargetLayerInterfaceP%jm_isDestroyed_0()) then
                call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_setTargetPath_1(this%f_associatedAdvancedRTSGameLayer)
                jtemp7 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                call jtemp7%jm_update_2(this%f_unitWaypointStrings%f_KILL, this%f_basicColorFactory%f_ORANGE)
                call this%jm_clearTarget_0()
                return
            end if
            if ((this%f_currentTargetLayerInterfaceP == this%f_waypointPathRunnable%jm_getTargetLayer_0())) then
                call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_setTargetPathIgnoreNewPath_2(this%f_associatedAdvancedRTSGameLayer, this)
                call this%jm_insertWaypoint_2(0, this%f_currentTargetLayerInterfaceP)
                call this%jm_setRandomGeographicMapCellHistory_1(this%f_waypointPathsListP)
            end if
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_setGeographicMapCellHistoryPath_1(this, j_geographicMapCellPositionBasicArrayList)
    class(UnitWaypointBehavior2), target :: this
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setCurrentPathGeographicMapCellPosition_1(SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())
        this%f_nextUnvisitedPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        call this%UnitWaypointBehavior%jm_setGeographicMapCellHistoryPath_1(j_geographicMapCellPositionBasicArrayList)
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_processWaypoint_0(this)
    class(UnitWaypointBehavior2), target :: this
    integer(4) :: j_size
    class(AdvancedRTSGameLayer), pointer :: j_targetLayer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: j_list
    class(AdvancedRTSGameLayer), pointer :: j_oldWaypointLayer
    class(WaypointBase), pointer :: jtemp8
    class(WaypointBehaviorBase), pointer :: jtemp9
    class(CaptionAnimationHelperBase), pointer :: jtemp10
    class(WaypointBase), pointer :: jtemp11
    class(WaypointBehaviorBase), pointer :: jtemp12
    class(CaptionAnimationHelperBase), pointer :: jtemp13
    class(CaptionAnimationHelperBase), pointer :: jtemp14
    logical :: jsc_N86722
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_targetList%jm_size_0()
        if ((j_size > 0)) then
            j_targetLayer => AdvancedRTSGameLayer_jcast(this%f_targetList%jm_get_1(0))
            call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processWaypoint_4(this%f_associatedAdvancedRTSGameLayer, this, j_targetLayer, j_size)
            if (j_targetLayer%jm_isDestroyed_0()) then
                jtemp14 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                call jtemp14%jm_update_2(this%f_unitWaypointStrings%f_WAYPOINT_DESTROYED_SHORT, this%f_basicColorFactory%f_YELLOW)
                call this%jm_removeWaypoint_2(j_targetLayer, this%f_unitWaypointStrings%f_WAYPOINT_DESTROYED)
            else
                j_geographicMapCellPosition => this%f_associatedAdvancedRTSGameLayer%jm_getCurrentGeographicMapCellPosition_0()
                if (this%jm_isTrackingWaypoint_0()) then
                    call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processWaypointTracked_2(this%f_associatedAdvancedRTSGameLayer, this)
                    if (this%jm_visitIfAtMidPoint_1(j_geographicMapCellPosition)) then
                        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processWaypointTrackedVisit_2(this%f_associatedAdvancedRTSGameLayer, j_geographicMapCellPosition)
                    end if
                    jsc_N86722 = this%f_currentGeographicMapCellHistoryP%jm_isAllVisited2_0()
                    if (jsc_N86722) then
                        jsc_N86722 = (this%f_currentTargetLayerInterfaceP /= CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
                    end if
                    if (jsc_N86722) then
                        j_oldWaypointLayer => AdvancedRTSGameLayer_jcast(this%f_currentTargetLayerInterfaceP)
                        jtemp12 => j_oldWaypointLayer%jm_getWaypointBehavior_0()
                        jtemp11 => jtemp12%jm_getWaypoint_0()
                        call jtemp11%jm_visit_1(this%f_associatedAdvancedRTSGameLayer)
                        jtemp13 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                        call jtemp13%jm_update_2(this%f_unitWaypointStrings%f_ALL_VISITED_SHORT, this%f_basicColorFactory%f_GREEN)
                        call this%jm_removeWaypoint_2(AdvancedRTSGameLayer_jcast(this%f_currentTargetLayerInterfaceP), this%f_unitWaypointStrings%f_ALL_VISITED)
                    end if
                else if (((.not. associated(this%f_currentTargetLayerInterfaceP)) .or. this%f_waypointOverridesAttacking)) then
                    jtemp9 => j_targetLayer%jm_getWaypointBehavior_0()
                    jtemp8 => jtemp9%jm_getWaypoint_0()
                    j_list => jtemp8%jm_getPathsListFromCacheOnly_1(j_geographicMapCellPosition)
                    call this%jm_setWaypointPathsList_1(j_list)
                    if ((.not. associated(this%f_waypointPathsListP))) then
                        this%f_waitingOnWaypointPath = .true.
                        jtemp10 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                        call jtemp10%jm_update_2(this%f_unitWaypointStrings%f_THINKING, this%f_basicColorFactory%f_GREEN)
                        call this%jm_runWaypointPathTask_1(j_targetLayer)
                        return
                    end if
                    call this%jm_setWaypointPath_1(j_targetLayer)
                end if
            end if
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_wander_0(this)
    class(UnitWaypointBehavior2), target :: this
    class(CaptionAnimationHelperBase), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_currentGeographicMapCellHistoryP%jm_isAllVisited2_0()) then
            call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_wander_1(this%f_associatedAdvancedRTSGameLayer)
            jtemp15 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
            call jtemp15%jm_update_2(this%f_unitWaypointStrings%f_WANDERING, this%f_basicColorFactory%f_RED)
            call this%f_wanderPathsList%jm_clear_0()
            jdiscardBoolean = this%f_wanderPathsList%jm_add_1(this%f_associatedAdvancedRTSGameLayer%jm_getSurroundingGeographicMapCellPositionList_0())
            call this%jm_setRandomGeographicMapCellHistory_1(this%f_wanderPathsList)
        end if
        jdiscardBoolean = this%jm_visitIfAtMidPoint_1(this%jm_getCurrentPathGeographicMapCellPosition_0())
        call this%jm_updateCurrentPathGeographicMapCellPosition_0()
        call this%f_associatedAdvancedRTSGameLayer%jm_trackTo_1(this%f_unitWaypointStrings%f_NEXT_PATH_NODE)
  end subroutine

  recursive function UnitWaypointBehavior2_jm_visitIfAtMidPoint_1(this, j_geographicMapCellPosition) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    class(UnitLayer), pointer :: j_unitLayer
    class(GPoint), pointer :: j_point
    class(GPoint), pointer :: j_afterNextPoint
    logical :: j_beyondMidPoint
        j_unitLayer => this%f_associatedAdvancedRTSGameLayer
        if (((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) .and. JR_same(this%f_nextUnvisitedPathGeographicMapCellPosition, j_geographicMapCellPosition))) then
            j_point => j_geographicMapCellPosition%jm_getMidPoint_0()
            j_afterNextPoint => this%f_afterNextUnvisitedPathGeographicMapCellPosition%jm_getMidPoint_0()
            j_beyondMidPoint = .true.
            if ((j_geographicMapCellPosition%jm_getColumn_0() == this%f_afterNextUnvisitedPathGeographicMapCellPosition%jm_getColumn_0())) then
                continue
            else if ((j_point%jm_getX_0() < j_afterNextPoint%jm_getX_0())) then
                if (((j_unitLayer%jm_getXP_0() + j_unitLayer%jm_getHalfWidth_0()) < j_point%jm_getX_0())) then
                    j_beyondMidPoint = .false.
                end if
            else
                if (((j_unitLayer%jm_getXP_0() + j_unitLayer%jm_getHalfWidth_0()) > j_point%jm_getX_0())) then
                    j_beyondMidPoint = .false.
                end if
            end if
            if ((j_geographicMapCellPosition%jm_getRow_0() == this%f_afterNextUnvisitedPathGeographicMapCellPosition%jm_getRow_0())) then
                continue
            else if ((j_point%jm_getY_0() < j_afterNextPoint%jm_getY_0())) then
                if (((j_unitLayer%jm_getYP_0() + j_unitLayer%jm_getHalfHeight_0()) < j_point%jm_getY_0())) then
                    j_beyondMidPoint = .false.
                end if
            else
                if (((j_unitLayer%jm_getYP_0() + j_unitLayer%jm_getHalfHeight_0()) > j_point%jm_getY_0())) then
                    j_beyondMidPoint = .false.
                end if
            end if
            if (j_beyondMidPoint) then
                jresult = this%f_currentGeographicMapCellHistoryP%jm_visit_1(j_geographicMapCellPosition)
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine UnitWaypointBehavior2_jm_processTargetList_0(this)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), pointer :: j_layerInterface
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp16
    class(BasicArrayList), pointer :: jtemp17
    class(BasicArrayList), pointer :: jtemp18
    class(CaptionAnimationHelperBase), pointer :: jtemp19
    class(BasicArrayList), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_targetWithoutCachedPathLayerInterface => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
        jtemp18 => this%jm_getPossibleTargetList_0()
        j_index = (jtemp18%jm_size_0() - 1)
        do while ((j_index >= 0))
            jtemp16 => this%jm_getPossibleTargetList_0()
            j_layerInterface => AdvancedRTSGameLayer_jcast(jtemp16%jm_get_1(j_index))
            if (j_layerInterface%jm_isDestroyed_0()) then
                jtemp17 => this%jm_getPossibleTargetList_0()
                jdiscardBoolean = jtemp17%jm_remove_1(j_layerInterface)
            else
                call this%jm_onEnemyMovement_1(j_layerInterface)
            end if
            j_index = j_index - 1
        end do
        if ((.not. JR_same(this%f_targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))) then
            this%f_waitingOnTargetPath = .true.
            jtemp19 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
            call jtemp19%jm_update_2(this%f_unitWaypointStrings%f_THINKING_ABOUT_TARGET, this%f_basicColorFactory%f_GREEN)
            call this%jm_runWaypointPathTask_1(AdvancedRTSGameLayer_jcast(this%f_currentTargetLayerInterfaceP))
        end if
        jtemp20 => this%jm_getPossibleTargetList_0()
        call jtemp20%jm_clear_0()
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_processTargeting_0(this)
    class(UnitWaypointBehavior2), target :: this
    integer(4) :: j_dx
    integer(4) :: j_dy
    class(GPoint), pointer :: j_point
    class(PathFindingLayerInterface), pointer :: jtemp21
    class(CaptionAnimationHelperBase), pointer :: jtemp22
    class(CaptionAnimationHelperBase), pointer :: jtemp23
    logical :: jsc_N89047
    logical :: jsc_N89086
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N89047 = (this%f_currentTargetLayerInterfaceP /= CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        if (jsc_N89047) then
            jsc_N89086 = this%jm_isInSensorRange_2(this%f_currentTargetLayerInterfaceP, this%jm_getCurrentTargetDistance_0())
            if (.not. jsc_N89086) then
                jsc_N89086 = this%jm_isTrackingWaypoint_0()
            end if
            jsc_N89047 = (jsc_N89086)
        end if
        if (jsc_N89047) then
            if (this%f_currentTargetLayerInterfaceP%jm_isDestroyed_0()) then
                call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_targetDestroyed_1(this%f_associatedAdvancedRTSGameLayer)
                jtemp23 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                call jtemp23%jm_update_2(this%f_unitWaypointStrings%f_KILL, this%f_basicColorFactory%f_ORANGE)
                call this%jm_clearTarget_0()
                return
            end if
            j_dx = 0
            j_dy = 0
            if (this%jm_isTrackingWaypoint_0()) then
                call this%jm_updateCurrentPathGeographicMapCellPosition_0()
                j_point => this%f_nextUnvisitedPathGeographicMapCellPosition%jm_getMidPoint_0()
                j_dx = ((this%f_associatedAdvancedRTSGameLayer%jm_getXP_0() + this%f_associatedAdvancedRTSGameLayer%jm_getHalfWidth_0()) - j_point%jm_getX_0())
                j_dy = ((this%f_associatedAdvancedRTSGameLayer%jm_getYP_0() + this%f_associatedAdvancedRTSGameLayer%jm_getHalfHeight_0()) - j_point%jm_getY_0())
                call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processTargeting_3(this%f_associatedAdvancedRTSGameLayer, j_dx, j_dy)
            else
                call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_processTargetingNonWayPoint_3(this%f_associatedAdvancedRTSGameLayer, j_dx, j_dy)
                j_dx = (((this%f_associatedAdvancedRTSGameLayer%jm_getXP_0() + this%f_associatedAdvancedRTSGameLayer%jm_getHalfWidth_0())) - ((this%f_currentTargetLayerInterfaceP%jm_getXP_0() + this%f_currentTargetLayerInterfaceP%jm_getHalfWidth_0())))
                j_dy = (((this%f_associatedAdvancedRTSGameLayer%jm_getYP_0() + this%f_associatedAdvancedRTSGameLayer%jm_getHalfHeight_0())) - ((this%f_currentTargetLayerInterfaceP%jm_getYP_0() + this%f_currentTargetLayerInterfaceP%jm_getHalfHeight_0())))
            end if
            call this%f_associatedAdvancedRTSGameLayer%jm_trackToDXY_2(j_dx, j_dy)
        else
            jtemp21 => this%f_associatedAdvancedRTSGameLayer%jm_getParentLayer_0()
            if (jtemp21%jm_isDestroyed_0()) then
                call this%jm_wander_0()
            else
                if (this%f_associatedAdvancedRTSGameLayer%f_showMoreCaptionStates) then
                    jtemp22 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
                    call jtemp22%jm_update_2(this%f_unitWaypointStrings%f_STOP, this%f_basicColorFactory%f_YELLOW)
                end if
                call this%f_associatedAdvancedRTSGameLayer%jm_allStop_0()
            end if
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_updateCurrentPathGeographicMa_41f86f84(this)
    class(UnitWaypointBehavior2), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setLastPathGeographicMapCellPosition_1(this%jm_getCurrentPathGeographicMapCellPosition_0())
        call this%jm_setCurrentPathGeographicMapCellPosition_1(this%f_nextUnvisitedPathGeographicMapCellPosition)
        this%f_nextUnvisitedPathGeographicMapCellPosition => this%f_currentGeographicMapCellHistoryP%jm_getFirstUnvisited_0()
        this%f_afterNextUnvisitedPathGeographicMapCellPosition => this%f_currentGeographicMapCellHistoryP%jm_getAfterIfNotLast_1(this%f_nextUnvisitedPathGeographicMapCellPosition)
        if ((.not. JR_same(this%jm_getCurrentPathGeographicMapCellPosition_0(), this%f_nextUnvisitedPathGeographicMapCellPosition))) then
            call this%f_progressTimeDelayHelper%jm_setStartTimeTNT_0()
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_setWaypointPath_1(this, j_waypointLayer)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_waypointLayer
    integer(4) :: j_MAX
    class(WaypointBase), pointer :: jtemp24
    class(WaypointBehaviorBase), pointer :: jtemp25
    class(CaptionAnimationHelperBase), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_waypointPathsListP%jm_size_0() /= 0)) then
            call this%jm_setCurrentTargetLayerInterface_1(j_waypointLayer)
            j_MAX = Integer_jstatic_MAX_VALUE()
            call this%jm_setCurrentTargetDistance_1(j_MAX)
            call this%jm_setRandomGeographicMapCellHistory_1(this%f_waypointPathsListP)
        else
            jtemp25 => j_waypointLayer%jm_getWaypointBehavior_0()
            jtemp24 => jtemp25%jm_getWaypoint_0()
            call jtemp24%jm_visit_1(this%f_associatedAdvancedRTSGameLayer)
            jtemp26 => this%f_associatedAdvancedRTSGameLayer%jm_getCaptionAnimationHelper_0()
            call jtemp26%jm_update_2(this%f_unitWaypointStrings%f_ALREADY_THERE_SHORT, this%f_basicColorFactory%f_YELLOW)
            call this%jm_removeWaypoint_2(j_waypointLayer, this%f_unitWaypointStrings%f_ALREADY_THERE)
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_runWaypointPathTask_1(this, j_waypointLayer)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_waypointLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setWaypointPathsList_1(UnitWaypointBehavior2_jstatic_runningWaypointPathList())
        if (this%f_waypointPathRunnable%jm_isRunning_0()) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%f_waypointPathRunnable%jm_setRunning_1(.true.)
        call this%f_waypointPathRunnable%jm_setUnitLayer_1(this%f_associatedAdvancedRTSGameLayer)
        call this%f_waypointPathRunnable%jm_setTargetLayer_1(j_waypointLayer)
        call this%f_pathFindingThreadPool%jm_runTask_1(this%f_waypointPathRunnable)
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_removeWaypoint_2(this, j_waypointLayer, j_reason)
    class(UnitWaypointBehavior2), target :: this
    class(RTSLayer), target, optional :: j_waypointLayer
    character(len=*), intent(in) :: j_reason
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_removeWaypoint_4(this%f_associatedAdvancedRTSGameLayer, this, RTSLayer_jas_PathFindingLayerInterface_jnew(j_waypointLayer), j_reason)
        jdiscardBoolean = this%f_targetList%jm_remove_1(j_waypointLayer)
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_removeWaypointList_3(this%f_associatedAdvancedRTSGameLayer, this, this%f_targetList)
        if (JR_same(this%f_currentTargetLayerInterfaceP, j_waypointLayer)) then
            call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_removeWaypointClear_1(this%f_associatedAdvancedRTSGameLayer)
            call this%jm_clearTarget_0()
        end if
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_clearTarget_0(this)
    class(UnitWaypointBehavior2), target :: this
    integer(4) :: j_MAX
    class(TrackingEventHandler), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_clearTarget_1(this%f_associatedAdvancedRTSGameLayer)
        call this%jm_setCurrentTargetLayerInterface_1(CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        call this%jm_setTrackingWaypoint_1(.false.)
        j_MAX = Integer_jstatic_MAX_VALUE()
        call this%jm_setCurrentTargetDistance_1(j_MAX)
        jtemp27 => TrackingEventHandler_jm_getInstance_0()
        call jtemp27%jm_fireEvent_1(this%f_associatedAdvancedRTSGameLayer%jm_getTrackingEvent_0())
  end subroutine

  recursive function UnitWaypointBehavior2_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    logical :: jresult
    class(BasicArrayList), pointer :: j_list
    class(AdvancedRTSGameLayer), pointer :: j_layerInterface
    integer(4) :: j_index
        j_list => this%f_targetList
        if ((j_list%jm_size_0() == 0)) then
            jresult = .true.
            return
        end if
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_layerInterface => AdvancedRTSGameLayer_jcast(j_list%jm_get_1(j_index))
            if (j_layerInterface%jm_isWaypointListEmptyOrOnlyTargets_0()) then
                jresult = .false.
                return
            end if
            j_index = j_index - 1
        end do
        jresult = .true.
        return
  end function

  recursive function UnitWaypointBehavior2_jm_isCloseRange_2(this, j_layerInterface, j_targetDistance) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_layerInterface
    integer(4), value :: j_targetDistance
    logical :: jresult
        jresult = (j_targetDistance < (this%f_closeRange + j_layerInterface%jm_getHalfHeight_0()))
        return
  end function

  recursive function UnitWaypointBehavior2_jm_isInSensorRange_2(this, j_layerInterface, j_targetDistance) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_layerInterface
    integer(4), value :: j_targetDistance
    logical :: jresult
        jresult = (j_targetDistance < (this%f_sensorRange + j_layerInterface%jm_getHalfHeight_0()))
        return
  end function

  recursive function UnitWaypointBehavior2_jm_getCurrentTargetingStateString_0(this) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        if ((this%f_currentTargetLayerInterfaceP /= CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
            jdiscardRef => j_stringBuffer%jm_append_1(UnitWaypointBehavior2_jstatic_TARGET_LAYER())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_currentTargetLayerInterfaceP%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' with ')
            jdiscardRef => j_stringBuffer%jm_append_1(UnitWaypointBehavior2_jstatic_TARGET_DISTANCE())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getCurrentTargetDistance_0())
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine UnitWaypointBehavior2_jm_addWaypointFromUser_1(this, j_advancedRTSGameLayer)
    class(UnitWaypointBehavior2), target :: this
    class(AdvancedRTSGameLayer), target, optional :: j_advancedRTSGameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_advancedRTSGameLayer%jm_isDestroyed_0()) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%f_associatedAdvancedRTSGameLayer%f_waypoint2LogHelperP%jm_addWaypointFromUser_2(this%f_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
        call this%f_targetList%jm_clear_0()
        jdiscardBoolean = this%f_targetList%jm_add_1(j_advancedRTSGameLayer)
        call this%jm_clearTarget_0()
  end subroutine

  recursive subroutine UnitWaypointBehavior2_jm_addBuildingChase_2(this, j_allbinaryLayer, j_cellPosition)
    class(UnitWaypointBehavior2), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(BasicArrayList), pointer :: jtemp36
    class(BasicArrayList), pointer :: jtemp37
    class(BasicArrayList), pointer :: jtemp38
    class(BasicArrayList), pointer :: jtemp39
    class(BasicArrayList), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp36 => this%f_buildingSteeringVisitor%jm_getList_0()
        if ((.not. jtemp36%jm_contains_1(j_allbinaryLayer))) then
            jtemp37 => this%f_buildingSteeringVisitor%jm_getList_0()
            jdiscardBoolean = jtemp37%jm_add_1(j_allbinaryLayer)
            jtemp38 => this%f_buildingSteeringVisitor%jm_getPositionList_0()
            jdiscardBoolean = jtemp38%jm_add_1(j_cellPosition)
        end if
        jtemp39 => this%jm_getSteeringVisitorList_0()
        if ((.not. jtemp39%jm_contains_1(this%f_buildingSteeringVisitor))) then
            jtemp40 => this%jm_getSteeringVisitorList_0()
            jdiscardBoolean = jtemp40%jm_add_1(this%f_buildingSteeringVisitor)
        end if
  end subroutine

  recursive function UnitWaypointBehavior2_jm_buildingChase_2(this, j_allbinaryLayer, j_cellPosition) result(jresult)
    class(UnitWaypointBehavior2), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    logical :: jresult
        jresult = this%f_associatedAdvancedRTSGameLayer%jm_buildingChase_2(j_allbinaryLayer, j_cellPosition)
        return
  end function
end module UnitWaypointBehavior2_m

