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
module Waypoint_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use PathFindingLayerInterface_m
  use RTSLayerEvent_m
  use BuildingEventListenerInterface_m
  use CollidableDestroyableDamageableLayer_m
  use UnitWaypointBehavior_m
  use PathFindingInfoFactory_m
  use ForcedLogUtil_m
  use LogUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use Sound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellTypeFactory_m
  use GeographicMapCompositeInterface_m
  use CustomMapGenerator_m
  use RaceTrackGeographicMap_m
  use BasicGeographicMapExtractedPathsCacheFactory_m
  use PathFindingInfo_m
  use PathGenerator_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use WaypointBase_m
  implicit none

  type, extends(WaypointBase) :: Waypoint
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(PathFindingLayerInterface), pointer :: f_ownerLayer => null()
    class(BasicArrayList), pointer :: f_endList => null()
    type(JRef), allocatable :: f_paths(:,:)
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => Waypoint_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_releaseCachedPaths_0 => Waypoint_jm_releaseCachedPaths_0
    procedure :: jm_getPathsListFromCacheOnly_1 => Waypoint_jm_getPathsListFromCacheOnly_1
    procedure :: jm_getPathsListRunnable_1 => Waypoint_jm_getPathsListRunnable_1
    procedure :: jm_getEndGeographicMapCellPosition_1 => Waypoint_jm_getEndGeographicMapCellPosition_1
    procedure :: jm_createPaths_1 => Waypoint_jm_createPaths_1
    procedure :: jm_onEvent_1 => Waypoint_jm_onEvent_1
    procedure :: jm_onBuildingEvent_1 => Waypoint_jm_onBuildingEvent_1
    procedure :: jm_clearPaths_0 => Waypoint_jm_clearPaths_0
    procedure :: jm_reset_0 => Waypoint_jm_reset_0
    procedure :: jm_visit_1 => Waypoint_jm_visit_1
  end type

  ! Waypoint used as a BuildingEventListenerInterface
  type, extends(BuildingEventListenerInterface) :: Waypoint_jas_BuildingEventListenerInterface
    class(Waypoint), pointer :: jtarget => null()
  contains
    procedure :: jm_onBuildingEvent_1 => Waypoint_jas_BuildingEventListenerInterface_jm_onBuild_bb8a1abc
  end type


