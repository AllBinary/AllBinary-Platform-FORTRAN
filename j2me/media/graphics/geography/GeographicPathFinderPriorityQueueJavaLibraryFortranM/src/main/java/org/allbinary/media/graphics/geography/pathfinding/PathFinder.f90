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
! package org.allbinary.media.graphics.geography.pathfinding
module PathFinder_m
  use JR_m
  use AllBinaryTiledLayer_m
  use NullUtil_m
  use LogUtil_m
  use MathUtil_m
  use CommonStrings_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use RaceTrackGeographicMapCellType_m
  use ABHashSet_m
  use ABPriorityQueue_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use GeographicPathFinderBase_m
  use PathFindingNodeCost_m
  use PathFindingNodeCostInfo_m
  use PathFindingNode_m
  use MultipassState_m
  implicit none

  type, extends(GeographicPathFinderBase) :: PathFinder
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(MathUtil), pointer :: f_mathUtil => null()
    class(ABPriorityQueue), pointer :: f_openPriorityQueue => null()
    class(ABHashSet), pointer :: f_closedSet => null()
    class(JObject), pointer :: f_geographicMapInterface => null()
    type(JRef), allocatable :: f_costArray(:,:)
  contains
    procedure :: jm_init_1 => PathFinder_jm_init_1
    procedure :: jm_searchTotalPath_3 => PathFinder_jm_searchTotalPath_3
    procedure :: jm_searchTotalPathN_4 => PathFinder_jm_searchTotalPathN_4
    procedure :: jm_search_2 => PathFinder_jm_search_2
    procedure :: jm_searchStart_3 => PathFinder_jm_searchStart_3
    procedure :: jm_searchN_3 => PathFinder_jm_searchN_3
    procedure :: jm_findPath_2 => PathFinder_jm_findPath_2
    procedure :: jm_findPathStart_3 => PathFinder_jm_findPathStart_3
    procedure :: jm_findPathEnd_3 => PathFinder_jm_findPathEnd_3
    procedure :: jm_extractPath_2 => PathFinder_jm_extractPath_2
  end type


