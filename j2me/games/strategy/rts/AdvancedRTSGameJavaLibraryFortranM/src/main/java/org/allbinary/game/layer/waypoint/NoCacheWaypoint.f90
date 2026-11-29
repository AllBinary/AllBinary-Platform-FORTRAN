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
module NoCacheWaypoint_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use PathFindingLayerInterface_m
  use RTSLayerEvent_m
  use BuildingEventListenerInterface_m
  use CollidableDestroyableDamageableLayer_m
  use UnitWaypointBehavior_m
  use PathFindingInfoFactory_m
  use ForcedLogUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use Sound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellTypeFactory_m
  use GeographicMapCompositeInterface_m
  use CustomMapGenerator_m
  use RaceTrackGeographicMap_m
  use PathFindingInfo_m
  use PathGenerator_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use WaypointBase_m
  implicit none

  type, extends(WaypointBase) :: NoCacheWaypoint
    class(PathFindingLayerInterface), pointer :: f_ownerLayer => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => NoCacheWaypoint_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_releaseCachedPaths_0 => NoCacheWaypoint_jm_releaseCachedPaths_0
    procedure :: jm_getPathsListFromCacheOnly_1 => NoCacheWaypoint_jm_getPathsListFromCacheOnly_1
    procedure :: jm_getPathsListRunnable_1 => NoCacheWaypoint_jm_getPathsListRunnable_1
    procedure :: jm_getEndGeographicMapCellPosition_1 => NoCacheWaypoint_jm_getEndGeographicMapCellPosition_1
    procedure :: jm_createPaths_1 => NoCacheWaypoint_jm_createPaths_1
    procedure :: jm_onEvent_1 => NoCacheWaypoint_jm_onEvent_1
    procedure :: jm_onBuildingEvent_1 => NoCacheWaypoint_jm_onBuildingEvent_1
    procedure :: jm_reset_0 => NoCacheWaypoint_jm_reset_0
    procedure :: jm_visit_1 => NoCacheWaypoint_jm_visit_1
  end type

  ! NoCacheWaypoint used as a BuildingEventListenerInterface
  type, extends(BuildingEventListenerInterface) :: NoCacheWaypoint_jas_BuildingEventListenerInterface
    class(NoCacheWaypoint), pointer :: jtarget => null()
  contains
    procedure :: jm_onBuildingEvent_1 => NoCacheWaypoint_jas_BuildingEventListenerInterface_jm__d5d64cdd
  end type


