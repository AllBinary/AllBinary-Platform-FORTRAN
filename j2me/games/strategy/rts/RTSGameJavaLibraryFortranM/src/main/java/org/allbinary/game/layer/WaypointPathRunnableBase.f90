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
! package org.allbinary.game.layer
module WaypointPathRunnableBase_m
  use JR_m
  use AllBinaryLayer_m
  use LayerDistanceUtil_m
  use PriorityRunnable_m
  use RunnableInterface_m
  use Integer_m
  use Thread_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(RunnableInterface) :: WaypointPathRunnableBase
    class(LayerDistanceUtil), pointer :: f_layerDistanceUtil => null()
    class(PathFindingLayerInterface), pointer :: f_pathFindingLayer => null()
    class(PathFindingLayerInterface), pointer :: f_targetPathFindingLayer => null()
    integer(4) :: f_priorityP = 0
    logical :: f_runningP = .false.
  contains
    procedure :: jm_isRunning_0 => WaypointPathRunnableBase_jm_isRunning_0
    procedure :: jm_setRunning_1 => WaypointPathRunnableBase_jm_setRunning_1
    procedure :: jm_setThread_1 => WaypointPathRunnableBase_jm_setThread_1
    procedure :: jm_setTargetLayer_1 => WaypointPathRunnableBase_jm_setTargetLayer_1
    procedure :: jm_setPriority_0 => WaypointPathRunnableBase_jm_setPriority_0
    procedure :: jm_getTargetLayer_0 => WaypointPathRunnableBase_jm_getTargetLayer_0
    procedure :: jm_setUnitLayer_1 => WaypointPathRunnableBase_jm_setUnitLayer_1
    procedure :: jm_getPriority_0 => WaypointPathRunnableBase_jm_getPriority_0
    procedure :: jm_isDone_0 => WaypointPathRunnableBase_jm_isDone_0
    procedure :: jm_run_0 => WaypointPathRunnableBase_jm_run_0
    procedure :: jm_reset_0 => WaypointPathRunnableBase_jm_reset_0
  end type

  ! WaypointPathRunnableBase used as a PriorityRunnable
  type, extends(PriorityRunnable) :: WaypointPathRunnableBase_jas_PriorityRunnable
    class(WaypointPathRunnableBase), pointer :: jtarget => null()
  contains
    procedure :: jm_getPriority_0 => WaypointPathRunnableBase_jas_PriorityRunnable_jm_getPriority_0
    procedure :: jm_isDone_0 => WaypointPathRunnableBase_jas_PriorityRunnable_jm_isDone_0
    procedure :: jm_reset_0 => WaypointPathRunnableBase_jas_PriorityRunnable_jm_reset_0
  end type


contains

  function WaypointPathRunnableBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointPathRunnableBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointPathRunnableBase)
      jresult => object
    class is (WaypointPathRunnableBase_jas_PriorityRunnable)
      jresult => object%jtarget
    end select
  end function

  function WaypointPathRunnableBase_jas_PriorityRunnable_jnew(object) result(jresult)
    class(WaypointPathRunnableBase), target :: object
    class(WaypointPathRunnableBase_jas_PriorityRunnable), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WaypointPathRunnableBase'
    jresult%jtarget => object
  end function

  recursive function WaypointPathRunnableBase_jas_PriorityRunnable_jm_getPriority_0(this) result(jresult)
    class(WaypointPathRunnableBase_jas_PriorityRunnable), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getPriority_0()
  end function

  recursive function WaypointPathRunnableBase_jas_PriorityRunnable_jm_isDone_0(this) result(jresult)
    class(WaypointPathRunnableBase_jas_PriorityRunnable), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isDone_0()
  end function

  recursive subroutine WaypointPathRunnableBase_jas_PriorityRunnable_jm_reset_0(this)
    class(WaypointPathRunnableBase_jas_PriorityRunnable), target :: this
    call this%jtarget%jm_reset_0()
  end subroutine

  function WaypointPathRunnableBase_jnew_0() result(this)
    class(WaypointPathRunnableBase), pointer :: this
    allocate(this)
    this%jclass = 'WaypointPathRunnableBase'
    this%f_layerDistanceUtil => LayerDistanceUtil_jm_getInstance_0()
    this%f_pathFindingLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
    this%f_targetPathFindingLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
    this%f_priorityP = Integer_jstatic_MAX_VALUE()
    
  end function

  recursive function WaypointPathRunnableBase_jm_isRunning_0(this) result(jresult)
    class(WaypointPathRunnableBase), target :: this
    logical :: jresult
        jresult = this%f_runningP
        return
  end function

  recursive subroutine WaypointPathRunnableBase_jm_setRunning_1(this, j_isRunning)
    class(WaypointPathRunnableBase), target :: this
    logical, value :: j_isRunning
        this%f_runningP = j_isRunning
  end subroutine

  recursive subroutine WaypointPathRunnableBase_jm_setThread_1(this, j_thread)
    class(WaypointPathRunnableBase), target :: this
    class(Thread), target, optional :: j_thread
    continue
  end subroutine

  recursive subroutine WaypointPathRunnableBase_jm_setTargetLayer_1(this, j_waypointLayer)
    class(WaypointPathRunnableBase), target :: this
    class(PathFindingLayerInterface), target, optional :: j_waypointLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_targetPathFindingLayer => j_waypointLayer
        call this%jm_setPriority_0()
  end subroutine

  recursive subroutine WaypointPathRunnableBase_jm_setPriority_0(this)
    class(WaypointPathRunnableBase), target :: this
    class(AllBinaryLayer), pointer :: j_pathFindingLayer
    class(AllBinaryLayer), pointer :: j_targetLayer
    integer(4) :: j_distance
    integer(4) :: j_distanceCategory
        j_pathFindingLayer => AllBinaryLayer_jcast(this%f_pathFindingLayer)
        j_targetLayer => AllBinaryLayer_jcast(this%f_targetPathFindingLayer)
        if (associated(j_targetLayer)) then
            j_distance = this%f_layerDistanceUtil%jm_getDistance_2(j_targetLayer, j_pathFindingLayer)
            j_distanceCategory = (j_distance / 70)
            this%f_priorityP = j_distanceCategory
        end if
  end subroutine

  recursive function WaypointPathRunnableBase_jm_getTargetLayer_0(this) result(jresult)
    class(WaypointPathRunnableBase), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        jresult => this%f_targetPathFindingLayer
        return
  end function

  recursive subroutine WaypointPathRunnableBase_jm_setUnitLayer_1(this, j_unitLayer)
    class(WaypointPathRunnableBase), target :: this
    class(PathFindingLayerInterface), target, optional :: j_unitLayer
        this%f_pathFindingLayer => j_unitLayer
  end subroutine

  recursive function WaypointPathRunnableBase_jm_getPriority_0(this) result(jresult)
    class(WaypointPathRunnableBase), target :: this
    integer(4) :: jresult
        jresult = this%f_priorityP
        return
  end function

  recursive function WaypointPathRunnableBase_jm_isDone_0(this) result(jresult)
    class(WaypointPathRunnableBase), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive subroutine WaypointPathRunnableBase_jm_run_0(this)
    class(WaypointPathRunnableBase), target :: this
    continue
  end subroutine

  recursive subroutine WaypointPathRunnableBase_jm_reset_0(this)
    class(WaypointPathRunnableBase), target :: this
    continue
  end subroutine
end module WaypointPathRunnableBase_m