contains

  function Waypoint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Waypoint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Waypoint)
      jresult => object
    class is (Waypoint_jas_BuildingEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function Waypoint_jas_BuildingEventListenerInterface_jnew(object) result(jresult)
    class(Waypoint), target :: object
    class(Waypoint_jas_BuildingEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Waypoint'
    jresult%jtarget => object
  end function

  recursive subroutine Waypoint_jas_BuildingEventListenerInterface_jm_onBuild_bb8a1abc(this, j_event)
    class(Waypoint_jas_BuildingEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    call this%jtarget%jm_onBuildingEvent_1(j_event)
  end subroutine

  recursive function Waypoint_jnew_2(j_ownerLayer, j_sound) result(this)
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    class(Sound), target, optional :: j_sound
    class(Waypoint), pointer :: this
    allocate(this)
    this%jclass = 'Waypoint'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    
    this%f_endList => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
    this%f_paths = this%f_basicArrayListUtil%f_NULL_ARRAY_OF_ARRAY
        continue ! super()
        this%f_ownerLayer => j_ownerLayer
  end function

  recursive subroutine Waypoint_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(Waypoint), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%WaypointBase%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        if ((this%f_paths /= this%f_basicArrayListUtil%f_NULL_ARRAY_OF_ARRAY)) then
            error stop JR_toString(JR_newJObject('RuntimeException'))
        end if
        this%f_endList => this%f_ownerLayer%jm_getEndGeographicMapCellPositionList_0()
        this%f_paths = JR_newRefArray2(j_tiledLayer%jm_getColumns_0(), j_tiledLayer%jm_getRows_0())
        call this%jm_clearPaths_0()
  end subroutine

  recursive subroutine Waypoint_jm_releaseCachedPaths_0(this)
    class(Waypoint), target :: this
    class(BasicArrayList), pointer :: j_pathsList
    integer(4) :: j_rowIndex
    integer(4) :: j_columnIndex
    class(BasicGeographicMapExtractedPathsCacheFactory), pointer :: jtemp1
    integer(4) :: jtemp2
    integer(4) :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_columnIndex = size(this%f_paths, 1)
        do
            j_columnIndex = j_columnIndex - 1
        jtemp3 = j_columnIndex
            if (.not. ((jtemp3 >= 0))) exit
            j_rowIndex = size(this%f_paths, 1)
            do
                j_rowIndex = j_rowIndex - 1
            jtemp2 = j_rowIndex
                if (.not. ((jtemp2 >= 0))) exit
                j_pathsList => BasicArrayList_jcast(this%f_paths((j_columnIndex) + 1, (j_rowIndex) + 1)%v)
                if ((.not. JR_same(j_pathsList, this%f_basicArrayListUtil%jm_getImmutableInstance_0()))) then
                    jtemp1 => BasicGeographicMapExtractedPathsCacheFactory_jm_getInstance_0()
                    call jtemp1%jm_release_1(j_pathsList)
                end if
            end do
        end do
  end subroutine

  recursive function Waypoint_jm_getPathsListFromCacheOnly_1(this, j_geographicMapCellPosition) result(jresult)
    class(Waypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        jresult => BasicArrayList_jcast(this%f_paths((j_geographicMapCellPosition%jm_getColumn_0()) + 1, (j_geographicMapCellPosition%jm_getRow_0()) + 1)%v)
        return
  end function

  recursive function Waypoint_jm_getPathsListRunnable_1(this, j_geographicMapCellPosition) result(jresult)
    class(Waypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_pathsList
        j_pathsList => BasicArrayList_jcast(this%f_paths((j_geographicMapCellPosition%jm_getColumn_0()) + 1, (j_geographicMapCellPosition%jm_getRow_0()) + 1)%v)
        if (JR_same(j_pathsList, this%f_basicArrayListUtil%jm_getImmutableInstance_0())) then
            j_pathsList => this%jm_createPaths_1(j_geographicMapCellPosition)
            this%f_paths((j_geographicMapCellPosition%jm_getColumn_0()) + 1, (j_geographicMapCellPosition%jm_getRow_0()) + 1)%v => j_pathsList
        end if
        jresult => j_pathsList
        return
  end function

  recursive function Waypoint_jm_getEndGeographicMapCellPosition_1(this, j_startGeographicMapCellPosition) result(jresult)
    class(Waypoint), target :: this
    class(GeographicMapCellPosition), target, optional :: j_startGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_endGeographicMapCellPosition
    integer(4) :: j_index
        j_endGeographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_basicArrayListUtil%jm_getRandom_1(this%f_endList))
        if (JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition)) then
            j_index = (this%f_endList%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_endGeographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_endList%jm_get_1(j_index))
                if ((.not. JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition))) then
                    exit
                end if
                j_index = j_index - 1
            end do
        end if
        jresult => j_endGeographicMapCellPosition
        return
  end function

  recursive function Waypoint_jm_createPaths_1(this, j_startGeographicMapCellPosition) result(jresult)
    class(Waypoint), target :: this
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
    class(PathFindingInfoFactory), pointer :: jtemp4
    class(PathGenerator), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_endList%jm_size_0() == 0)) then
            jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
            return
        end if
        j_endGeographicMapCellPosition => this%jm_getEndGeographicMapCellPosition_1(j_startGeographicMapCellPosition)
        if ((.not. associated(j_endGeographicMapCellPosition))) then
            jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
            return
        end if
        if (JR_same(j_startGeographicMapCellPosition, j_endGeographicMapCellPosition)) then
            if (this%f_ownerLayer%jm_shouldHandleStartSameAsEnd_0()) then
                jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
        associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref2((0) + 1)
        end associate
        j_raceTrackGeographicMap => RaceTrackGeographicMap_jcast(j_geographicMapInterface)
        j_raceTrackGeographicMapCellTypeFactory => j_raceTrackGeographicMap%jm_getGeographicMapCellTypeFactory_0()
        j_customMapGenerator => CustomMapGenerator_jcast(j_raceTrackGeographicMap%jm_getCustomMapGenerator_0())
        call j_customMapGenerator%jm_copyMapIntoCustomMap_0()
        j_customMapArray = j_customMapGenerator%jm_getCustomMapArray_0()
        j_customMapArray((j_startGeographicMapCellPosition%jm_getRow_0()) + 1, (j_startGeographicMapCellPosition%jm_getColumn_0()) + 1) = j_raceTrackGeographicMapCellTypeFactory%jm_getStartType_0()
        j_customMapArray((j_endGeographicMapCellPosition%jm_getRow_0()) + 1, (j_endGeographicMapCellPosition%jm_getColumn_0()) + 1) = j_raceTrackGeographicMapCellTypeFactory%jm_getEndType_0()
        jtemp4 => PathFindingInfoFactory_jm_getInstance_0()
        j_pathFindingInfo => jtemp4%jm_getInstancePathFindingInfo_2(j_raceTrackGeographicMap, j_customMapArray)
        jtemp5 => PathGenerator_jm_getInstance_0()
        j_list => jtemp5%jm_getInstanceNoCache_3(j_geographicMapInterface, j_pathFindingInfo, 2)
        if ((j_list%jm_size_0() < 1)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => j_list
        return
  end function

  recursive subroutine Waypoint_jm_onEvent_1(this, j_eventObject)
    class(Waypoint), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp6%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine Waypoint_jm_onBuildingEvent_1(this, j_event)
    class(Waypoint), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_clearPaths_0()
  end subroutine

  recursive subroutine Waypoint_jm_clearPaths_0(this)
    class(Waypoint), target :: this
    integer(4) :: j_rowIndex
    integer(4) :: j_columnIndex
    integer(4) :: jtemp7
    integer(4) :: jtemp8
        j_columnIndex = size(this%f_paths, 1)
        do
            j_columnIndex = j_columnIndex - 1
        jtemp8 = j_columnIndex
            if (.not. ((jtemp8 >= 0))) exit
            j_rowIndex = size(this%f_paths, 1)
            do
                j_rowIndex = j_rowIndex - 1
            jtemp7 = j_rowIndex
                if (.not. ((jtemp7 >= 0))) exit
                this%f_paths((j_columnIndex) + 1, (j_rowIndex) + 1)%v => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
            end do
        end do
  end subroutine

  recursive subroutine Waypoint_jm_reset_0(this)
    class(Waypoint), target :: this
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
        call this%jm_releaseCachedPaths_0()
  end subroutine

  recursive subroutine Waypoint_jm_visit_1(this, j_unitLayer)
    class(Waypoint), target :: this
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
end module Waypoint_m

