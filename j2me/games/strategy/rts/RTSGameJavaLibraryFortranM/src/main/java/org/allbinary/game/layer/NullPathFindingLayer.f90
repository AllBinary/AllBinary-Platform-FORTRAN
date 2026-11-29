! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.game.layer
module NullPathFindingLayer_m
  use JR_m
  use CaptionAnimationHelperBase_m
  use Group_m
  use Waypoint2LogHelper_m
  use WaypointLogHelper_m
  use WaypointRunnableLogHelper_m
  use TrackingEvent_m
  use AllBinaryLayer_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use PathFindingLayerInterface_m
  use GeographicMapCellPositionAreaBase_m
  use SelectionHudPaintable_m
  use RTSLayer2LogHelper_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(PathFindingLayerInterface) :: NullPathFindingLayer
  contains
    procedure :: jm_getName_0 => NullPathFindingLayer_jm_getName_0
    procedure :: jm_getEndGeographicMapCellPositionList_0 => NullPathFindingLayer_jm_getEndGeographicMapCellPositionList_0
    procedure :: jm_shouldHandleStartSameAsEnd_0 => NullPathFindingLayer_jm_shouldHandleStartSameAsEnd_0
    procedure :: jm_getGeographicMapCellPositionArea_0 => NullPathFindingLayer_jm_getGeographicMapCellPositionArea_0
    procedure :: jm_getHudPaintable_0 => NullPathFindingLayer_jm_getHudPaintable_0
    procedure :: jm_handleCost_1 => NullPathFindingLayer_jm_handleCost_1
    procedure :: jm_getParentLayer_0 => NullPathFindingLayer_jm_getParentLayer_0
    procedure :: jm_getRTSLayer2LogHelper_0 => NullPathFindingLayer_jm_getRTSLayer2LogHelper_0
    procedure :: jm_setTarget_1 => NullPathFindingLayer_jm_setTarget_1
    procedure :: jm_init_2 => NullPathFindingLayer_jm_init_2
    procedure :: jm_getMoveOutOfBuildAreaPath_1 => NullPathFindingLayer_jm_getMoveOutOfBuildAreaPath_1
    procedure :: jm_setClosestGeographicMapCellHistory_1 => NullPathFindingLayer_jm_setClosestGeographicMapCellHistory_1
    procedure :: jm_teleportTo_1 => NullPathFindingLayer_jm_teleportTo_1
    procedure :: jm_setLoad_1 => NullPathFindingLayer_jm_setLoad_1
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => NullPathFindingLayer_jm_getSurroundingGeographicMapCel_84d56e20
    procedure :: jm_isSelected_0 => NullPathFindingLayer_jm_isSelected_0
    procedure :: jm_shouldAddWaypointFromBuilding_0 => NullPathFindingLayer_jm_shouldAddWaypointFromBuilding_0
    procedure :: jm_isShowMoreCaptionStates_0 => NullPathFindingLayer_jm_isShowMoreCaptionStates_0
    procedure :: jm_trackTo_1 => NullPathFindingLayer_jm_trackTo_1
    procedure :: jm_trackToDXY_2 => NullPathFindingLayer_jm_trackToDXY_2
    procedure :: jm_buildingChase_2 => NullPathFindingLayer_jm_buildingChase_2
    procedure :: jm_getTrackingEvent_0 => NullPathFindingLayer_jm_getTrackingEvent_0
    procedure :: jm_allStop_0 => NullPathFindingLayer_jm_allStop_0
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => NullPathFindingLayer_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => NullPathFindingLayer_jm_getCurrentGeographicMapCellPosition_0
    procedure :: jm_getTopLeftGeographicMapCellPosition_0 => NullPathFindingLayer_jm_getTopLeftGeographicMapCellPosition_0
    procedure :: jm_getCaptionAnimationHelper_0 => NullPathFindingLayer_jm_getCaptionAnimationHelper_0
    procedure :: jm_getWaypointBehavior_0 => NullPathFindingLayer_jm_getWaypointBehavior_0
    procedure :: jm_getWaypointLogHelper_0 => NullPathFindingLayer_jm_getWaypointLogHelper_0
    procedure :: jm_getWaypoint2LogHelper_0 => NullPathFindingLayer_jm_getWaypoint2LogHelper_0
    procedure :: jm_getWaypointRunnableLogHelper_0 => NullPathFindingLayer_jm_getWaypointRunnableLogHelper_0
    procedure :: jm_getGroupInterface_0 => NullPathFindingLayer_jm_getGroupInterface_0
    procedure :: jm_isDestroyed_0 => NullPathFindingLayer_jm_isDestroyed_0
    procedure :: jm_getSourceId_0 => NullPathFindingLayer_jm_getSourceId_0
  end type

  class(NullPathFindingLayer), pointer, save :: NullPathFindingLayer_jcell_NULL_PATH_FINDING_LAYER => null()
  logical, save :: NullPathFindingLayer_jset_NULL_PATH_FINDING_LAYER = .false.

