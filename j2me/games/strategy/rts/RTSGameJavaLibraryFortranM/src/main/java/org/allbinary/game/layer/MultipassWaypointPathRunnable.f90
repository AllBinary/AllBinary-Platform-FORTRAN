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
module MultipassWaypointPathRunnable_m
  use JR_m
  use NullUtil_m
  use ARunnable_m
  use LogUtil_m
  use CommonStrings_m
  use GeographicMapCellPosition_m
  use MultipassState_m
  use PathFindingInfo_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use WaypointPathRunnableBase_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(WaypointPathRunnableBase) :: MultipassWaypointPathRunnable
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(MultipassState), pointer :: f_multipassState => null()
    logical :: f_done = .false.
    class(BasicArrayList), pointer :: f_list => null()
    class(JObject), pointer :: f_pathFindingInfo => null()
    class(JObject), pointer :: f_FIRST_RUNNABLE => null()
    class(JObject), pointer :: f_SECOND_RUNNABLE => null()
    class(JObject), pointer :: f_END_RUNNABLE => null()
    class(JObject), pointer :: f_ALREADY_ENDED_RUNNABLE => null()
    class(JObject), pointer :: f_currentPassRunnable => null()
  contains
    procedure :: jm_setRunning_1 => MultipassWaypointPathRunnable_jm_setRunning_1
    procedure :: jm_run_0 => MultipassWaypointPathRunnable_jm_run_0
    procedure :: jm_reset2_0 => MultipassWaypointPathRunnable_jm_reset2_0
    procedure :: jm_finish_0 => MultipassWaypointPathRunnable_jm_finish_0
    procedure :: jm_isDone_0 => MultipassWaypointPathRunnable_jm_isDone_0
    procedure :: jm_reset_0 => MultipassWaypointPathRunnable_jm_reset_0
    procedure :: jm_processFirstRunnable_0 => MultipassWaypointPathRunnable_jm_processFirstRunnable_0
    procedure :: jm_processSecondRunnable_0 => MultipassWaypointPathRunnable_jm_processSecondRunnable_0
    procedure :: jm_processEndRunnable_0 => MultipassWaypointPathRunnable_jm_processEndRunnable_0
  end type