contains

  function NoCacheWaypoint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoCacheWaypoint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoCacheWaypoint)
      jresult => object
    class is (NoCacheWaypoint_jas_BuildingEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function NoCacheWaypoint_jas_BuildingEventListenerInterface_jnew(object) result(jresult)
    class(NoCacheWaypoint), target :: object
    class(NoCacheWaypoint_jas_BuildingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NoCacheWaypoint'
    jresult%jtarget => object
  end function

  recursive subroutine NoCacheWaypoint_jas_BuildingEventListenerInterface_jm__d5d64cdd(this, j_event)
    class(NoCacheWaypoint_jas_BuildingEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    call this%jtarget%jm_onBuildingEvent_1(j_event)
  end subroutine

  recursive function NoCacheWaypoint_jnew_2(j_ownerLayer, j_sound) result(this)
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    class(Sound), target, optional :: j_sound
    class(NoCacheWaypoint), pointer :: this
    allocate(this)
    this%jclass = 'NoCacheWaypoint'
    
        continue ! super()
        this%f_ownerLayer => j_ownerLayer
  end function

  recursive subroutine NoCacheWaypoint_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(NoCacheWaypoint), target :: this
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

  recursive subroutine NoCacheWaypoint_jm_releaseCachedPaths_0(this)
    class(NoCacheWaypoint), target :: this
    continue
  end subroutine

  recursive function NoCacheWaypoint_jm_getPathsListFromCacheOnly_1(this, j_geographicMapCellPosition) result(jresult)
    class(NoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayListUtil), pointer :: jtemp1
        jtemp1 => BasicArrayListUtil_jm_getInstance_0()
        jresult => jtemp1%jm_getImmutableInstance_0()
        return
  end function

  recursive function NoCacheWaypoint_jm_getPathsListRunnable_1(this, j_geographicMapCellPosition) result(jresult)
    class(NoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_createPaths_1(j_geographicMapCellPosition)
        return
  end function

  recursive function NoCacheWaypoint_jm_getEndGeographicMapCellPosition_1(this, j_startGeographicMapCellPosition) result(jresult)
    class(NoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_startGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
    class(BasicArrayList), pointer :: j_endList
    class(GeographicMapCellPosition), pointer :: j_endGeographicMapCellPosition
    integer(4) :: j_index
    class(BasicArrayListUtil), pointer :: jtemp2
        j_endList => this%f_ownerLayer%jm_getEndGeographicMapCellPositionList_0()
        jtemp2 => BasicArrayListUtil_jm_getInstance_0()
        j_endGeographicMapCellPosition => GeographicMapCellPosition_jcast(jtemp2%jm_getRandom_1(j_endList))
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

  recursive function NoCacheWaypoint_jm_createPaths_1(this, j_startGeographicMapCellPosition) result(jresult)
    class(NoCacheWaypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_startGeographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_endGeographicMapCellPosition
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(RaceTrackGeographicMap), pointer :: j_raceTrackGeographicMap
    class(GeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(CustomMapGenerator), pointer :: j_customMapGenerator
    integer(4), allocatable :: j_customMapArray(:,:)
    class(PathFindingInfo), pointer :: j_pathFindingInfo
    class(BasicArrayList), pointer :: j_list
    class(BasicArrayListUtil), pointer :: jtemp3
    class(BasicArrayListUtil), pointer :: jtemp4
    class(PathFindingInfoFactory), pointer :: jtemp5
    class(PathGenerator), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_endGeographicMapCellPosition => this%jm_getEndGeographicMapCellPosition_1(j_startGeographicMapCellPosition)
        if ((.not. associated(j_endGeographicMapCellPosition))) then
            jtemp3 => BasicArrayListUtil_jm_getInstance_0()
            jresult => jtemp3%jm_getImmutableInstance_0()
            return
        end if
        if (JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition)) then
            if (this%f_ownerLayer%jm_shouldHandleStartSameAsEnd_0()) then
                jtemp4 => BasicArrayListUtil_jm_getInstance_0()
                jresult => jtemp4%jm_getImmutableInstance_0()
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
        jtemp5 => PathFindingInfoFactory_jm_getInstance_0()
        j_pathFindingInfo => jtemp5%jm_getInstancePathFindingInfo_2(j_raceTrackGeographicMap, j_customMapArray)
        jtemp6 => PathGenerator_jm_getInstance_0()
        j_list => jtemp6%jm_getInstanceNoCache_3(j_geographicMapInterface, j_pathFindingInfo, 2)
        if ((j_list%jm_size_0() < 1)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_list
        return
  end function

  recursive subroutine NoCacheWaypoint_jm_onEvent_1(this, j_eventObject)
    class(NoCacheWaypoint), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp7%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine NoCacheWaypoint_jm_onBuildingEvent_1(this, j_event)
    class(NoCacheWaypoint), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    continue
  end subroutine

  recursive subroutine NoCacheWaypoint_jm_reset_0(this)
    class(NoCacheWaypoint), target :: this
    class(BasicArrayList), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%jm_getConnectedWaypointList_0()
        call jtemp8%jm_clear_0()
  end subroutine

  recursive subroutine NoCacheWaypoint_jm_visit_1(this, j_unitLayer)
    class(NoCacheWaypoint), target :: this
    class(PathFindingLayerInterface), target, optional :: j_unitLayer
    integer(4) :: j_size
    class(UnitWaypointBehavior), pointer :: j_unitWaypointBehavior
    class(CollidableDestroyableDamageableLayer), pointer :: j_rtsLayer
    class(BasicArrayList), pointer :: jtemp9
    class(BasicArrayList), pointer :: jtemp10
    class(BasicArrayList), pointer :: jtemp11
    class(BasicArrayList), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref2 => j_unitLayer%jm_getGroupInterface_0())
        associate (jstaticref3 => this%f_ownerLayer%jm_getGroupInterface_0())
        if ((jstaticref2((0) + 1) /= jstaticref3((0) + 1))) then
            return
        end if
        end associate
        end associate
        jtemp9 => this%jm_getConnectedWaypointList_0()
        j_size = jtemp9%jm_size_0()
        if ((j_size > 0)) then
            j_unitWaypointBehavior => UnitWaypointBehavior_jcast(j_unitLayer%jm_getWaypointBehavior_0())
            do
                jtemp12 => this%jm_getConnectedWaypointList_0()
                if (.not. ((jtemp12%jm_size_0() > 0))) exit
                jtemp10 => this%jm_getConnectedWaypointList_0()
                j_rtsLayer => CollidableDestroyableDamageableLayer_jcast(jtemp10%jm_get_1(0))
                if (j_rtsLayer%jm_isDestroyed_0()) then
                    jtemp11 => this%jm_getConnectedWaypointList_0()
                    jdiscardBoolean = jtemp11%jm_remove_1(j_rtsLayer)
                else
                    call j_unitLayer%jm_handleCost_1(this%f_ownerLayer)
                    jdiscardBoolean = j_unitWaypointBehavior%jm_insertWaypoint_2(0, j_rtsLayer)
                    exit
                end if
            end do
        end if
  end subroutine
end module NoCacheWaypoint_m

