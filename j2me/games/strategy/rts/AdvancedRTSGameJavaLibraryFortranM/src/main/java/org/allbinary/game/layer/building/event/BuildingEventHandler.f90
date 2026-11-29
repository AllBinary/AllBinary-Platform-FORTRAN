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
! package org.allbinary.game.layer.building.event
module BuildingEventHandler_m
  use JR_m
  use RTSLayerEvent_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use BuildingEventListenerInterface_m
  implicit none

  type, extends(BasicEventHandler) :: BuildingEventHandler
  contains
    procedure :: jm_process_2 => BuildingEventHandler_jm_process_2
  end type

  class(BuildingEventHandler), pointer, save :: BuildingEventHandler_jcell_eventHandler => null()
  logical, save :: BuildingEventHandler_jset_eventHandler = .false.

contains

  function BuildingEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingEventHandler)
      jresult => object
    end select
  end function

  function BuildingEventHandler_jstatic_eventHandler() result(jresult)
    class(BuildingEventHandler), pointer :: jresult
    if (.not. BuildingEventHandler_jset_eventHandler) then
      BuildingEventHandler_jset_eventHandler = .true.
      BuildingEventHandler_jcell_eventHandler => BuildingEventHandler_jnew_0()
    end if
    jresult => BuildingEventHandler_jcell_eventHandler
  end function

  subroutine BuildingEventHandler_jsetstatic_eventHandler(jvalue)
    class(BuildingEventHandler), target, optional :: jvalue
    BuildingEventHandler_jset_eventHandler = .true.
    if (present(jvalue)) then
      BuildingEventHandler_jcell_eventHandler => jvalue
    else
      BuildingEventHandler_jcell_eventHandler => null()
    end if
  end subroutine

  recursive function BuildingEventHandler_jnew_0() result(this)
    class(BuildingEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'BuildingEventHandler'
        continue
  end function

  recursive function BuildingEventHandler_jm_getInstance_0() result(jresult)
    class(BuildingEventHandler), pointer :: jresult
        jresult => BuildingEventHandler_jstatic_eventHandler()
        return
  end function

  recursive subroutine BuildingEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(BuildingEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(BuildingEventListenerInterface), pointer :: j_buildingEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buildingEventListenerInterface => BuildingEventListenerInterface_jcast(j_eventListenerInterface)
        call j_buildingEventListenerInterface%jm_onBuildingEvent_1(RTSLayerEvent_jcast(j_eventObject))
  end subroutine
end module BuildingEventHandler_m

function BuildingEventHandler_jnew_0_jext() result(this)
  use BuildingEventHandler_m, only: JObject, BuildingEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BuildingEventHandler_jnew_0()
end function

