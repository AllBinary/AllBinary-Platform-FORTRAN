! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
module WaypointBehaviorBase_m
  use JR_m
  use CollidableDestroyableDamageableLayer_m
  use WaypointBase_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TickableInterface_m
  use AllBinaryLayerManager_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use BasicArrayListS_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(TickableInterface) :: WaypointBehaviorBase
    class(BasicArrayList), pointer :: f_ownedWaypointList => null()
    logical :: f_waypointOverridesAttacking = .false.
    class(WaypointBase), pointer :: f_waypoint => null()
    class(BasicArrayList), pointer :: f_steeringVisitorList => null()
  contains
    procedure :: jm_getName_0 => WaypointBehaviorBase_jm_getName_0
    procedure :: jm_isRunning_0 => WaypointBehaviorBase_jm_isRunning_0
    procedure :: jm_processTick_1 => WaypointBehaviorBase_jm_processTick_1
    procedure :: jm_getOwnedWaypointList_0 => WaypointBehaviorBase_jm_getOwnedWaypointList_0
    procedure :: jm_getWaypoint_0 => WaypointBehaviorBase_jm_getWaypoint_0
    procedure :: jm_setWaypoint_1 => WaypointBehaviorBase_jm_setWaypoint_1
    procedure :: jm_getSteeringVisitorList_0 => WaypointBehaviorBase_jm_getSteeringVisitorList_0
    procedure :: jm_getMovementLogicAsString_0 => WaypointBehaviorBase_jm_getMovementLogicAsString_0
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => WaypointBehaviorBase_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_isInSensorRange_2 => WaypointBehaviorBase_jm_isInSensorRange_2
    procedure :: jm_getCurrentTargetLayerInterface_0 => WaypointBehaviorBase_jm_getCurrentTargetLayerInterface_0
    procedure :: jm_getCurrentTargetingStateString_0 => WaypointBehaviorBase_jm_getCurrentTargetingStateString_0
    procedure :: jm_isTrackingWaypoint_0 => WaypointBehaviorBase_jm_isTrackingWaypoint_0
    procedure :: jm_getCurrentPathGeographicMapCellPosition_0 => WaypointBehaviorBase_jm_getCurrentPathGeographicMapCel_2fa13c98
    procedure :: jm_getCurrentGeographicMapCellHistory_0 => WaypointBehaviorBase_jm_getCurrentGeographicMapCellHistory_0
    procedure :: jm_isWaypointOverridesAttacking_0 => WaypointBehaviorBase_jm_isWaypointOverridesAttacking_0
    procedure :: jm_getNextUnvisitedPathGeographicMapCellPosition_0 => WaypointBehaviorBase_jm_getNextUnvisitedPathGeographic_557c90f3
    procedure :: jm_needToMove_0 => WaypointBehaviorBase_jm_needToMove_0
    procedure :: jm_setWaypointPathsList_1 => WaypointBehaviorBase_jm_setWaypointPathsList_1
    procedure :: jm_getWaypointPathsList_0 => WaypointBehaviorBase_jm_getWaypointPathsList_0
    procedure :: jm_setTarget_1 => WaypointBehaviorBase_jm_setTarget_1
    procedure :: jm_setTargetWithDistance_2 => WaypointBehaviorBase_jm_setTargetWithDistance_2
    procedure :: jm_clearTarget_0 => WaypointBehaviorBase_jm_clearTarget_0
    procedure :: jm_updatePathOnTargetMove_1 => WaypointBehaviorBase_jm_updatePathOnTargetMove_1
  end type


contains

  function WaypointBehaviorBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointBehaviorBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointBehaviorBase)
      jresult => object
    end select
  end function

  recursive function WaypointBehaviorBase_jnew_0() result(this)
    class(WaypointBehaviorBase), pointer :: this
    allocate(this)
    this%jclass = 'WaypointBehaviorBase'
    
    this%f_waypointOverridesAttacking = .true.
    this%f_waypoint => WaypointBase_jstatic_NULL_WAYPOINT_BASE()
    this%f_steeringVisitorList => BasicArrayListD_jnew_0()
        this%f_ownedWaypointList => BasicArrayListS_jnew_1(1)
  end function

  recursive function WaypointBehaviorBase_jm_getName_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: jtemp1
        jtemp1 = JR_className(this)
        jresult = jtemp1
        return
  end function

  recursive function WaypointBehaviorBase_jm_isRunning_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine WaypointBehaviorBase_jm_processTick_1(this, j_allBinaryLayerManager)
    class(WaypointBehaviorBase), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    continue
  end subroutine

  recursive function WaypointBehaviorBase_jm_getOwnedWaypointList_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_ownedWaypointList
        return
  end function

  recursive function WaypointBehaviorBase_jm_getWaypoint_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(WaypointBase), pointer :: jresult
        jresult => this%f_waypoint
        return
  end function

  recursive subroutine WaypointBehaviorBase_jm_setWaypoint_1(this, j_waypoint)
    class(WaypointBehaviorBase), target :: this
    class(WaypointBase), target, optional :: j_waypoint
        this%f_waypoint => j_waypoint
  end subroutine

  recursive function WaypointBehaviorBase_jm_getSteeringVisitorList_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_steeringVisitorList
        return
  end function

  recursive function WaypointBehaviorBase_jm_getMovementLogicAsString_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_isInSensorRange_2(this, j_layerInterface, j_targetDistance) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_layerInterface
    integer(4), value :: j_targetDistance
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_getCurrentTargetLayerInterface_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_getCurrentTargetingStateString_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_isTrackingWaypoint_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_getCurrentPathGeographicMapCel_2fa13c98(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_getCurrentGeographicMapCellHistory_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(GeographicMapCellHistory), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_isWaypointOverridesAttacking_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    logical :: jresult
        jresult = this%f_waypointOverridesAttacking
        return
  end function

  recursive function WaypointBehaviorBase_jm_getNextUnvisitedPathGeographic_557c90f3(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function WaypointBehaviorBase_jm_needToMove_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine WaypointBehaviorBase_jm_setWaypointPathsList_1(this, j_waypointPathsList)
    class(WaypointBehaviorBase), target :: this
    class(BasicArrayList), target, optional :: j_waypointPathsList
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function WaypointBehaviorBase_jm_getWaypointPathsList_0(this) result(jresult)
    class(WaypointBehaviorBase), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine WaypointBehaviorBase_jm_setTarget_1(this, j_layerInterface)
    class(WaypointBehaviorBase), target :: this
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine WaypointBehaviorBase_jm_setTargetWithDistance_2(this, j_layerInterface, j_anotherTargetDistance)
    class(WaypointBehaviorBase), target :: this
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine WaypointBehaviorBase_jm_clearTarget_0(this)
    class(WaypointBehaviorBase), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine WaypointBehaviorBase_jm_updatePathOnTargetMove_1(this, j_reason)
    class(WaypointBehaviorBase), target :: this
    character(len=*), intent(in) :: j_reason
    continue
  end subroutine
end module WaypointBehaviorBase_m

