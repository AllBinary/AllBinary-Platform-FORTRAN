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
! package org.allbinary.game.layer.building.event
module BuildingEventListenerInterface_m
  use JR_m
  use RTSLayerEvent_m
  use EventListenerInterface_m
  implicit none

  type, extends(EventListenerInterface) :: BuildingEventListenerInterface
  contains
    procedure :: jm_onBuildingEvent_1 => BuildingEventListenerInterface_jm_onBuildingEvent_1
  end type


contains

  function BuildingEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingEventListenerInterface)
      jresult => object
    end select
  end function

  function BuildingEventListenerInterface_jnew_0() result(this)
    class(BuildingEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'BuildingEventListenerInterface'
  end function

  recursive subroutine BuildingEventListenerInterface_jm_onBuildingEvent_1(this, j_event)
    class(BuildingEventListenerInterface), target :: this
    class(RTSLayerEvent), target, optional :: j_event
    error stop 'AbstractMethodError: BuildingEventListenerInterface.onBuildingEvent'
  end subroutine
end module BuildingEventListenerInterface_m