contains

  function PathFinder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFinder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFinder)
      jresult => object
    end select
  end function

  function PathFinder_jnew_0() result(this)
    class(PathFinder), pointer :: this
    class(NullUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'PathFinder'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    this%f_mathUtil => MathUtil_jm_getInstance_0()
    this%f_openPriorityQueue => ABPriorityQueue_jnew_0()
    this%f_closedSet => ABHashSet_jnew_0()
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_geographicMapInterface => jtemp1%f_NULL_OBJECT
    this%f_costArray = PathFindingNodeCost_jstatic_NULL_PATH_FINDING_NODE_COS_71ff2113()
  end function

  recursive subroutine PathFinder_jm_init_1(this, j_geographicMapInterface)
    class(PathFinder), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(BasicGeographicMapCellPositionFactory), pointer :: j_basicGeographicMapCellPositionFactory
    class(PathFindingNodeCost), pointer :: j_node
    integer(4) :: j_sizeX
    integer(4) :: j_sizeY
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType
    integer(4) :: j_row
    integer(4) :: j_column
    class(NullUtil), pointer :: jtemp2
        this%f_geographicMapInterface => j_geographicMapInterface
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        this%f_costArray = JR_newRefArray2(j_tiledLayer%jm_getColumns_0(), j_tiledLayer%jm_getRows_0())
        j_basicGeographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        continue
        j_sizeX = size(this%f_costArray, 1)
        j_sizeY = size(this%f_costArray((0) + 1, :), 1)
        j_column = 0
        do while ((j_column < j_sizeX))
            j_row = 0
            do while ((j_row < j_sizeY))
                j_geographicMapCellType => j_geographicMapInterface%jm_getCellTypeAt_1(j_basicGeographicMapCellPositionFactory%jm_getAt_2(j_column, j_row))
                j_raceTrackGeographicMapCellType => RaceTrackGeographicMapCellType_jcast(j_geographicMapCellType)
                jtemp2 => NullUtil_jm_getInstance_0()
                j_node => PathFindingNodeCost_jnew_3(jtemp2%f_NULL_OBJECT, j_basicGeographicMapCellPositionFactory%jm_getAt_2(j_column, j_row), PathFindingNodeCostInfo_jnew_2(int(j_raceTrackGeographicMapCellType%jm_getTravelCost_0(), 8), int((-1), 8)))
                this%f_costArray((j_column) + 1, (j_row) + 1)%v => j_node
                j_row = j_row + 1
            end do
            j_column = j_column + 1
        end do
  end subroutine

  recursive function PathFinder_jm_searchTotalPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths) result(jresult)
    class(PathFinder), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => this%jm_search_2(PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(0)), PathFindingNode_jcast(j_endPathFindingNodeList%jm_get_1(0)))
            return
  end function

  recursive function PathFinder_jm_searchTotalPathN_4(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths, j_multipassState) result(jresult)
    class(PathFinder), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    integer(4), value :: j_totalPaths
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((j_multipassState%f_step == 0)) then
            j_multipassState%f_step = j_multipassState%f_step + 1
        else if ((j_multipassState%f_step == 1)) then
            call this%jm_searchStart_3(PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(0)), PathFindingNode_jcast(j_endPathFindingNodeList%jm_get_1(0)), j_multipassState)
        else if ((j_multipassState%f_step == 2)) then
            jresult => this%jm_searchN_3(PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(0)), PathFindingNode_jcast(j_endPathFindingNodeList%jm_get_1(0)), j_multipassState)
            return
        end if
        jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
        return
  end function

  recursive function PathFinder_jm_search_2(this, j_startPathFindingNode, j_endPathFindingNode) result(jresult)
    class(PathFinder), target :: this
    class(PathFindingNode), target, optional :: j_startPathFindingNode
    class(PathFindingNode), target, optional :: j_endPathFindingNode
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(BasicArrayList), pointer :: j_pathList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => this%jm_findPath_2(j_startPathFindingNode%f_geographicMapCellPosition, j_endPathFindingNode%f_geographicMapCellPosition)
        j_pathList => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_pathList%jm_add_1(j_list)
        jresult => j_pathList
        return
  end function

  recursive subroutine PathFinder_jm_searchStart_3(this, j_startPathFindingNode, j_endPathFindingNode, j_multipassState)
    class(PathFinder), target :: this
    class(PathFindingNode), target, optional :: j_startPathFindingNode
    class(PathFindingNode), target, optional :: j_endPathFindingNode
    class(MultipassState), target, optional :: j_multipassState
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_findPathStart_3(j_startPathFindingNode%f_geographicMapCellPosition, j_endPathFindingNode%f_geographicMapCellPosition, j_multipassState)
  end subroutine

  recursive function PathFinder_jm_searchN_3(this, j_startPathFindingNode, j_endPathFindingNode, j_multipassState) result(jresult)
    class(PathFinder), target :: this
    class(PathFindingNode), target, optional :: j_startPathFindingNode
    class(PathFindingNode), target, optional :: j_endPathFindingNode
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(BasicArrayList), pointer :: j_pathList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => this%jm_findPathEnd_3(j_startPathFindingNode%f_geographicMapCellPosition, j_endPathFindingNode%f_geographicMapCellPosition, j_multipassState)
        if ((.not. associated(j_list))) then
            jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
            return
        end if
        j_pathList => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_pathList%jm_add_1(j_list)
        j_multipassState%f_iteration = 0
        j_multipassState%f_step = 0
        jresult => j_pathList
        return
  end function

  recursive function PathFinder_jm_findPath_2(this, j_start, j_target) result(jresult)
    class(PathFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_start
    class(GeographicMapCellPosition), target, optional :: j_target
    class(BasicArrayList), pointer :: jresult
    integer(8) :: j_discoveryCalculation
    class(PathFindingNodeCost), pointer :: j_node
    integer(4) :: j_targetColumn
    integer(4) :: j_targetRow
    integer(4) :: j_sizeX
    integer(4) :: j_sizeY
    integer(4) :: j_row
    integer(4) :: j_column
    class(PathFindingNodeCost), pointer :: j_startNode
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: j_basicGeographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    class(PathFindingNodeCost), pointer :: j_targetNode
    class(PathFindingNodeCost), pointer :: j_current
    class(PathFindingNodeCost), pointer :: j_neighbor
    class(PathFindingNodeCostInfo), pointer :: j_neighborInfo
    integer(8) :: j_calculatedCost
    logical :: jsc_N75424
    logical :: jsc_N75428
    logical :: jsc_N75432
    logical :: jsc_N75810
    logical :: jfirst5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_openPriorityQueue%jm_clear_0()
        call this%f_closedSet%jm_clear_0()
        continue
        continue
        j_targetColumn = j_target%jm_getColumn_0()
        j_targetRow = j_target%jm_getRow_0()
        j_sizeX = size(this%f_costArray, 1)
        j_sizeY = size(this%f_costArray((0) + 1, :), 1)
        j_column = 0
        do while ((j_column < j_sizeX))
            j_row = 0
            do while ((j_row < j_sizeY))
                j_discoveryCalculation = (int(this%f_mathUtil%jm_abs_1((j_column - j_targetColumn)), 8) + int(this%f_mathUtil%jm_abs_1((j_row - j_targetRow)), 8))
                j_node => PathFindingNodeCost_jcast(this%f_costArray((j_column) + 1, (j_row) + 1)%v)
                j_node%f_pathFindingNodeCostInfoP%f_totalCostP = 0_8
                j_node%f_pathFindingNodeCostInfoP%f_costToEndP = j_discoveryCalculation
                j_row = j_row + 1
            end do
            j_column = j_column + 1
        end do
        j_startNode => PathFindingNodeCost_jcast(this%f_costArray((j_start%jm_getColumn_0()) + 1, (j_start%jm_getRow_0()) + 1)%v)
        jdiscardBoolean = this%f_openPriorityQueue%jm_add_1(j_startNode)
        j_geographicMapInterface => BasicGeographicMap_jcast(this%f_geographicMapInterface)
        j_basicGeographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_targetNode => PathFindingNodeCost_jcast(this%f_costArray((j_target%jm_getColumn_0()) + 1, (j_target%jm_getRow_0()) + 1)%v)
        continue
        do
            j_current => this%f_openPriorityQueue%jm_poll_0()
            jdiscardBoolean = this%f_closedSet%jm_add_1(j_current)
            if (j_current%jm_equals_1(j_targetNode)) then
                jresult => this%jm_extractPath_2(j_start, j_current)
                return
            end if
            continue
            continue
            continue
            j_column = (j_current%f_geographicMapCellPosition%jm_getColumn_0() - 1)
            do while ((j_column < (j_current%f_geographicMapCellPosition%jm_getColumn_0() + 2)))
                j_row = (j_current%f_geographicMapCellPosition%jm_getRow_0() - 1)
                jfirst5 = .true.
                do
                    if (.not. jfirst5) then
                        j_row = j_row + 1
                    end if
                    jfirst5 = .false.
                    if (.not. ((j_row < (j_current%f_geographicMapCellPosition%jm_getRow_0() + 2)))) exit
                    jsc_N75432 = ((j_column > 0) .and. (j_row > 0))
                    if (jsc_N75432) then
                        jsc_N75432 = (j_column < j_allBinaryTiledLayer%jm_getColumns_0())
                    end if
                    jsc_N75428 = jsc_N75432
                    if (jsc_N75428) then
                        jsc_N75428 = (j_row < j_allBinaryTiledLayer%jm_getRows_0())
                    end if
                    jsc_N75424 = jsc_N75428
                    if (jsc_N75424) then
                        jsc_N75424 = j_geographicMapInterface%jm_isOnMap_1(j_basicGeographicMapCellPositionFactory%jm_getAt_2(j_column, j_row))
                    end if
                    if (jsc_N75424) then
                        j_neighbor => PathFindingNodeCost_jcast(this%f_costArray((j_column) + 1, (j_row) + 1)%v)
                        if (this%f_closedSet%jm_contains_1(j_neighbor)) then
                            cycle
                        end if
                        j_neighborInfo => j_neighbor%f_pathFindingNodeCostInfoP
                        j_calculatedCost = ((j_neighborInfo%f_costToEndP + j_neighborInfo%f_costFromStartP) + j_current%f_pathFindingNodeCostInfoP%f_totalCostP)
                        jsc_N75810 = (j_calculatedCost < j_neighborInfo%f_totalCostP)
                        if (.not. jsc_N75810) then
                            jsc_N75810 = (.not. this%f_openPriorityQueue%jm_contains_1(j_neighbor))
                        end if
                        if (jsc_N75810) then
                            j_neighborInfo%f_totalCostP = j_calculatedCost
                            j_neighbor%f_parent => j_current
                            if ((.not. this%f_openPriorityQueue%jm_contains_1(j_neighbor))) then
                                if (j_geographicMapInterface%jm_isOfFourDirections_2(j_current%f_geographicMapCellPosition, j_neighbor%f_geographicMapCellPosition)) then
                                    jdiscardBoolean = this%f_openPriorityQueue%jm_add_1(j_neighbor)
                                end if
                            end if
                        end if
                    end if
                end do
                j_column = j_column + 1
            end do
            if (.not. ((.not. this%f_openPriorityQueue%jm_isEmpty_0()))) exit
        end do
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine PathFinder_jm_findPathStart_3(this, j_start, j_target, j_multipassState)
    class(PathFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_start
    class(GeographicMapCellPosition), target, optional :: j_target
    class(MultipassState), target, optional :: j_multipassState
    integer(8) :: j_discoveryCalculation
    class(PathFindingNodeCost), pointer :: j_node
    integer(4) :: j_targetColumn
    integer(4) :: j_targetRow
    integer(4) :: j_sizeX
    integer(4) :: j_sizeY
    integer(4) :: j_row
    integer(4) :: j_column
    class(PathFindingNodeCost), pointer :: j_startNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_openPriorityQueue%jm_clear_0()
        call this%f_closedSet%jm_clear_0()
        continue
        continue
        j_targetColumn = j_target%jm_getColumn_0()
        j_targetRow = j_target%jm_getRow_0()
        j_sizeX = size(this%f_costArray, 1)
        j_sizeY = size(this%f_costArray((0) + 1, :), 1)
        j_column = 0
        do while ((j_column < j_sizeX))
            j_row = 0
            do while ((j_row < j_sizeY))
                j_discoveryCalculation = (int(this%f_mathUtil%jm_abs_1((j_column - j_targetColumn)), 8) + int(this%f_mathUtil%jm_abs_1((j_row - j_targetRow)), 8))
                j_node => PathFindingNodeCost_jcast(this%f_costArray((j_column) + 1, (j_row) + 1)%v)
                j_node%f_pathFindingNodeCostInfoP%f_totalCostP = 0_8
                j_node%f_pathFindingNodeCostInfoP%f_costToEndP = j_discoveryCalculation
                j_row = j_row + 1
            end do
            j_column = j_column + 1
        end do
        j_startNode => PathFindingNodeCost_jcast(this%f_costArray((j_start%jm_getColumn_0()) + 1, (j_start%jm_getRow_0()) + 1)%v)
        jdiscardBoolean = this%f_openPriorityQueue%jm_add_1(j_startNode)
        j_multipassState%f_step = j_multipassState%f_step + 1
  end subroutine

  recursive function PathFinder_jm_findPathEnd_3(this, j_start, j_target, j_multipassState) result(jresult)
    class(PathFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_start
    class(GeographicMapCellPosition), target, optional :: j_target
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: j_basicGeographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    class(PathFindingNodeCost), pointer :: j_targetNode
    class(PathFindingNodeCost), pointer :: j_current
    integer(4) :: j_total
    class(PathFindingNodeCost), pointer :: j_neighbor
    class(PathFindingNodeCostInfo), pointer :: j_neighborInfo
    integer(8) :: j_calculatedCost
    integer(4) :: j_row
    integer(4) :: j_column
    logical :: jsc_N77970
    logical :: jsc_N77974
    logical :: jsc_N77978
    logical :: jsc_N78356
    logical :: jfirst9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapInterface => BasicGeographicMap_jcast(this%f_geographicMapInterface)
        j_basicGeographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_targetNode => PathFindingNodeCost_jcast(this%f_costArray((j_target%jm_getColumn_0()) + 1, (j_target%jm_getRow_0()) + 1)%v)
        continue
        j_total = 0
        do
            j_current => this%f_openPriorityQueue%jm_poll_0()
            jdiscardBoolean = this%f_closedSet%jm_add_1(j_current)
            if (j_current%jm_equals_1(j_targetNode)) then
                jresult => this%jm_extractPath_2(j_start, j_current)
                return
            end if
            continue
            continue
            continue
            j_column = (j_current%f_geographicMapCellPosition%jm_getColumn_0() - 1)
            do while ((j_column < (j_current%f_geographicMapCellPosition%jm_getColumn_0() + 2)))
                j_row = (j_current%f_geographicMapCellPosition%jm_getRow_0() - 1)
                jfirst9 = .true.
                do
                    if (.not. jfirst9) then
                        j_row = j_row + 1
                    end if
                    jfirst9 = .false.
                    if (.not. ((j_row < (j_current%f_geographicMapCellPosition%jm_getRow_0() + 2)))) exit
                    jsc_N77978 = ((j_column > 0) .and. (j_row > 0))
                    if (jsc_N77978) then
                        jsc_N77978 = (j_column < j_allBinaryTiledLayer%jm_getColumns_0())
                    end if
                    jsc_N77974 = jsc_N77978
                    if (jsc_N77974) then
                        jsc_N77974 = (j_row < j_allBinaryTiledLayer%jm_getRows_0())
                    end if
                    jsc_N77970 = jsc_N77974
                    if (jsc_N77970) then
                        jsc_N77970 = j_geographicMapInterface%jm_isOnMap_1(j_basicGeographicMapCellPositionFactory%jm_getAt_2(j_column, j_row))
                    end if
                    if (jsc_N77970) then
                        j_neighbor => PathFindingNodeCost_jcast(this%f_costArray((j_column) + 1, (j_row) + 1)%v)
                        if (this%f_closedSet%jm_contains_1(j_neighbor)) then
                            cycle
                        end if
                        j_neighborInfo => j_neighbor%f_pathFindingNodeCostInfoP
                        j_calculatedCost = ((j_neighborInfo%f_costToEndP + j_neighborInfo%f_costFromStartP) + j_current%f_pathFindingNodeCostInfoP%f_totalCostP)
                        jsc_N78356 = (j_calculatedCost < j_neighborInfo%f_totalCostP)
                        if (.not. jsc_N78356) then
                            jsc_N78356 = (.not. this%f_openPriorityQueue%jm_contains_1(j_neighbor))
                        end if
                        if (jsc_N78356) then
                            j_neighborInfo%f_totalCostP = j_calculatedCost
                            j_neighbor%f_parent => j_current
                            if ((.not. this%f_openPriorityQueue%jm_contains_1(j_neighbor))) then
                                if (j_geographicMapInterface%jm_isOfFourDirections_2(j_current%f_geographicMapCellPosition, j_neighbor%f_geographicMapCellPosition)) then
                                    jdiscardBoolean = this%f_openPriorityQueue%jm_add_1(j_neighbor)
                                end if
                            end if
                        end if
                    end if
                end do
                j_column = j_column + 1
            end do
            j_total = j_total + 1
            if ((j_total > 10)) then
                jresult => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
                return
            end if
            if (.not. ((.not. this%f_openPriorityQueue%jm_isEmpty_0()))) exit
        end do
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function PathFinder_jm_extractPath_2(this, j_start, j_current) result(jresult)
    class(PathFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_start
    class(PathFindingNodeCost), target, optional :: j_current
    class(PathFindingNodeCost), pointer :: j_current_jlocal
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_path
    class(NullUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_current_jlocal => null()
    if (present(j_current)) j_current_jlocal => j_current
        j_path => BasicArrayListD_jnew_0()
        do
            jtemp3 => NullUtil_jm_getInstance_0()
            if (.not. ((j_current_jlocal%f_parent /= jtemp3%f_NULL_OBJECT))) exit
            jdiscardBoolean = j_path%jm_add_1(j_current_jlocal%f_geographicMapCellPosition)
            j_current_jlocal => PathFindingNodeCost_jcast(j_current_jlocal%f_parent)
        end do
        jdiscardBoolean = j_path%jm_add_1(j_start)
        call this%f_basicArrayListUtil%jm_reverse_1(j_path)
        jresult => j_path
        return
  end function
end module PathFinder_m

function PathFinder_jnew_0_jext() result(this)
  use PathFinder_m, only: JObject, PathFinder_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PathFinder_jnew_0()
end function

