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
module PathFindingInfoFactory_m
  use JR_m
  use CommonStrings_m
  use PreLogUtil_m
  use AllBinaryTiledLayer_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use BasicGeographicMapUtil_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use GeographicMapCellTypeFactory_m
  use BasePathFindingInfoFactory_m
  use RaceTrackGeographicMapCellType_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use PathFindingNodeCostInfoFactoryBase_m
  use BasicGeographicMapGraph_m
  use BasicGeographicMapPathFinder_m
  use PathFinderGraphVisitorFactoryBase_m
  use PathFindingInfo_m
  use PathFindingNodeCostInfoFactory_m
  use BasicArrayListS_m
  use Integer_m
  use SimplePathFinderGraphVisitorFactory_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(BasePathFindingInfoFactory) :: PathFindingInfoFactory
    integer(4) :: f_MAX_DIRECTIONS = 0
    class(PathFindingInfo), pointer :: f_pathFindingInfo => null()
    class(BasicGeographicMapGraph), pointer :: f_basicGeographicMapGraph => null()
    class(BasicGeographicMapPathFinder), pointer :: f_basicGeographicMapPathFinder => null()
    class(PathFinderGraphVisitorFactoryBase), pointer :: f_pathFinderGraphVisitorFactoryInterface => null()
  contains
    procedure :: jm_getInstancePathFindingInfo_2 => PathFindingInfoFactory_jm_getInstancePathFindingInfo_2
    procedure :: jm_init_3 => PathFindingInfoFactory_jm_init_3
    procedure :: jm_buildPathFindingNodesForCellPosition_4 => PathFindingInfoFactory_jm_buildPathFindingNodesForCell_e914a563
    procedure :: jm_buildPathFindingNodes_3 => PathFindingInfoFactory_jm_buildPathFindingNodes_3
  end type

  class(PathFindingInfoFactory), pointer, save :: PathFindingInfoFactory_jcell_instance => null()
  logical, save :: PathFindingInfoFactory_jset_instance = .false.