contains

  function MultipassWaypointPathRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipassWaypointPathRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipassWaypointPathRunnable)
      jresult => object
    end select
  end function

  recursive function MultipassWaypointPathRunnable_jnew_0() result(this)
    class(MultipassWaypointPathRunnable), pointer :: this
    class(NullUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'MultipassWaypointPathRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    this%f_multipassState => MultipassState_jnew_0()
    this%f_done = .false.
    this%f_list => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_pathFindingInfo => jtemp1%f_NULL_OBJECT
    this%f_FIRST_RUNNABLE => FirstRunnable_jnew_1(this)
    this%f_SECOND_RUNNABLE => SecondRunnable_jnew_1(this)
    this%f_END_RUNNABLE => EndRunnable_jnew_1(this)
    this%f_ALREADY_ENDED_RUNNABLE => ARunnable_jnew_0()
    this%f_currentPassRunnable => this%f_FIRST_RUNNABLE
        continue
  end function

  recursive subroutine MultipassWaypointPathRunnable_jm_setRunning_1(this, j_isRunning)
    class(MultipassWaypointPathRunnable), target :: this
    logical, value :: j_isRunning
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_runningP = j_isRunning
        if (this%f_runningP) then
            call this%jm_reset_0()
            this%f_done = .false.
        end if
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_run_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            call this%f_currentPassRunnable%jm_run_0()
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_reset2_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(NullUtil), pointer :: jtemp2
        this%f_multipassState%f_step = 0
        this%f_multipassState%f_iteration = 0
        this%f_multipassState%f_iteration2 = 0
        jtemp2 => NullUtil_jm_getInstance_0()
        this%f_pathFindingInfo => jtemp2%f_NULL_OBJECT
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_finish_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_reset2_0()
        this%f_currentPassRunnable => this%f_ALREADY_ENDED_RUNNABLE
        this%f_done = .true.
  end subroutine

  recursive function MultipassWaypointPathRunnable_jm_isDone_0(this) result(jresult)
    class(MultipassWaypointPathRunnable), target :: this
    logical :: jresult
        jresult = this%f_done
        return
  end function

  recursive subroutine MultipassWaypointPathRunnable_jm_reset_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_reset2_0()
        this%f_currentPassRunnable => this%f_FIRST_RUNNABLE
        this%f_done = .false.
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_processFirstRunnable_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(PathFindingInfo), pointer :: j_localPathFindingInfo
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => this%f_pathFindingLayer%jm_getWaypointRunnableLogHelper_0()
            call jtemp3%jm_start_1(this%f_pathFindingLayer)
            call this%jm_reset2_0()
            j_geographicMapCellPosition => this%f_pathFindingLayer%jm_getCurrentGeographicMapCellPosition_0()
            if ((.not. associated(j_geographicMapCellPosition))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp5 => this%f_targetPathFindingLayer%jm_getWaypointBehavior_0()
            jtemp4 => jtemp5%jm_getWaypoint_0()
            this%f_pathFindingInfo => jtemp4%jm_getPathFindingInfo_1(j_geographicMapCellPosition)
            j_localPathFindingInfo => PathFindingInfo_jcast(this%f_pathFindingInfo)
            jtemp7 => this%f_targetPathFindingLayer%jm_getWaypointBehavior_0()
            jtemp6 => jtemp7%jm_getWaypoint_0()
            this%f_list => jtemp6%jm_getPathsList_3(j_geographicMapCellPosition, j_localPathFindingInfo, this%f_multipassState)
            if ((.not. JR_same(this%f_list, this%f_basicArrayListUtil%jm_getImmutableInstance_0()))) then
                call this%f_END_RUNNABLE%jm_run_0()
            else
                this%f_currentPassRunnable => this%f_SECOND_RUNNABLE
            end if
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_processSecondRunnable_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(PathFindingInfo), pointer :: j_localPathFindingInfo
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_geographicMapCellPosition => this%f_pathFindingLayer%jm_getCurrentGeographicMapCellPosition_0()
            j_localPathFindingInfo => PathFindingInfo_jcast(this%f_pathFindingInfo)
            jtemp9 => this%f_targetPathFindingLayer%jm_getWaypointBehavior_0()
            jtemp8 => jtemp9%jm_getWaypoint_0()
            this%f_list => jtemp8%jm_getPathsList_3(j_geographicMapCellPosition, j_localPathFindingInfo, this%f_multipassState)
            if ((.not. JR_same(this%f_list, this%f_basicArrayListUtil%jm_getImmutableInstance_0()))) then
                call this%f_END_RUNNABLE%jm_run_0()
            end if
  end subroutine

  recursive subroutine MultipassWaypointPathRunnable_jm_processEndRunnable_0(this)
    class(MultipassWaypointPathRunnable), target :: this
    class(WaypointBehaviorBase), pointer :: j_waypointBehavior
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_waypointBehavior => this%f_pathFindingLayer%jm_getWaypointBehavior_0()
            call j_waypointBehavior%jm_setWaypointPathsList_1(this%f_list)
            jtemp10 => this%f_pathFindingLayer%jm_getWaypointRunnableLogHelper_0()
            call jtemp10%jm_end_1(this%f_pathFindingLayer)
        call this%jm_finish_0()
  end subroutine
end module MultipassWaypointPathRunnable_m

function MultipassWaypointPathRunnable_jnew_0_jext() result(this)
  use MultipassWaypointPathRunnable_m, only: JObject, MultipassWaypointPathRunnable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MultipassWaypointPathRunnable_jnew_0()
end function

