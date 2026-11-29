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
! package org.allbinary.game.layer.waypoint.event
module WaypointEventHandlerFactory_m
  use JR_m
  use Group_m
  use WaypointEventHandler_m
  implicit none

  type, extends(JObject) :: WaypointEventHandlerFactory
  end type

  type(JRef), allocatable, save :: WaypointEventHandlerFactory_jcell_eventHandlerArray(:)
  logical, save :: WaypointEventHandlerFactory_jset_eventHandlerArray = .false.

contains

  function WaypointEventHandlerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointEventHandlerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointEventHandlerFactory)
      jresult => object
    end select
  end function

  function WaypointEventHandlerFactory_jstatic_eventHandlerArray() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. WaypointEventHandlerFactory_jset_eventHandlerArray) then
      WaypointEventHandlerFactory_jset_eventHandlerArray = .true.
      WaypointEventHandlerFactory_jcell_eventHandlerArray = [JRef :: JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0()), JRef(WaypointEventHandler_jnew_0())]
    end if
    jresult = WaypointEventHandlerFactory_jcell_eventHandlerArray
  end function

  subroutine WaypointEventHandlerFactory_jsetstatic_eventHandlerArray(jvalue)
    type(JRef) :: jvalue(:)
    WaypointEventHandlerFactory_jset_eventHandlerArray = .true.
    WaypointEventHandlerFactory_jcell_eventHandlerArray = jvalue
  end subroutine

  function WaypointEventHandlerFactory_jnew_0() result(this)
    class(WaypointEventHandlerFactory), pointer :: this
    allocate(this)
    this%jclass = 'WaypointEventHandlerFactory'
  end function

  recursive function WaypointEventHandlerFactory_jm_getInstance_1(j_groupInterface) result(jresult)
    class(Group), target, optional :: j_groupInterface
    class(WaypointEventHandler), pointer :: jresult
    integer(4) :: j_groupId
        j_groupId = j_groupInterface%jm_getGroupId_0()
        associate (jstaticref1 => WaypointEventHandlerFactory_jstatic_eventHandlerArray())
        jresult => WaypointEventHandler_jcast(jstaticref1((j_groupId) + 1)%v)
        end associate
        return
  end function

  recursive subroutine WaypointEventHandlerFactory_jm_removeAll_0()
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (size(WaypointEventHandlerFactory_jstatic_eventHandlerArray(), 1) - 1)
        do while ((j_index >= 0))
            associate (jstaticref2 => WaypointEventHandler_jcast(WaypointEventHandlerFactory_jstatic_eventHandlerArray()((j_index) + 1)%v))
            call jstaticref2%jm_removeAllListeners_0()
            end associate
            j_index = j_index - 1
        end do
  end subroutine
end module WaypointEventHandlerFactory_m

