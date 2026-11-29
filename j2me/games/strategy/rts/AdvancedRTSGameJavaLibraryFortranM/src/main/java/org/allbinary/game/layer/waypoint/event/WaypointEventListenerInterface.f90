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
module WaypointEventListenerInterface_m
  use JR_m
  use RTSLayerEvent_m
  use EventListenerInterface_m
  implicit none

  type, extends(EventListenerInterface) :: WaypointEventListenerInterface
  contains
    procedure :: jm_onWaypointEvent_1 => WaypointEventListenerInterface_jm_onWaypointEvent_1
  end type


contains

  function WaypointEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointEventListenerInterface)
      jresult => object
    end select
  end function

  function WaypointEventListenerInterface_jnew_0() result(this)
    class(WaypointEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'WaypointEventListenerInterface'
  end function

  recursive subroutine WaypointEventListenerInterface_jm_onWaypointEvent_1(this, j_event)
    class(WaypointEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    error stop 'AbstractMethodError: WaypointEventListenerInterface.onWaypointEvent'
  end subroutine
end module WaypointEventListenerInterface_m

