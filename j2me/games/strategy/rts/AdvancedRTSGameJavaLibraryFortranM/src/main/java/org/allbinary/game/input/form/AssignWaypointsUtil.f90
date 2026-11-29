! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.input.form
module AssignWaypointsUtil_m
  use JR_m
  use AdvancedRTSGameLayer_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  use RTSLayer_m
  use RTSLayerEvent_m
  use UnitLayer_m
  use UnitWaypointBehavior_m
  use BasicArrayList_m
  use CommonStrings_m
  use LogUtil_m
  use PrimaryWaypointHelper_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(JObject) :: AssignWaypointsUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(RTSLayerEvent), pointer :: f_WAYPOINT_EVENT => null()
  contains
    procedure :: jm_set_2 => AssignWaypointsUtil_jm_set_2
  end type

  class(AssignWaypointsUtil), pointer, save :: AssignWaypointsUtil_jcell_instance => null()
  logical, save :: AssignWaypointsUtil_jset_instance = .false.

contains

  function AssignWaypointsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AssignWaypointsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AssignWaypointsUtil)
      jresult => object
    end select
  end function

  function AssignWaypointsUtil_jstatic_instance() result(jresult)
    class(AssignWaypointsUtil), pointer :: jresult
    if (.not. AssignWaypointsUtil_jset_instance) then
      AssignWaypointsUtil_jset_instance = .true.
      AssignWaypointsUtil_jcell_instance => AssignWaypointsUtil_jnew_0()
    end if
    jresult => AssignWaypointsUtil_jcell_instance
  end function

  subroutine AssignWaypointsUtil_jsetstatic_instance(jvalue)
    class(AssignWaypointsUtil), target, optional :: jvalue
    AssignWaypointsUtil_jset_instance = .true.
    if (present(jvalue)) then
      AssignWaypointsUtil_jcell_instance => jvalue
    else
      AssignWaypointsUtil_jcell_instance => null()
    end if
  end subroutine

  function AssignWaypointsUtil_jnew_0() result(this)
    class(AssignWaypointsUtil), pointer :: this
    allocate(this)
    this%jclass = 'AssignWaypointsUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_WAYPOINT_EVENT => RTSLayerEvent_jnew_1(NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER())
  end function

  recursive function AssignWaypointsUtil_jm_getInstance_0() result(jresult)
    class(AssignWaypointsUtil), pointer :: jresult
        jresult => AssignWaypointsUtil_jstatic_instance()
        return
  end function

  recursive subroutine AssignWaypointsUtil_jm_set_2(this, j_unitLayer, j_ownerAdvancedRTSGameLayer)
    class(AssignWaypointsUtil), target :: this
    class(UnitLayer), target, optional :: j_unitLayer
    class(AdvancedRTSGameLayer), target, optional :: j_ownerAdvancedRTSGameLayer
    class(BasicArrayList), pointer :: j_list
    class(UnitWaypointBehavior), pointer :: j_unitWaypointBehavior
    class(RTSLayer), pointer :: j_ownedWaypointLayer
    integer(4) :: j_index
    class(PathFindingLayerInterface), pointer :: j_waypointLayer
    class(CommonStrings), pointer :: j_commonStrings
    class(WaypointBehaviorBase), pointer :: jtemp1
    class(PrimaryWaypointHelper), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => j_ownerAdvancedRTSGameLayer%jm_getWaypointBehavior_0()
            j_list => jtemp1%jm_getOwnedWaypointList_0()
            j_unitWaypointBehavior => UnitWaypointBehavior_jcast(j_unitLayer%jm_getWaypointBehavior_0())
            j_index = (j_list%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_ownedWaypointLayer => RTSLayer_jcast(j_list%jm_get_1(j_index))
                call this%f_WAYPOINT_EVENT%jm_setRtsLayer_1(RTSLayer_jas_PathFindingLayerInterface_jnew(j_ownedWaypointLayer))
                call j_unitWaypointBehavior%jm_onWaypointEvent_1(this%f_WAYPOINT_EVENT)
                j_index = j_index - 1
            end do
            jtemp2 => PrimaryWaypointHelper_jm_getInstance_0()
            j_waypointLayer => jtemp2%jm_getWaypointLayer_0()
            if ((.not. JR_same(j_waypointLayer, NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()))) then
                call this%f_WAYPOINT_EVENT%jm_setRtsLayer_1(j_waypointLayer)
                call j_unitWaypointBehavior%jm_onWaypointEvent_1(this%f_WAYPOINT_EVENT)
            end if
  end subroutine
end module AssignWaypointsUtil_m

