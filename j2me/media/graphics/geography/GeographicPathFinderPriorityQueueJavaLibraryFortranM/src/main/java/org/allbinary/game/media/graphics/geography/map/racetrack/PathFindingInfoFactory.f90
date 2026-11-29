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
  use AllBinaryTiledLayer_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use BasePathFindingInfoFactory_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use PathFinder_m
  use PathFindingInfo_m
  use PathFindingNodeCostInfoFactory_m
  use BasicArrayListS_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(BasePathFindingInfoFactory) :: PathFindingInfoFactory
    class(PathFindingInfo), pointer :: f_pathFindingInfo => null()
    class(PathFinder), pointer :: f_pathFinder => null()
  contains
    procedure :: jm_getInstancePathFindingInfo_2 => PathFindingInfoFactory_jm_getInstancePathFindingInfo_2
    procedure :: jm_init_3 => PathFindingInfoFactory_jm_init_3
    procedure :: jm_buildPathFindingNodesForCellPosition_4 => PathFindingInfoFactory_jm_buildPathFindingNodesForCell_e914a563
    procedure :: jm_buildPathFindingNodes_3 => PathFindingInfoFactory_jm_buildPathFindingNodes_3
  end type

  class(PathFindingInfoFactory), pointer, save :: PathFindingInfoFactory_jcell_instance => null()
  logical, save :: PathFindingInfoFactory_jset_instance = .false.
  integer(4), save :: PathFindingInfoFactory_jcell_MAX
  logical, save :: PathFindingInfoFactory_jset_MAX = .false.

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
      PathFindingInfoFactory_jcell_instance => PathFindingInfoFactory_jnew_0()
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

  function PathFindingInfoFactory_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. PathFindingInfoFactory_jset_MAX) then
      PathFindingInfoFactory_jset_MAX = .true.
      PathFindingInfoFactory_jcell_MAX = 32768
    end if
    jresult = PathFindingInfoFactory_jcell_MAX
  end function

  subroutine PathFindingInfoFactory_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    PathFindingInfoFactory_jset_MAX = .true.
    PathFindingInfoFactory_jcell_MAX = jvalue
  end subroutine

  recursive function PathFindingInfoFactory_jnew_0() result(this)
    class(PathFindingInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingInfoFactory'
    
    
        this%f_pathFindingInfo => PathFindingInfo_jnew_3(PathFindingNodeCostInfoFactory_jnew_1(PathFindingInfoFactory_jstatic_MAX()), BasicArrayListS_jnew_1(1), BasicArrayListS_jnew_1(1))
        this%f_pathFinder => PathFinder_jnew_0()
  end function

  recursive function PathFindingInfoFactory_jm_getInstance_0() result(jresult)
    class(PathFindingInfoFactory), pointer :: jresult
        jresult => PathFindingInfoFactory_jstatic_instance()
        return
  end function

  recursive subroutine PathFindingInfoFactory_jm_initMax_1(j_max)
    integer(4), value :: j_max
        call PathFindingInfoFactory_jsetstatic_MAX(j_max)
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
        call this%f_pathFinder%jm_init_1(j_geographicMapInterface)
        call j_pathFindingInfo%jm_setPathFinder_1(this%f_pathFinder)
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
    continue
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

function PathFindingInfoFactory_jnew_0_jext() result(this)
  use PathFindingInfoFactory_m, only: JObject, PathFindingInfoFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PathFindingInfoFactory_jnew_0()
end function

