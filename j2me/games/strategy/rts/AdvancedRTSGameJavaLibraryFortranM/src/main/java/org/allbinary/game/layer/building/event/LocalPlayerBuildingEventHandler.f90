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
module LocalPlayerBuildingEventHandler_m
  use JR_m
  use RTSLayerEvent_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use BuildingEventListenerInterface_m
  implicit none

  type, extends(BasicEventHandler) :: LocalPlayerBuildingEventHandler
  contains
    procedure :: jm_process_2 => LocalPlayerBuildingEventHandler_jm_process_2
  end type

  class(LocalPlayerBuildingEventHandler), pointer, save :: LocalPlayerBuildingEventHandler_jcell_eventHandler => null()
  logical, save :: LocalPlayerBuildingEventHandler_jset_eventHandler = .false.

contains

  function LocalPlayerBuildingEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LocalPlayerBuildingEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LocalPlayerBuildingEventHandler)
      jresult => object
    end select
  end function

  function LocalPlayerBuildingEventHandler_jstatic_eventHandler() result(jresult)
    class(LocalPlayerBuildingEventHandler), pointer :: jresult
    if (.not. LocalPlayerBuildingEventHandler_jset_eventHandler) then
      LocalPlayerBuildingEventHandler_jset_eventHandler = .true.
      LocalPlayerBuildingEventHandler_jcell_eventHandler => LocalPlayerBuildingEventHandler_jnew_0()
    end if
    jresult => LocalPlayerBuildingEventHandler_jcell_eventHandler
  end function

  subroutine LocalPlayerBuildingEventHandler_jsetstatic_eventHandler(jvalue)
    class(LocalPlayerBuildingEventHandler), target, optional :: jvalue
    LocalPlayerBuildingEventHandler_jset_eventHandler = .true.
    if (present(jvalue)) then
      LocalPlayerBuildingEventHandler_jcell_eventHandler => jvalue
    else
      LocalPlayerBuildingEventHandler_jcell_eventHandler => null()
    end if
  end subroutine

  recursive function LocalPlayerBuildingEventHandler_jnew_0() result(this)
    class(LocalPlayerBuildingEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'LocalPlayerBuildingEventHandler'
        continue
  end function

  recursive function LocalPlayerBuildingEventHandler_jm_getInstance_0() result(jresult)
    class(LocalPlayerBuildingEventHandler), pointer :: jresult
        jresult => LocalPlayerBuildingEventHandler_jstatic_eventHandler()
        return
  end function

  recursive subroutine LocalPlayerBuildingEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(LocalPlayerBuildingEventHandler), target :: this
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
end module LocalPlayerBuildingEventHandler_m

function LocalPlayerBuildingEventHandler_jnew_0_jext() result(this)
  use LocalPlayerBuildingEventHandler_m, only: JObject, LocalPlayerBuildingEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LocalPlayerBuildingEventHandler_jnew_0()
end function

