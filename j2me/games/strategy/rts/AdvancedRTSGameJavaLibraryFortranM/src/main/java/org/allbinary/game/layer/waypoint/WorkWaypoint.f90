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
! package org.allbinary.game.layer.waypoint
module WorkWaypoint_m
  use JR_m
  use PathFindingLayerInterface_m
  use RTSLayer_m
  use GeologicalGeographicMapCellPosition_m
  use GeologicalResource_m
  use UnitLayer_m
  use UnitWaypointBehavior_m
  use WorkSound_m
  use BasicArrayList_m
  use SmallIntegerSingletonFactory_m
  use Integer_m
  use Waypoint_m
  use WaypointInfoHudPaintable_m
  use GeographicMapCellPositionAreaBase_m
  implicit none

  type, extends(Waypoint) :: WorkWaypoint
  contains
    procedure :: jm_visit_1 => WorkWaypoint_jm_visit_1
    procedure :: jm_getType_0 => WorkWaypoint_jm_getType_0
  end type

  integer(4), save :: WorkWaypoint_jcell_ID
  logical, save :: WorkWaypoint_jset_ID = .false.

contains

  function WorkWaypoint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkWaypoint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkWaypoint)
      jresult => object
    end select
  end function

  function WorkWaypoint_jstatic_ID() result(jresult)
    integer(4) :: jresult
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    if (.not. WorkWaypoint_jset_ID) then
      WorkWaypoint_jset_ID = .true.
      jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
    WorkWaypoint_jcell_ID = jtemp1%jm_getAt_1(25)
    end if
    jresult = WorkWaypoint_jcell_ID
  end function

  subroutine WorkWaypoint_jsetstatic_ID(jvalue)
    integer(4), value :: jvalue
    WorkWaypoint_jset_ID = .true.
    WorkWaypoint_jcell_ID = jvalue
  end subroutine

  recursive function WorkWaypoint_jnew_1(j_ownerLayer) result(this)
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    class(WorkWaypoint), pointer :: this
    allocate(this)
    this%jclass = 'WorkWaypoint'
        continue ! super()
  end function

  recursive subroutine WorkWaypoint_jm_visit_1(this, j_unitLayer)
    class(WorkWaypoint), target :: this
    class(UnitLayer), target, optional :: j_unitLayer
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_occupyList
    logical :: j_outOfResources
    class(GeologicalGeographicMapCellPosition), pointer :: j_geologicalGeographicMapCellPosition
    class(GeologicalResource), pointer :: j_geologicalResource
    integer(4) :: j_maxResourceLoad
    integer(4) :: j_index
    class(WaypointInfoHudPaintable), pointer :: j_waypointInfoHudPaintable
    class(UnitWaypointBehavior), pointer :: j_unitWaypointBehavior
    class(RTSLayer), pointer :: j_rtsLayer
    class(BasicArrayList), pointer :: jtemp2
    class(GeographicMapCellPositionAreaBase), pointer :: jtemp3
    integer(4) :: jtemp4
    class(BasicArrayList), pointer :: jtemp5
    class(BasicArrayList), pointer :: jtemp6
    class(BasicArrayList), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => j_unitLayer%jm_getGroupInterface_0())
        associate (jstaticref2 => this%f_ownerLayer%jm_getGroupInterface_0())
        if ((jstaticref1((0) + 1) /= jstaticref2((0) + 1))) then
            return
        end if
        end associate
        end associate
        jtemp2 => this%jm_getConnectedWaypointList_0()
        j_size = jtemp2%jm_size_0()
        if ((j_size > 0)) then
            jtemp3 => this%f_ownerLayer%jm_getGeographicMapCellPositionArea_0()
            j_occupyList => jtemp3%jm_getOccupyingGeographicMapCellPositionList_0()
            j_outOfResources = .true.
            continue
            continue
            j_index = j_occupyList%jm_size_0()
            do
                j_index = j_index - 1
            jtemp4 = j_index
                if (.not. ((jtemp4 >= 0))) exit
                j_geologicalGeographicMapCellPosition => GeologicalGeographicMapCellPosition_jcast(j_occupyList%jm_get_1(j_index))
                j_geologicalResource => j_geologicalGeographicMapCellPosition%jm_getGeologicalResource_0()
                if ((j_geologicalResource%jm_getTotal_0() >= 1)) then
                    j_outOfResources = .false.
                    j_maxResourceLoad = j_unitLayer%jm_getMaxResourceLoad_0()
                    call j_geologicalResource%jm_remove_1(j_maxResourceLoad)
                    call j_unitLayer%jm_setLoad_1(j_maxResourceLoad)
                end if
            end do
            j_waypointInfoHudPaintable => WaypointInfoHudPaintable_jcast(this%f_ownerLayer%jm_getHudPaintable_0())
            if ((this%f_ownerLayer == j_waypointInfoHudPaintable%jm_getRtsLayer_0())) then
                call j_waypointInfoHudPaintable%jm_updateSelectionInfo_0()
            end if
            if ((.not. j_outOfResources)) then
                j_unitWaypointBehavior => UnitWaypointBehavior_jcast(j_unitLayer%jm_getWaypointBehavior_0())
                continue
                do
                    jtemp7 => this%jm_getConnectedWaypointList_0()
                    if (.not. ((jtemp7%jm_size_0() > 0))) exit
                    jtemp5 => this%jm_getConnectedWaypointList_0()
                    j_rtsLayer => RTSLayer_jcast(jtemp5%jm_get_1(0))
                    if (j_rtsLayer%jm_isDestroyed_0()) then
                        jtemp6 => this%jm_getConnectedWaypointList_0()
                        jdiscardBoolean = jtemp6%jm_remove_1(j_rtsLayer)
                    else
                        jdiscardBoolean = j_unitWaypointBehavior%jm_insertWaypoint_2(0, j_rtsLayer)
                        exit
                    end if
                end do
            end if
        end if
  end subroutine

  recursive function WorkWaypoint_jm_getType_0(this) result(jresult)
    class(WorkWaypoint), target :: this
    integer(4) :: jresult
        jresult = 2
        return
  end function
end module WorkWaypoint_m

