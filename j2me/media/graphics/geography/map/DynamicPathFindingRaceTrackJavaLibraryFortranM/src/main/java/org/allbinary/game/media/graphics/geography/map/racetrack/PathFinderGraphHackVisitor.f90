!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.game.media.graphics.geography.map.racetrack
module PathFinderGraphHackVisitor_m
  use JR_m
  use GraphPath_m
  use DefaultWeightedEdge_m
  use SimpleWeightedGraph_m
  use BasicArrayList_m
  use LogUtil_m
  use AllBinaryTiledLayer_m
  use CellPosition_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use BasicGeographicMapUtil_m
  use GeographicMapCellPosition_m
  use RaceTrackGeographicMap_m
  use PathFindingNode_m
  use BasePathFinderGraphVisitor_m
  use RaceTrackData_m
  implicit none

  type, extends(BasePathFinderGraphVisitor) :: PathFinderGraphHackVisitor
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_visit_3 => PathFinderGraphHackVisitor_jm_visit_3
    procedure :: jm_fixStart_2 => PathFinderGraphHackVisitor_jm_fixStart_2
    procedure :: jm_fixEnd_2 => PathFinderGraphHackVisitor_jm_fixEnd_2
    procedure :: jm_fixOverPassEdges_1 => PathFinderGraphHackVisitor_jm_fixOverPassEdges_1
    procedure :: jm_fixPath_3 => PathFinderGraphHackVisitor_jm_fixPath_3
    procedure :: jm_removeOverPassEdges_1 => PathFinderGraphHackVisitor_jm_removeOverPassEdges_1
    procedure :: jm_isValid_1 => PathFinderGraphHackVisitor_jm_isValid_1
  end type


