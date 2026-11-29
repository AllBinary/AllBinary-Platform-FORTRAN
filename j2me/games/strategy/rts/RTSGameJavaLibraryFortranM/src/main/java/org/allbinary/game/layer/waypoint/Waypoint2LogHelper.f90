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
module Waypoint2LogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  use WaypointBehaviorBase_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: Waypoint2LogHelper
  contains
    procedure :: jm_initRange_3 => Waypoint2LogHelper_jm_initRange_3
    procedure :: jm_processPossibleTarget_6 => Waypoint2LogHelper_jm_processPossibleTarget_6
    procedure :: jm_processSetTarget_4 => Waypoint2LogHelper_jm_processSetTarget_4
    procedure :: jm_processPossibleTargetCloser_4 => Waypoint2LogHelper_jm_processPossibleTargetCloser_4
    procedure :: jm_setTarget_4 => Waypoint2LogHelper_jm_setTarget_4
    procedure :: jm_setTargetPath_1 => Waypoint2LogHelper_jm_setTargetPath_1
    procedure :: jm_setTargetPathIgnoreNewPath_2 => Waypoint2LogHelper_jm_setTargetPathIgnoreNewPath_2
    procedure :: jm_processWaypoint_4 => Waypoint2LogHelper_jm_processWaypoint_4
    procedure :: jm_processWaypointTracked_2 => Waypoint2LogHelper_jm_processWaypointTracked_2
    procedure :: jm_processWaypointTrackedVisit_2 => Waypoint2LogHelper_jm_processWaypointTrackedVisit_2
    procedure :: jm_processWaypointTrackedWithoutProgress_2 => Waypoint2LogHelper_jm_processWaypointTrackedWithoutProgress_2
    procedure :: jm_wander_1 => Waypoint2LogHelper_jm_wander_1
    procedure :: jm_targetDestroyed_1 => Waypoint2LogHelper_jm_targetDestroyed_1
    procedure :: jm_processTargeting_3 => Waypoint2LogHelper_jm_processTargeting_3
    procedure :: jm_processTargetingNonWayPoint_3 => Waypoint2LogHelper_jm_processTargetingNonWayPoint_3
    procedure :: jm_removeWaypoint_4 => Waypoint2LogHelper_jm_removeWaypoint_4
    procedure :: jm_removeWaypointList_3 => Waypoint2LogHelper_jm_removeWaypointList_3
    procedure :: jm_removeWaypointClear_1 => Waypoint2LogHelper_jm_removeWaypointClear_1
    procedure :: jm_clearTarget_1 => Waypoint2LogHelper_jm_clearTarget_1
    procedure :: jm_addWaypointFromUser_2 => Waypoint2LogHelper_jm_addWaypointFromUser_2
    procedure :: jm_targetMovedSoRetarget_1 => Waypoint2LogHelper_jm_targetMovedSoRetarget_1
  end type

  class(Waypoint2LogHelper), pointer, save :: Waypoint2LogHelper_jcell_instance => null()
  logical, save :: Waypoint2LogHelper_jset_instance = .false.

contains

  function Waypoint2LogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Waypoint2LogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Waypoint2LogHelper)
      jresult => object
    end select
  end function

  function Waypoint2LogHelper_jstatic_instance() result(jresult)
    class(Waypoint2LogHelper), pointer :: jresult
    if (.not. Waypoint2LogHelper_jset_instance) then
      Waypoint2LogHelper_jset_instance = .true.
      Waypoint2LogHelper_jcell_instance => Waypoint2LogHelper_jnew_0()
    end if
    jresult => Waypoint2LogHelper_jcell_instance
  end function

  subroutine Waypoint2LogHelper_jsetstatic_instance(jvalue)
    class(Waypoint2LogHelper), target, optional :: jvalue
    Waypoint2LogHelper_jset_instance = .true.
    if (present(jvalue)) then
      Waypoint2LogHelper_jcell_instance => jvalue
    else
      Waypoint2LogHelper_jcell_instance => null()
    end if
  end subroutine

  function Waypoint2LogHelper_jnew_0() result(this)
    class(Waypoint2LogHelper), pointer :: this
    allocate(this)
    this%jclass = 'Waypoint2LogHelper'
  end function

  recursive function Waypoint2LogHelper_jm_getInstance_0() result(jresult)
    class(Waypoint2LogHelper), pointer :: jresult
        jresult => Waypoint2LogHelper_jstatic_instance()
        return
  end function

  recursive subroutine Waypoint2LogHelper_jm_initRange_3(this, j_associatedAdvancedRTSGameLayer, j_closeRange, j_sensorRange)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_closeRange
    integer(4), value :: j_sensorRange
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processPossibleTarget_6(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance, j_isShorterThanCurrentTargetDistance, j_isCurrentTargetDestroyed)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    logical, value :: j_isShorterThanCurrentTargetDistance
    logical, value :: j_isCurrentTargetDestroyed
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processSetTarget_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processPossibleTargetCloser_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_setTarget_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_setTargetPath_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_setTargetPathIgnoreNewPath_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_targetLayer, j_size)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_targetLayer
    integer(4), value :: j_size
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processWaypointTracked_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processWaypointTrackedVisit_2(this, j_associatedAdvancedRTSGameLayer, j_geographicMapCellPosition)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processWaypointTrackedWithoutProgress_2(this, j_associatedAdvancedRTSGameLayer, j_reason)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    character(len=*), intent(in) :: j_reason
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_wander_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_targetDestroyed_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processTargeting_3(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_processTargetingNonWayPoint_3(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_removeWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_waypointLayer, j_reason)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_waypointLayer
    character(len=*), intent(in) :: j_reason
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_removeWaypointList_3(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_list)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(BasicArrayList), target, optional :: j_list
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_removeWaypointClear_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_clearTarget_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_addWaypointFromUser_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine Waypoint2LogHelper_jm_targetMovedSoRetarget_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine
end module Waypoint2LogHelper_m