contains

  function NullPathFindingLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullPathFindingLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullPathFindingLayer)
      jresult => object
    end select
  end function

  function NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER() result(jresult)
    class(NullPathFindingLayer), pointer :: jresult
    if (.not. NullPathFindingLayer_jset_NULL_PATH_FINDING_LAYER) then
      NullPathFindingLayer_jset_NULL_PATH_FINDING_LAYER = .true.
      NullPathFindingLayer_jcell_NULL_PATH_FINDING_LAYER => NullPathFindingLayer_jnew_0()
    end if
    jresult => NullPathFindingLayer_jcell_NULL_PATH_FINDING_LAYER
  end function

  subroutine NullPathFindingLayer_jsetstatic_NULL_PATH_FINDING_LAYER(jvalue)
    class(NullPathFindingLayer), target, optional :: jvalue
    NullPathFindingLayer_jset_NULL_PATH_FINDING_LAYER = .true.
    if (present(jvalue)) then
      NullPathFindingLayer_jcell_NULL_PATH_FINDING_LAYER => jvalue
    else
      NullPathFindingLayer_jcell_NULL_PATH_FINDING_LAYER => null()
    end if
  end subroutine

  function NullPathFindingLayer_jnew_0() result(this)
    class(NullPathFindingLayer), pointer :: this
    allocate(this)
    this%jclass = 'NullPathFindingLayer'
  end function

  recursive function NullPathFindingLayer_jm_getName_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getEndGeographicMapCellPositionList_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_shouldHandleStartSameAsEnd_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getGeographicMapCellPositionArea_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getHudPaintable_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullPathFindingLayer_jm_handleCost_1(this, j_ownerLayer)
    class(NullPathFindingLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullPathFindingLayer_jm_getParentLayer_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getRTSLayer2LogHelper_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(RTSLayer2LogHelper), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullPathFindingLayer_jm_setTarget_1(this, j_targetGameLayer)
    class(NullPathFindingLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_targetGameLayer
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullPathFindingLayer_jm_init_2(this, j_geographicMapCellHistory, j_geographicMapCellPositionBasicArrayList)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullPathFindingLayer_jm_getMoveOutOfBuildAreaPath_1(this, j_geographicMapCellPosition) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullPathFindingLayer_jm_setClosestGeographicMapCellHistory_1(this, j_pathsList)
    class(NullPathFindingLayer), target :: this
    class(BasicArrayList), target, optional :: j_pathsList
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullPathFindingLayer_jm_teleportTo_1(this, j_geographicMapCellPosition)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullPathFindingLayer_jm_setLoad_1(this, j_resource)
    class(NullPathFindingLayer), target :: this
    integer(4), value :: j_resource
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullPathFindingLayer_jm_getSurroundingGeographicMapCel_84d56e20(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_isSelected_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_shouldAddWaypointFromBuilding_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_isShowMoreCaptionStates_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullPathFindingLayer_jm_trackTo_1(this, j_reason)
    class(NullPathFindingLayer), target :: this
    character(len=*), intent(in) :: j_reason
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullPathFindingLayer_jm_trackToDXY_2(this, j_dx, j_dy)
    class(NullPathFindingLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullPathFindingLayer_jm_buildingChase_2(this, j_allbinaryLayer, j_cellPosition) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getTrackingEvent_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(TrackingEvent), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullPathFindingLayer_jm_allStop_0(this)
    class(NullPathFindingLayer), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullPathFindingLayer_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getCurrentGeographicMapCellPosition_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getTopLeftGeographicMapCellPosition_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getCaptionAnimationHelper_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(CaptionAnimationHelperBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getWaypointBehavior_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(WaypointBehaviorBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getWaypointLogHelper_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(WaypointLogHelper), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getWaypoint2LogHelper_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(Waypoint2LogHelper), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getWaypointRunnableLogHelper_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    class(WaypointRunnableLogHelper), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getGroupInterface_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    type(JRef), allocatable :: jresult(:)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_isDestroyed_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullPathFindingLayer_jm_getSourceId_0(this) result(jresult)
    class(NullPathFindingLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module NullPathFindingLayer_m

