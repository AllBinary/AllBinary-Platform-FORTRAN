! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module WaypointLogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  use WaypointBehaviorBase_m
  use CollidableDestroyableDamageableLayer_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: WaypointLogHelper
  contains
    procedure :: jm_onWaypointEvent_2 => WaypointLogHelper_jm_onWaypointEvent_2
    procedure :: jm_addWaypointFromBuilding_2 => WaypointLogHelper_jm_addWaypointFromBuilding_2
    procedure :: jm_addWaypointFromBuildingList_3 => WaypointLogHelper_jm_addWaypointFromBuildingList_3
    procedure :: jm_insertWaypoint_4 => WaypointLogHelper_jm_insertWaypoint_4
    procedure :: jm_insertWaypointList_5 => WaypointLogHelper_jm_insertWaypointList_5
    procedure :: jm_setRandomGeographicMapCellHistoryList_2 => WaypointLogHelper_jm_setRandomGeographicMapCellHistoryList_2
    procedure :: jm_moveAwayFromBuilding_1 => WaypointLogHelper_jm_moveAwayFromBuilding_1
    procedure :: jm_needToMove_2 => WaypointLogHelper_jm_needToMove_2
    procedure :: jm_setRandomGeographicMapCellHistory_1 => WaypointLogHelper_jm_setRandomGeographicMapCellHistory_1
    procedure :: jm_setCurrentPathGeographicMapCellPosition_3 => WaypointLogHelper_jm_setCurrentPathGeographicMapCellPosition_3
    procedure :: jm_setNextUnvisitedPathGeographicMapCellPosition_3 => WaypointLogHelper_jm_setNextUnvisitedPathGeographicMap_a4680cf5
  end type

  class(WaypointLogHelper), pointer, save :: WaypointLogHelper_jcell_instance => null()
  logical, save :: WaypointLogHelper_jset_instance = .false.

contains

  function WaypointLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointLogHelper)
      jresult => object
    end select
  end function

  function WaypointLogHelper_jstatic_instance() result(jresult)
    class(WaypointLogHelper), pointer :: jresult
    if (.not. WaypointLogHelper_jset_instance) then
      WaypointLogHelper_jset_instance = .true.
      WaypointLogHelper_jcell_instance => WaypointLogHelper_jnew_0()
    end if
    jresult => WaypointLogHelper_jcell_instance
  end function

  subroutine WaypointLogHelper_jsetstatic_instance(jvalue)
    class(WaypointLogHelper), target, optional :: jvalue
    WaypointLogHelper_jset_instance = .true.
    if (present(jvalue)) then
      WaypointLogHelper_jcell_instance => jvalue
    else
      WaypointLogHelper_jcell_instance => null()
    end if
  end subroutine

  function WaypointLogHelper_jnew_0() result(this)
    class(WaypointLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'WaypointLogHelper'
  end function

  recursive function WaypointLogHelper_jm_getInstance_0() result(jresult)
    class(WaypointLogHelper), pointer :: jresult
        jresult => WaypointLogHelper_jstatic_instance()
        return
  end function

  recursive subroutine WaypointLogHelper_jm_onWaypointEvent_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_addWaypointFromBuilding_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_addWaypointFromBuildingList_3(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer, j_list)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    class(BasicArrayList), target, optional :: j_list
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_insertWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, j_waypointName)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    character(len=*), intent(in) :: j_waypointName
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_insertWaypointList_5(this, j_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, j_waypointName, j_list)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    character(len=*), intent(in) :: j_waypointName
    class(BasicArrayList), target, optional :: j_list
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_setRandomGeographicMapCellHistoryList_2(this, j_associatedAdvancedRTSGameLayer, j_pathsList)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(BasicArrayList), target, optional :: j_pathsList
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_moveAwayFromBuilding_1(this, j_associatedAdvancedRTSGameLayer)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_needToMove_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_setRandomGeographicMapCellHistory_1(this, j_associatedAdvancedRTSGameLayer)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_setCurrentPathGeographicMapCellPosition_3(this, j_associatedAdvancedRTSGameLayer, j_existingCurrentPathGeographicMapCellPosition, j_currentPathGeographicMapCellPosition)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_existingCurrentPathGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_currentPathGeographicMapCellPosition
    continue
  end subroutine

  recursive subroutine WaypointLogHelper_jm_setNextUnvisitedPathGeographicMap_a4680cf5(this, j_associatedAdvancedRTSGameLayer, j_existingNextUnvisitedPathGeographicMapCellPosition, j_nextUnvisitedPathGeographicMapCellPosition)
    class(WaypointLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_existingNextUnvisitedPathGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_nextUnvisitedPathGeographicMapCellPosition
    continue
  end subroutine
end module WaypointLogHelper_m

