! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.layer.waypoint.event
module WaypointEventHandler_m
  use JR_m
  use RTSLayerEvent_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use WaypointEventListenerInterface_m
  implicit none

  type, extends(BasicEventHandler) :: WaypointEventHandler
  contains
    procedure :: jm_process_2 => WaypointEventHandler_jm_process_2
  end type


contains

  function WaypointEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointEventHandler)
      jresult => object
    end select
  end function

  recursive function WaypointEventHandler_jnew_0() result(this)
    class(WaypointEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'WaypointEventHandler'
        continue
  end function

  recursive subroutine WaypointEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(WaypointEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(WaypointEventListenerInterface), pointer :: j_waypointEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_waypointEventListenerInterface => WaypointEventListenerInterface_jcast(j_eventListenerInterface)
        call j_waypointEventListenerInterface%jm_onWaypointEvent_1(RTSLayerEvent_jcast(j_eventObject))
  end subroutine
end module WaypointEventHandler_m

function WaypointEventHandler_jnew_0_jext() result(this)
  use WaypointEventHandler_m, only: JObject, WaypointEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WaypointEventHandler_jnew_0()
end function

