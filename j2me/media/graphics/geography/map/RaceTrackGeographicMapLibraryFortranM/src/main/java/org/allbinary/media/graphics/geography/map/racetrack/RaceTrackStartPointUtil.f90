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
! package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackStartPointUtil_m
  use JR_m
  use BasicArrayList_m
  use GPoint_m
  use PointFactory_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use PathFindingInfo_m
  use PathFindingNode_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(JObject) :: RaceTrackStartPointUtil
  end type


contains

  function RaceTrackStartPointUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackStartPointUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackStartPointUtil)
      jresult => object
    end select
  end function

  function RaceTrackStartPointUtil_jnew_0() result(this)
    class(RaceTrackStartPointUtil), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackStartPointUtil'
  end function

  recursive function RaceTrackStartPointUtil_jm_get_3(j_geographicMapInterface, j_pathFindingInfo, j_index) result(jresult)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_index
    class(GPoint), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(PathFindingNode), pointer :: j_startPathFindingNode
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_point
    class(PointFactory), pointer :: jtemp1
    class(AllBinaryTiledLayer), pointer :: jtemp2
        j_list => j_pathFindingInfo%jm_getStartPathFindingNodeList_0()
        j_startPathFindingNode => PathFindingNode_jcast(j_list%jm_get_1(j_index))
        j_geographicMapCellPosition => j_startPathFindingNode%f_geographicMapCellPosition
        j_point => j_geographicMapCellPosition%jm_getPoint_0()
        jtemp2 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        jtemp1 => PointFactory_jm_getInstance_0()
        jresult => jtemp1%jm_createXY_2(j_point%jm_getX_0(), (j_point%jm_getY_0() + jtemp2%jm_getHalfCellHeight_0()))
        return
  end function
end module RaceTrackStartPointUtil_m