contains

  function PathFindingInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingInfoFactory)
      jresult => object
    end select
  end function

  function PathFindingInfoFactory_jstatic_instance() result(jresult)
    class(PathFindingInfoFactory), pointer :: jresult
    if (.not. PathFindingInfoFactory_jset_instance) then
      PathFindingInfoFactory_jset_instance = .true.
    end if
    jresult => PathFindingInfoFactory_jcell_instance
  end function

  subroutine PathFindingInfoFactory_jsetstatic_instance(jvalue)
    class(PathFindingInfoFactory), target, optional :: jvalue
    PathFindingInfoFactory_jset_instance = .true.
    if (present(jvalue)) then
      PathFindingInfoFactory_jcell_instance => jvalue
    else
      PathFindingInfoFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PathFindingInfoFactory_jnew_2(j_pathFinderGraphVisitorFactoryInterface, j_max) result(this)
    class(PathFinderGraphVisitorFactoryBase), target, optional :: j_pathFinderGraphVisitorFactoryInterface
    integer(4), value :: j_max
    class(PathFindingInfoFactory), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PathFindingInfoFactory'
    this%f_MAX_DIRECTIONS = 4
    
    
    
    
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3('Using Dynamic Path Finding', this, j_commonStrings%f_GET_INSTANCE)
        this%f_basicGeographicMapPathFinder => BasicGeographicMapPathFinder_jnew_1(j_max)
        this%f_pathFindingInfo => PathFindingInfo_jnew_3(PathFindingNodeCostInfoFactory_jnew_1(j_max), BasicArrayListS_jnew_1(1), BasicArrayListS_jnew_1(1))
        this%f_basicGeographicMapGraph => BasicGeographicMapGraph_jnew_1(PathFindingNodeCostInfoFactory_jcast(this%f_pathFindingInfo%jm_getPathFindingNodeCostInfoFactoryInterface_0()))
        this%f_pathFinderGraphVisitorFactoryInterface => j_pathFinderGraphVisitorFactoryInterface
  end function

  recursive function PathFindingInfoFactory_jm_getInstance_0() result(jresult)
    class(PathFindingInfoFactory), pointer :: jresult
        jresult => PathFindingInfoFactory_jstatic_instance()
        return
  end function

  recursive subroutine PathFindingInfoFactory_jm_initMax_1(j_max)
    integer(4), value :: j_max
        call PathFindingInfoFactory_jsetstatic_instance(PathFindingInfoFactory_jnew_2(SimplePathFinderGraphVisitorFactory_jnew_3(1, 1, Integer_jstatic_MAX_VALUE()), j_max))
  end subroutine

  recursive function PathFindingInfoFactory_jm_getInstancePathFindingInfo_2(this, j_geographicMapInterface, j_graphArray) result(jresult)
    class(PathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4) :: j_graphArray(:,:)
    class(PathFindingInfo), pointer :: jresult
    class(PathFindingInfo), pointer :: j_pathFindingInfo
    class(GeographicMapCellHistory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_pathFindingInfo => PathFindingInfo_jnew_3(this%f_pathFindingInfo%jm_getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS_jnew_1(1), BasicArrayListS_jnew_1(1))
        jtemp1 => RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0()
        call jtemp1%jm_init_0()
        call this%jm_init_3(j_geographicMapInterface, j_pathFindingInfo, j_graphArray)
        call this%f_basicGeographicMapPathFinder%jm_init_3(j_geographicMapInterface, this%f_basicGeographicMapGraph, this%f_pathFinderGraphVisitorFactoryInterface%jm_getInstance_1(j_geographicMapInterface))
        call j_pathFindingInfo%jm_setPathFinder_1(this%f_basicGeographicMapPathFinder)
        jresult => j_pathFindingInfo
        return
  end function

  recursive subroutine PathFindingInfoFactory_jm_init_3(this, j_geographicMapInterface, j_pathFindingInfo, j_mapArray)
    class(PathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4) :: j_mapArray(:,:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasePathFindingInfoFactory%jm_init_3(j_geographicMapInterface, j_pathFindingInfo, j_mapArray)
        call this%jm_buildPathFindingNodes_3(j_geographicMapInterface, j_pathFindingInfo, j_mapArray)
  end subroutine

  recursive subroutine PathFindingInfoFactory_jm_buildPathFindingNodesForCell_e914a563(this, j_geographicMapInterface, j_pathFindingInfo, j_mapArray, j_cellPosition)
    class(PathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4) :: j_mapArray(:,:)
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    integer(4) :: j_cellTypeId
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    class(PathFindingNodeCostInfoFactoryBase), pointer :: j_pathFindingNodeCostInfoFactoryInterface
    class(BasicGeographicMapUtil), pointer :: j_basicGeographicMapUtil
    integer(4) :: j_row
    integer(4) :: j_column
    class(GeographicMapCellPosition), pointer :: j_goingToGeographicMapCellPosition
    integer(4) :: j_costFromStart
    integer(4) :: j_costToEnd
    integer(4) :: j_index
    class(GeographicMapCellTypeFactory), pointer :: jtemp2
    logical :: jsc_N72981
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_cellTypeId = j_mapArray((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1)
        jtemp2 => GeographicMapCellTypeFactory_jm_getInstance_0()
        j_geographicMapCellType => jtemp2%jm_get_1(j_geographicMapInterface%jm_getCellTypeFromMapCellTypeInt_1(j_cellTypeId))
        j_raceTrackGeographicMapCellType => RaceTrackGeographicMapCellType_jcast(j_geographicMapCellType)
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_pathFindingNodeCostInfoFactoryInterface => j_pathFindingInfo%jm_getPathFindingNodeCostInfoFactoryInterface_0()
        j_basicGeographicMapUtil => BasicGeographicMapUtil_jm_getInstance_0()
        continue
        continue
        continue
        continue
        continue
        j_index = 0
        do while ((j_index < this%f_MAX_DIRECTIONS))
            j_row = j_basicGeographicMapUtil%jm_getBorderingRow_2(j_index, j_cellPosition)
            j_column = j_basicGeographicMapUtil%jm_getBorderingColumn_2(j_index, j_cellPosition)
            jsc_N72981 = (j_row < j_allBinaryTiledLayer%jm_getRows_0())
            if (jsc_N72981) then
                jsc_N72981 = (j_column < j_allBinaryTiledLayer%jm_getColumns_0())
            end if
            if (((jsc_N72981 .and. (j_row >= 0)) .and. (j_column >= 0))) then
                j_goingToGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_row)
                j_costFromStart = j_raceTrackGeographicMapCellType%jm_getTravelCost_0()
                j_costToEnd = j_costFromStart
                call j_pathFindingNodeCostInfoFactoryInterface%jm_create_5(j_geographicMapInterface, j_goingToGeographicMapCellPosition, j_cellPosition, int(j_costFromStart, 8), int(j_costToEnd, 8))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine PathFindingInfoFactory_jm_buildPathFindingNodes_3(this, j_geographicMapInterface, j_pathFindingInfo, j_mapArray)
    class(PathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4) :: j_mapArray(:,:)
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_totalColumns
    integer(4) :: j_totalRows
    integer(4) :: j_row
    integer(4) :: j_column
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_totalColumns = j_allBinaryTiledLayer%jm_getColumns_0()
        j_totalRows = j_allBinaryTiledLayer%jm_getRows_0()
        j_column = 0
        do while ((j_column < j_totalColumns))
            j_row = 0
            do while ((j_row < j_totalRows))
                call this%jm_buildPathFindingNodesForCellPosition_4(j_geographicMapInterface, j_pathFindingInfo, j_mapArray, j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_row))
                j_row = j_row + 1
            end do
            j_column = j_column + 1
        end do
  end subroutine
end module PathFindingInfoFactory_m

