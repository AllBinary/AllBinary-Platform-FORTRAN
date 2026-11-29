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
module WaypointPathRunnable_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use GeographicMapCellPosition_m
  use Thread_m
  use WaypointPathRunnableBase_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(WaypointPathRunnableBase) :: WaypointPathRunnable
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_run_0 => WaypointPathRunnable_jm_run_0
    procedure :: jm_isDone_0 => WaypointPathRunnable_jm_isDone_0
  end type


contains

  function WaypointPathRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointPathRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointPathRunnable)
      jresult => object
    end select
  end function

  recursive function WaypointPathRunnable_jnew_0() result(this)
    class(WaypointPathRunnable), pointer :: this
    allocate(this)
    this%jclass = 'WaypointPathRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine WaypointPathRunnable_jm_run_0(this)
    class(WaypointPathRunnable), target :: this
    class(WaypointBehaviorBase), pointer :: j_waypointBehavior
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%f_pathFindingLayer%jm_getWaypointRunnableLogHelper_0()
            call jtemp1%jm_start_1(this%f_pathFindingLayer)
            j_waypointBehavior => this%f_pathFindingLayer%jm_getWaypointBehavior_0()
            j_geographicMapCellPosition => this%f_pathFindingLayer%jm_getCurrentGeographicMapCellPosition_0()
            if ((.not. associated(j_geographicMapCellPosition))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp3 => this%f_targetPathFindingLayer%jm_getWaypointBehavior_0()
            jtemp2 => jtemp3%jm_getWaypoint_0()
            call j_waypointBehavior%jm_setWaypointPathsList_1(jtemp2%jm_getPathsListRunnable_1(j_geographicMapCellPosition))
            jtemp4 => this%f_pathFindingLayer%jm_getWaypointRunnableLogHelper_0()
            call jtemp4%jm_end_1(this%f_pathFindingLayer)
            call Thread_jm_sleep_1((15_8 + ((this%f_priorityP * 2))))
  end subroutine

  recursive function WaypointPathRunnable_jm_isDone_0(this) result(jresult)
    class(WaypointPathRunnable), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function
end module WaypointPathRunnable_m

function WaypointPathRunnable_jnew_0_jext() result(this)
  use WaypointPathRunnable_m, only: JObject, WaypointPathRunnable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WaypointPathRunnable_jnew_0()
end function

