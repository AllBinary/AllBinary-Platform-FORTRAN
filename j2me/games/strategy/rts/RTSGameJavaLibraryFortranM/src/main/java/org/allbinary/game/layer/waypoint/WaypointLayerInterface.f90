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
module WaypointLayerInterface_m
  use JR_m
  use CaptionAnimationHelperBase_m
  use WaypointBehaviorBase_m
  use TrackingEvent_m
  use AllBinaryLayer_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use WaypointLogHelper_m
  use Waypoint2LogHelper_m
  use WaypointRunnableLogHelper_m
  implicit none

  type, extends(JObject) :: WaypointLayerInterface
  contains
    procedure :: jm_init_2 => WaypointLayerInterface_jm_init_2
    procedure :: jm_getMoveOutOfBuildAreaPath_1 => WaypointLayerInterface_jm_getMoveOutOfBuildAreaPath_1
    procedure :: jm_setClosestGeographicMapCellHistory_1 => WaypointLayerInterface_jm_setClosestGeographicMapCellHistory_1
    procedure :: jm_teleportTo_1 => WaypointLayerInterface_jm_teleportTo_1
    procedure :: jm_setLoad_1 => WaypointLayerInterface_jm_setLoad_1
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => WaypointLayerInterface_jm_getSurroundingGeographicMapC_e367c12b
    procedure :: jm_isSelected_0 => WaypointLayerInterface_jm_isSelected_0
    procedure :: jm_shouldAddWaypointFromBuilding_0 => WaypointLayerInterface_jm_shouldAddWaypointFromBuilding_0
    procedure :: jm_isShowMoreCaptionStates_0 => WaypointLayerInterface_jm_isShowMoreCaptionStates_0
    procedure :: jm_trackTo_1 => WaypointLayerInterface_jm_trackTo_1
    procedure :: jm_trackToDXY_2 => WaypointLayerInterface_jm_trackToDXY_2
    procedure :: jm_buildingChase_2 => WaypointLayerInterface_jm_buildingChase_2
    procedure :: jm_getTrackingEvent_0 => WaypointLayerInterface_jm_getTrackingEvent_0
    procedure :: jm_allStop_0 => WaypointLayerInterface_jm_allStop_0
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => WaypointLayerInterface_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => WaypointLayerInterface_jm_getCurrentGeographicMapCellPosition_0
    procedure :: jm_getTopLeftGeographicMapCellPosition_0 => WaypointLayerInterface_jm_getTopLeftGeographicMapCellPosition_0
    procedure :: jm_getCaptionAnimationHelper_0 => WaypointLayerInterface_jm_getCaptionAnimationHelper_0
    procedure :: jm_getWaypointBehavior_0 => WaypointLayerInterface_jm_getWaypointBehavior_0
    procedure :: jm_getWaypointLogHelper_0 => WaypointLayerInterface_jm_getWaypointLogHelper_0
    procedure :: jm_getWaypoint2LogHelper_0 => WaypointLayerInterface_jm_getWaypoint2LogHelper_0
    procedure :: jm_getWaypointRunnableLogHelper_0 => WaypointLayerInterface_jm_getWaypointRunnableLogHelper_0
  end type


