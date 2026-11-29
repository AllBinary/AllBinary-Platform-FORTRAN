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
module WaypointBase_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use PathFindingLayerInterface_m
  use ForcedLogUtil_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use EventStrings_m
  use NoSound_m
  use Sound_m
  use GeographicMapCellPosition_m
  use MultipassState_m
  use PathFindingInfo_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(EventListenerInterface) :: WaypointBase
    class(BasicArrayList), pointer :: f_connectedWaypointList => null()
    class(Sound), pointer :: f_sound => null()
    class(AllBinaryGameLayerManager), pointer :: f_allBinaryGameLayerManagerP => null()
  contains
    procedure :: jm_getSound_0 => WaypointBase_jm_getSound_0
    procedure :: jm_setAllBinaryGameLayerManager_1 => WaypointBase_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_getConnectedWaypointList_0 => WaypointBase_jm_getConnectedWaypointList_0
    procedure :: jm_onEvent_1 => WaypointBase_jm_onEvent_1
    procedure :: jm_getPathFindingInfo_1 => WaypointBase_jm_getPathFindingInfo_1
    procedure :: jm_getPathsList_3 => WaypointBase_jm_getPathsList_3
    procedure :: jm_getPathsListRunnable_1 => WaypointBase_jm_getPathsListRunnable_1
    procedure :: jm_getPathsListFromCacheOnly_1 => WaypointBase_jm_getPathsListFromCacheOnly_1
    procedure :: jm_visit_1 => WaypointBase_jm_visit_1
    procedure :: jm_reset_0 => WaypointBase_jm_reset_0
    procedure :: jm_getType_0 => WaypointBase_jm_getType_0
  end type

  class(WaypointBase), pointer, save :: WaypointBase_jcell_NULL_WAYPOINT_BASE => null()
  logical, save :: WaypointBase_jset_NULL_WAYPOINT_BASE = .false.

contains

  function WaypointBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointBase)
      jresult => object
    end select
  end function

  function WaypointBase_jstatic_NULL_WAYPOINT_BASE() result(jresult)
    class(WaypointBase), pointer :: jresult
    if (.not. WaypointBase_jset_NULL_WAYPOINT_BASE) then
      WaypointBase_jset_NULL_WAYPOINT_BASE = .true.
      WaypointBase_jcell_NULL_WAYPOINT_BASE => WaypointBase_jnew_1(NoSound_jm_getInstance_0())
    end if
    jresult => WaypointBase_jcell_NULL_WAYPOINT_BASE
  end function

  subroutine WaypointBase_jsetstatic_NULL_WAYPOINT_BASE(jvalue)
    class(WaypointBase), target, optional :: jvalue
    WaypointBase_jset_NULL_WAYPOINT_BASE = .true.
    if (present(jvalue)) then
      WaypointBase_jcell_NULL_WAYPOINT_BASE => jvalue
    else
      WaypointBase_jcell_NULL_WAYPOINT_BASE => null()
    end if
  end subroutine

  recursive function WaypointBase_jnew_1(j_sound) result(this)
    class(Sound), target, optional :: j_sound
    class(WaypointBase), pointer :: this
    allocate(this)
    this%jclass = 'WaypointBase'
    this%f_connectedWaypointList => BasicArrayListD_jnew_0()
    
    this%f_allBinaryGameLayerManagerP => AllBinaryGameLayerManager_jm_getNullInstance_0()
        this%f_sound => j_sound
  end function

  recursive function WaypointBase_jm_getSound_0(this) result(jresult)
    class(WaypointBase), target :: this
    class(Sound), pointer :: jresult
        jresult => this%f_sound
        return
  end function

  recursive subroutine WaypointBase_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(WaypointBase), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
        this%f_allBinaryGameLayerManagerP => j_allBinaryGameLayerManager
  end subroutine

  recursive function WaypointBase_jm_getConnectedWaypointList_0(this) result(jresult)
    class(WaypointBase), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_connectedWaypointList
        return
  end function

  recursive subroutine WaypointBase_jm_onEvent_1(this, j_eventObject)
    class(WaypointBase), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp1%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive function WaypointBase_jm_getPathFindingInfo_1(this, j_geographicMapCellPosition) result(jresult)
    class(WaypointBase), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingInfo), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBase_jm_getPathsList_3(this, j_geographicMapCellPosition, j_pathFindingInfo, j_multipassState) result(jresult)
    class(WaypointBase), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBase_jm_getPathsListRunnable_1(this, j_geographicMapCellPosition) result(jresult)
    class(WaypointBase), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBase_jm_getPathsListFromCacheOnly_1(this, j_geographicMapCellPosition) result(jresult)
    class(WaypointBase), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine WaypointBase_jm_visit_1(this, j_unitLayer)
    class(WaypointBase), target :: this
    class(PathFindingLayerInterface), target, optional :: j_unitLayer
    continue
  end subroutine

  recursive subroutine WaypointBase_jm_reset_0(this)
    class(WaypointBase), target :: this
    continue
  end subroutine

  recursive function WaypointBase_jm_getType_0(this) result(jresult)
    class(WaypointBase), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function
end module WaypointBase_m

