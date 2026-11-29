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
! package org.allbinary.game.layer.waypoint
module MultipassNoCacheWaypoint_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use PathFindingLayerInterface_m
  use RTSLayerEvent_m
  use BuildingEventListenerInterface_m
  use CollidableDestroyableDamageableLayer_m
  use UnitWaypointBehavior_m
  use PathFindingInfoFactory_m
  use ForcedLogUtil_m
  use LogUtil_m
  use CommonStrings_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use Sound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellTypeFactory_m
  use GeographicMapCompositeInterface_m
  use CustomMapGenerator_m
  use RaceTrackGeographicMap_m
  use MultipassState_m
  use PathFindingInfo_m
  use PathGenerator_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use WaypointBase_m
  implicit none

  type, extends(WaypointBase) :: MultipassNoCacheWaypoint
    class(LogUtil), pointer :: f_logUtil => null()
    class(PathFindingLayerInterface), pointer :: f_ownerLayer => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => MultipassNoCacheWaypoint_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_releaseCachedPaths_0 => MultipassNoCacheWaypoint_jm_releaseCachedPaths_0
    procedure :: jm_getPathFindingInfo_1 => MultipassNoCacheWaypoint_jm_getPathFindingInfo_1
    procedure :: jm_getPathsList_3 => MultipassNoCacheWaypoint_jm_getPathsList_3
    procedure :: jm_getEndGeographicMapCellPosition_1 => MultipassNoCacheWaypoint_jm_getEndGeographicMapCellPosition_1
    procedure :: jm_onEvent_1 => MultipassNoCacheWaypoint_jm_onEvent_1
    procedure :: jm_onBuildingEvent_1 => MultipassNoCacheWaypoint_jm_onBuildingEvent_1
    procedure :: jm_reset_0 => MultipassNoCacheWaypoint_jm_reset_0
    procedure :: jm_visit_1 => MultipassNoCacheWaypoint_jm_visit_1
  end type

  ! MultipassNoCacheWaypoint used as a BuildingEventListenerInterface
  type, extends(BuildingEventListenerInterface) :: MultipassNoCacheWaypoint_jas_BuildingEventListenerInterface
    class(MultipassNoCacheWaypoint), pointer :: jtarget => null()
  contains
    procedure :: jm_onBuildingEvent_1 => MultipassNoCacheWaypoint_jas_BuildingEventListenerInte_7645d4f3
  end type