contains

  function WaypointLayerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointLayerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointLayerInterface)
      jresult => object
    end select
  end function

  function WaypointLayerInterface_jnew_0() result(this)
    class(WaypointLayerInterface), pointer :: this
    allocate(this)
    this%jclass = 'WaypointLayerInterface'
  end function

  recursive subroutine WaypointLayerInterface_jm_init_2(this, j_geographicMapCellHistory, j_geographicMapCellPositionBasicArrayList)
    class(WaypointLayerInterface), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
    error stop 'AbstractMethodError: WaypointLayerInterface.init'
  end subroutine

  recursive function WaypointLayerInterface_jm_getMoveOutOfBuildAreaPath_1(this, j_geographicMapCellPosition) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getMoveOutOfBuildAreaPath'
  end function

  recursive subroutine WaypointLayerInterface_jm_setClosestGeographicMapCellHistory_1(this, j_pathsList)
    class(WaypointLayerInterface), target :: this
    class(BasicArrayList), target, optional :: j_pathsList
    error stop 'AbstractMethodError: WaypointLayerInterface.setClosestGeographicMapCellHistory'
  end subroutine

  recursive subroutine WaypointLayerInterface_jm_teleportTo_1(this, j_geographicMapCellPosition)
    class(WaypointLayerInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    error stop 'AbstractMethodError: WaypointLayerInterface.teleportTo'
  end subroutine

  recursive subroutine WaypointLayerInterface_jm_setLoad_1(this, j_resource)
    class(WaypointLayerInterface), target :: this
    integer(4), value :: j_resource
    error stop 'AbstractMethodError: WaypointLayerInterface.setLoad'
  end subroutine

  recursive function WaypointLayerInterface_jm_getSurroundingGeographicMapC_e367c12b(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getSurroundingGeographicMapCellPositionList'
  end function

  recursive function WaypointLayerInterface_jm_isSelected_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.isSelected'
  end function

  recursive function WaypointLayerInterface_jm_shouldAddWaypointFromBuilding_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.shouldAddWaypointFromBuilding'
  end function

  recursive function WaypointLayerInterface_jm_isShowMoreCaptionStates_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.isShowMoreCaptionStates'
  end function

  recursive subroutine WaypointLayerInterface_jm_trackTo_1(this, j_reason)
    class(WaypointLayerInterface), target :: this
    character(len=*), intent(in) :: j_reason
    error stop 'AbstractMethodError: WaypointLayerInterface.trackTo'
  end subroutine

  recursive subroutine WaypointLayerInterface_jm_trackToDXY_2(this, j_dx, j_dy)
    class(WaypointLayerInterface), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    error stop 'AbstractMethodError: WaypointLayerInterface.trackToDXY'
  end subroutine

  recursive function WaypointLayerInterface_jm_buildingChase_2(this, j_allbinaryLayer, j_cellPosition) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    logical :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.buildingChase'
  end function

  recursive function WaypointLayerInterface_jm_getTrackingEvent_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(TrackingEvent), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getTrackingEvent'
  end function

  recursive subroutine WaypointLayerInterface_jm_allStop_0(this)
    class(WaypointLayerInterface), target :: this
    error stop 'AbstractMethodError: WaypointLayerInterface.allStop'
  end subroutine

  recursive function WaypointLayerInterface_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.isWaypointListEmptyOrOnlyTargets'
  end function

  recursive function WaypointLayerInterface_jm_getCurrentGeographicMapCellPosition_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getCurrentGeographicMapCellPosition'
  end function

  recursive function WaypointLayerInterface_jm_getTopLeftGeographicMapCellPosition_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getTopLeftGeographicMapCellPosition'
  end function

  recursive function WaypointLayerInterface_jm_getCaptionAnimationHelper_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(CaptionAnimationHelperBase), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getCaptionAnimationHelper'
  end function

  recursive function WaypointLayerInterface_jm_getWaypointBehavior_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(WaypointBehaviorBase), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getWaypointBehavior'
  end function

  recursive function WaypointLayerInterface_jm_getWaypointLogHelper_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(WaypointLogHelper), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getWaypointLogHelper'
  end function

  recursive function WaypointLayerInterface_jm_getWaypoint2LogHelper_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(Waypoint2LogHelper), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getWaypoint2LogHelper'
  end function

  recursive function WaypointLayerInterface_jm_getWaypointRunnableLogHelper_0(this) result(jresult)
    class(WaypointLayerInterface), target :: this
    class(WaypointRunnableLogHelper), pointer :: jresult
    error stop 'AbstractMethodError: WaypointLayerInterface.getWaypointRunnableLogHelper'
  end function
end module WaypointLayerInterface_m

