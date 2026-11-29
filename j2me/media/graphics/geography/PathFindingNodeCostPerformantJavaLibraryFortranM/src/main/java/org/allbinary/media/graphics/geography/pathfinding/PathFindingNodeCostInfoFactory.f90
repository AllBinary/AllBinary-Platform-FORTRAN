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
! package org.allbinary.media.graphics.geography.pathfinding
module PathFindingNodeCostInfoFactory_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use RaceTrackGeographicMapCellType_m
  use PathFindingNodeCostInfoFactoryBase_m
  implicit none

  type, extends(PathFindingNodeCostInfoFactoryBase) :: PathFindingNodeCostInfoFactory
  contains
    procedure :: jm_create_5 => PathFindingNodeCostInfoFactory_jm_create_5
    procedure :: jm_getTotalCost_3 => PathFindingNodeCostInfoFactory_jm_getTotalCost_3
  end type


contains

  function PathFindingNodeCostInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoFactory)
      jresult => object
    end select
  end function

  recursive function PathFindingNodeCostInfoFactory_jnew_1(j_max) result(this)
    integer(4), value :: j_max
    class(PathFindingNodeCostInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoFactory'
        continue
  end function

  recursive subroutine PathFindingNodeCostInfoFactory_jm_create_5(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
    continue
  end subroutine

  recursive function PathFindingNodeCostInfoFactory_jm_getTotalCost_3(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8) :: jresult
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    class(GeographicMapCellType), pointer :: j_geographicMapCellType2
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType2
        j_geographicMapCellType => j_geographicMapInterface%jm_getCellTypeAt_1(j_comingFromGeographicMapCellPosition)
        j_geographicMapCellType2 => j_geographicMapInterface%jm_getCellTypeAt_1(j_geographicMapCellPosition)
        j_raceTrackGeographicMapCellType => RaceTrackGeographicMapCellType_jcast(j_geographicMapCellType)
        j_raceTrackGeographicMapCellType2 => RaceTrackGeographicMapCellType_jcast(j_geographicMapCellType2)
        jresult = (int(j_raceTrackGeographicMapCellType%jm_getTravelCost_0(), 8) + int(j_raceTrackGeographicMapCellType2%jm_getTravelCost_0(), 8))
        return
  end function
end module PathFindingNodeCostInfoFactory_m

function PathFindingNodeCostInfoFactory_jnew_1_jext(p1) result(this)
  use PathFindingNodeCostInfoFactory_m, only: JObject, PathFindingNodeCostInfoFactory_jnew_1
  implicit none
      integer(4), value :: p1
  class(JObject), pointer :: this
  this => PathFindingNodeCostInfoFactory_jnew_1(p1)
end function