contains

  function PathFinderGraphHackVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFinderGraphHackVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFinderGraphHackVisitor)
      jresult => object
    end select
  end function

  recursive function PathFinderGraphHackVisitor_jnew_4(j_geographicMapInterface, j_edgeMinimum, j_minPathWeight, j_maxPathWeight) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_edgeMinimum
    integer(4), value :: j_minPathWeight
    integer(4), value :: j_maxPathWeight
    class(PathFinderGraphHackVisitor), pointer :: this
    allocate(this)
    this%jclass = 'PathFinderGraphHackVisitor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine PathFinderGraphHackVisitor_jm_visit_3(this, j_graph, j_startPathFindingNodeList, j_endPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(SimpleWeightedGraph), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_fixStart_2(j_graph, j_startPathFindingNodeList)
        call this%jm_fixEnd_2(j_graph, j_endPathFindingNodeList)
        call this%jm_fixOverPassEdges_1(j_graph)
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixStart_2(this, j_graph, j_startPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(SimpleWeightedGraph), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(PathFindingNode), pointer :: j_startPathFindingNode
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_column
    integer(4) :: j_row
    integer(4) :: j_nextRow
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPositionNeighbor
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_tiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_index = (j_startPathFindingNodeList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_startPathFindingNode => PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(j_index))
            j_geographicMapCellPosition => j_startPathFindingNode%f_geographicMapCellPosition
            j_column = j_geographicMapCellPosition%jm_getColumn_0()
            j_row = j_geographicMapCellPosition%jm_getRow_0()
            j_nextRow = (j_row + 1)
            if (j_tiledLayer%jm_isOnTileLayer_2(j_column, j_nextRow)) then
                j_geographicMapCellPositionNeighbor => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_nextRow)
                jdiscardRef => j_graph%jm_removeEdge_2(j_geographicMapCellPosition, j_geographicMapCellPositionNeighbor)
            end if
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixEnd_2(this, j_graph, j_endPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(SimpleWeightedGraph), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(PathFindingNode), pointer :: j_endPathFindingNode
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_column
    integer(4) :: j_row
    integer(4) :: j_nextRow
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPositionNeighbor
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_tiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_index = (j_endPathFindingNodeList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_endPathFindingNode => PathFindingNode_jcast(j_endPathFindingNodeList%jm_get_1(j_index))
            j_geographicMapCellPosition => j_endPathFindingNode%f_geographicMapCellPosition
            jdiscardBoolean = j_graph%jm_addVertex_1(j_geographicMapCellPosition)
            j_column = j_geographicMapCellPosition%jm_getColumn_0()
            j_row = j_geographicMapCellPosition%jm_getRow_0()
            j_nextRow = (j_row + 1)
            if (j_tiledLayer%jm_isOnTileLayer_2(j_column, j_nextRow)) then
                j_geographicMapCellPositionNeighbor => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_nextRow)
                jdiscardRef => j_graph%jm_addEdge_2(j_geographicMapCellPosition, j_geographicMapCellPositionNeighbor)
            end if
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixOverPassEdges_1(this, j_graph)
    class(PathFinderGraphHackVisitor), target :: this
    class(SimpleWeightedGraph), target, optional :: j_graph
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(RaceTrackGeographicMap), pointer :: j_raceTrackGeographicMap
    type(JRef), allocatable :: j_CellPositionArray(:)
    class(CellPosition), pointer :: j_overPassGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_underPassGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_rightUnderPassGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_leftUnderPassGeographicMapCellPosition
    integer(4) :: j_index
    class(RaceTrackData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_raceTrackGeographicMap => RaceTrackGeographicMap_jcast(this%f_geographicMapInterface)
        jtemp1 => j_raceTrackGeographicMap%jm_getRaceTrackData_0()
        j_CellPositionArray = jtemp1%jm_getOverPassGeographicMapCellPositionArray_0()
        j_index = (size(j_CellPositionArray, 1) - 1)
        do while ((j_index >= 0))
            j_overPassGeographicMapCellPosition => CellPosition_jcast(j_CellPositionArray((j_index) + 1)%v)
            call this%f_logUtil%jm_putF_3(((('Fixing Over Pass: ' // JR_intString(j_overPassGeographicMapCellPosition%jm_getColumn_0())) // ', ') // JR_intString(j_overPassGeographicMapCellPosition%jm_getRow_0())), this, 'fixOverPassEdges')
            j_underPassGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_overPassGeographicMapCellPosition%jm_getColumn_0(), j_overPassGeographicMapCellPosition%jm_getRow_0())
            j_rightUnderPassGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2((j_overPassGeographicMapCellPosition%jm_getColumn_0() + 1), j_overPassGeographicMapCellPosition%jm_getRow_0())
            j_leftUnderPassGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2((j_overPassGeographicMapCellPosition%jm_getColumn_0() - 1), j_overPassGeographicMapCellPosition%jm_getRow_0())
            jdiscardRef => j_graph%jm_removeEdge_2(j_underPassGeographicMapCellPosition, j_rightUnderPassGeographicMapCellPosition)
            jdiscardRef => j_graph%jm_removeEdge_2(j_underPassGeographicMapCellPosition, j_leftUnderPassGeographicMapCellPosition)
            jdiscardBoolean = j_graph%jm_addVertex_1(j_overPassGeographicMapCellPosition)
            jdiscardRef => j_graph%jm_addEdge_2(j_overPassGeographicMapCellPosition, j_rightUnderPassGeographicMapCellPosition)
            jdiscardRef => j_graph%jm_addEdge_2(j_overPassGeographicMapCellPosition, j_leftUnderPassGeographicMapCellPosition)
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_pathList)
    class(PathFinderGraphHackVisitor), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(BasicArrayList), target, optional :: j_pathList
    class(PathFindingNode), pointer :: j_endPathFindingNode
    class(PathFindingNode), pointer :: j_startPathFindingNode
    integer(4) :: j_index
    class(BasicGeographicMapUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (j_startPathFindingNodeList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_endPathFindingNode => PathFindingNode_jcast(j_endPathFindingNodeList%jm_get_1(j_index))
            j_startPathFindingNode => PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(j_index))
            jtemp2 => BasicGeographicMapUtil_jm_getInstance_0()
            if (jtemp2%jm_isSameCellPosition_2(j_startPathFindingNode%f_geographicMapCellPosition, j_endPathFindingNode%f_geographicMapCellPosition)) then
                if (j_pathList%jm_remove_1(j_endPathFindingNode%f_geographicMapCellPosition)) then
                    jdiscardBoolean = j_pathList%jm_remove_1(j_startPathFindingNode%f_geographicMapCellPosition)
                    call j_pathList%jm_addAt_2(0, j_startPathFindingNode%f_geographicMapCellPosition)
                end if
            end if
            j_index = j_index - 1
        end do
        call this%jm_removeOverPassEdges_1(j_pathList)
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_removeOverPassEdges_1(this, j_pathList)
    class(PathFinderGraphHackVisitor), target :: this
    class(BasicArrayList), target, optional :: j_pathList
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(RaceTrackGeographicMap), pointer :: j_raceTrackGeographicMap
    type(JRef), allocatable :: j_CellPositionArray(:)
    class(CellPosition), pointer :: j_overPassGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_underPassGeographicMapCellPosition
    integer(4) :: j_indexOf
    integer(4) :: j_index
    class(RaceTrackData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_raceTrackGeographicMap => RaceTrackGeographicMap_jcast(this%f_geographicMapInterface)
        jtemp3 => j_raceTrackGeographicMap%jm_getRaceTrackData_0()
        j_CellPositionArray = jtemp3%jm_getOverPassGeographicMapCellPositionArray_0()
        j_index = (size(j_CellPositionArray, 1) - 1)
        do while ((j_index >= 0))
            j_overPassGeographicMapCellPosition => CellPosition_jcast(j_CellPositionArray((j_index) + 1)%v)
            j_underPassGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_overPassGeographicMapCellPosition%jm_getColumn_0(), j_overPassGeographicMapCellPosition%jm_getRow_0())
            j_indexOf = j_pathList%jm_indexOf_1(j_overPassGeographicMapCellPosition)
            if ((j_indexOf /= (-1))) then
                jdiscardRef => j_pathList%jm_set_2(j_indexOf, j_underPassGeographicMapCellPosition)
            end if
            j_index = j_index - 1
        end do
  end subroutine

  recursive function PathFinderGraphHackVisitor_jm_isValid_1(this, j_graphPath) result(jresult)
    class(PathFinderGraphHackVisitor), target :: this
    class(GraphPath), target, optional :: j_graphPath
    logical :: jresult
    class(BasicArrayList), pointer :: jtemp4
    logical :: jsc_N74999
    logical :: jsc_N75003
        jtemp4 => j_graphPath%jm_getEdgeList_0()
        jsc_N75003 = (jtemp4%jm_size_0() > this%f_edgeMinimum)
        if (jsc_N75003) then
            jsc_N75003 = (j_graphPath%jm_getWeight_0() < this%f_maxPathWeight)
        end if
        jsc_N74999 = jsc_N75003
        if (jsc_N74999) then
            jsc_N74999 = (j_graphPath%jm_getWeight_0() > this%f_minPathWeight)
        end if
        if (jsc_N74999) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function
end module PathFinderGraphHackVisitor_m