contains

  function MultipassNoCacheWaypoint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipassNoCacheWaypoint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipassNoCacheWaypoint)
      jresult => object
    class is (MultipassNoCacheWaypoint_jas_BuildingEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function MultipassNoCacheWaypoint_jas_BuildingEventListenerInte_a8846b4c(object) result(jresult)
    class(MultipassNoCacheWaypoint), target :: object
    class(MultipassNoCacheWaypoint_jas_BuildingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MultipassNoCacheWaypoint'
    jresult%jtarget => object
  end function

  recursive subroutine MultipassNoCacheWaypoint_jas_BuildingEventListenerInte_7645d4f3(this, j_event)
    class(MultipassNoCacheWaypoint_jas_BuildingEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    call this%jtarget%jm_onBuildingEvent_1(j_event)
  end subroutine

  recursive function MultipassNoCacheWaypoint_jnew_2(j_ownerLayer, j_sound) result(this)
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    class(Sound), target, optional :: j_sound
    class(MultipassNoCacheWaypoint), pointer :: this
    allocate(this)
    this%jclass = 'MultipassNoCacheWaypoint'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_ownerLayer => j_ownerLayer
  end function

  recursive subroutine MultipassNoCacheWaypoint_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(MultipassNoCacheWaypoint), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%WaypointBase%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
  end subroutine

  recursive subroutine MultipassNoCacheWaypoint_jm_releaseCachedPaths_0(this)
    class(MultipassNoCacheWaypoint), target :: this
    continue
  end subroutine

  recursive function MultipassNoCacheWaypoint_jm_getPathFindingInfo_1(this, j_geographicMapCellPosition) result(jresult)
    class(MultipassNoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingInfo), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_startGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_endGeographicMapCellPosition
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(RaceTrackGeographicMap), pointer :: j_raceTrackGeographicMap
    class(GeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(CustomMapGenerator), pointer :: j_customMapGenerator
    integer(4), allocatable :: j_customMapArray(:,:)
    class(PathFindingInfo), pointer :: j_pathFindingInfo
    class(PathFindingInfoFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_startGeographicMapCellPosition => j_geographicMapCellPosition
        j_endGeographicMapCellPosition => this%jm_getEndGeographicMapCellPosition_1(j_startGeographicMapCellPosition)
        if ((.not. associated(j_endGeographicMapCellPosition))) then
            jresult => PathFindingInfo_jstatic_NULL_PATH_FINDING_INFO()
            return
        end if
        if (JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition)) then
            if (this%f_ownerLayer%jm_shouldHandleStartSameAsEnd_0()) then
                jresult => PathFindingInfo_jstatic_NULL_PATH_FINDING_INFO()
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_raceTrackGeographicMap => RaceTrackGeographicMap_jcast(j_geographicMapInterface)
        j_raceTrackGeographicMapCellTypeFactory => j_raceTrackGeographicMap%jm_getGeographicMapCellTypeFactory_0()
        j_customMapGenerator => CustomMapGenerator_jcast(j_raceTrackGeographicMap%jm_getCustomMapGenerator_0())
        call j_customMapGenerator%jm_copyMapIntoCustomMap_0()
        j_customMapArray = j_customMapGenerator%jm_getCustomMapArray_0()
        j_customMapArray((j_startGeographicMapCellPosition%jm_getRow_0()) + 1, (j_startGeographicMapCellPosition%jm_getColumn_0()) + 1) = j_raceTrackGeographicMapCellTypeFactory%jm_getStartType_0()
        j_customMapArray((j_endGeographicMapCellPosition%jm_getRow_0()) + 1, (j_endGeographicMapCellPosition%jm_getColumn_0()) + 1) = j_raceTrackGeographicMapCellTypeFactory%jm_getEndType_0()
        jtemp1 => PathFindingInfoFactory_jm_getInstance_0()
        j_pathFindingInfo => jtemp1%jm_getInstancePathFindingInfo_2(j_raceTrackGeographicMap, j_customMapArray)
        jresult => j_pathFindingInfo
        return
  end function

  recursive function MultipassNoCacheWaypoint_jm_getPathsList_3(this, j_geographicMapCellPosition, j_pathFindingInfo, j_multipassState) result(jresult)
    class(MultipassNoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicArrayList), pointer :: j_list
    class(CommonStrings), pointer :: j_commonStrings
    class(BasicArrayListUtil), pointer :: jtemp2
    class(PathGenerator), pointer :: jtemp3
    class(BasicArrayListUtil), pointer :: jtemp4
    class(BasicArrayListUtil), pointer :: jtemp5
    class(BasicArrayListUtil), pointer :: jtemp6
    logical :: jsc_N81414
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. present(j_pathFindingInfo))) then
                call this%f_logUtil%jm_putF_3(('pathFindingInfo: ' // JR_toString(j_pathFindingInfo)), this, 'getPathsList')
                jtemp2 => BasicArrayListUtil_jm_getInstance_0()
                jresult => jtemp2%jm_getImmutableInstance_0()
                return
            end if
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
            associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref2((0) + 1)
            end associate
            jtemp3 => PathGenerator_jm_getInstance_0()
            j_list => jtemp3%jm_createN_4(j_geographicMapInterface, j_pathFindingInfo, 2, j_multipassState)
            jsc_N81414 = associated(j_list)
            if (jsc_N81414) then
                jtemp4 => BasicArrayListUtil_jm_getInstance_0()
                jsc_N81414 = (.not. JR_same(j_list, jtemp4%jm_getImmutableInstance_0()))
            end if
            if (jsc_N81414) then
                if ((j_list%jm_size_0() < 1)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jresult => j_list
                return
            end if
            jtemp5 => BasicArrayListUtil_jm_getInstance_0()
            jresult => jtemp5%jm_getImmutableInstance_0()
            return
  end function

  recursive function MultipassNoCacheWaypoint_jm_getEndGeographicMapCellPosition_1(this, j_startGeographicMapCellPosition) result(jresult)
    class(MultipassNoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_startGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
    class(BasicArrayList), pointer :: j_endList
    class(GeographicMapCellPosition), pointer :: j_endGeographicMapCellPosition
    integer(4) :: j_index
    class(BasicArrayListUtil), pointer :: jtemp7
        j_endList => this%f_ownerLayer%jm_getEndGeographicMapCellPositionList_0()
        jtemp7 => BasicArrayListUtil_jm_getInstance_0()
        j_endGeographicMapCellPosition => GeographicMapCellPosition_jcast(jtemp7%jm_getRandom_1(j_endList))
        if (JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition)) then
            j_index = (j_endList%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_endGeographicMapCellPosition => GeographicMapCellPosition_jcast(j_endList%jm_get_1(j_index))
                if ((.not. JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition))) then
                    exit
                end if
                j_index = j_index - 1
            end do
        end if
        jresult => j_endGeographicMapCellPosition
        return
  end function

  recursive subroutine MultipassNoCacheWaypoint_jm_onEvent_1(this, j_eventObject)
    class(MultipassNoCacheWaypoint), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp8%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine MultipassNoCacheWaypoint_jm_onBuildingEvent_1(this, j_event)
    class(MultipassNoCacheWaypoint), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    continue
  end subroutine

  recursive subroutine MultipassNoCacheWaypoint_jm_reset_0(this)
    class(MultipassNoCacheWaypoint), target :: this
    class(BasicArrayList), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => this%jm_getConnectedWaypointList_0()
        call jtemp9%jm_clear_0()
  end subroutine

  recursive subroutine MultipassNoCacheWaypoint_jm_visit_1(this, j_unitLayer)
    class(MultipassNoCacheWaypoint), target :: this
    class(PathFindingLayerInterface), target, optional :: j_unitLayer
    integer(4) :: j_size
    class(UnitWaypointBehavior), pointer :: j_unitWaypointBehavior
    class(CollidableDestroyableDamageableLayer), pointer :: j_rtsLayer
    class(BasicArrayList), pointer :: jtemp10
    class(BasicArrayList), pointer :: jtemp11
    class(BasicArrayList), pointer :: jtemp12
    class(BasicArrayList), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref3 => j_unitLayer%jm_getGroupInterface_0())
        associate (jstaticref4 => this%f_ownerLayer%jm_getGroupInterface_0())
        if ((jstaticref3((0) + 1) /= jstaticref4((0) + 1))) then
            return
        end if
        end associate
        end associate
        jtemp10 => this%jm_getConnectedWaypointList_0()
        j_size = jtemp10%jm_size_0()
        if ((j_size > 0)) then
            j_unitWaypointBehavior => UnitWaypointBehavior_jcast(j_unitLayer%jm_getWaypointBehavior_0())
            do
                jtemp13 => this%jm_getConnectedWaypointList_0()
                if (.not. ((jtemp13%jm_size_0() > 0))) exit
                jtemp11 => this%jm_getConnectedWaypointList_0()
                j_rtsLayer => CollidableDestroyableDamageableLayer_jcast(jtemp11%jm_get_1(0))
                if (j_rtsLayer%jm_isDestroyed_0()) then
                    jtemp12 => this%jm_getConnectedWaypointList_0()
                    jdiscardBoolean = jtemp12%jm_remove_1(j_rtsLayer)
                else
                    call j_unitLayer%jm_handleCost_1(this%f_ownerLayer)
                    jdiscardBoolean = j_unitWaypointBehavior%jm_insertWaypoint_2(0, j_rtsLayer)
                    exit
                end if
            end do
        end if
  end subroutine
end module MultipassNoCacheWaypoint_m

