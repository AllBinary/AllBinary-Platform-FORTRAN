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
! package org.allbinary.game.rts.technology.event
module TechEventHandler_m
  use JR_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use TechEventListenerInterface_m
  implicit none

  type, extends(BasicEventHandler) :: TechEventHandler
  contains
    procedure :: jm_process_2 => TechEventHandler_jm_process_2
  end type

  class(TechEventHandler), pointer, save :: TechEventHandler_jcell_eventHandler => null()
  logical, save :: TechEventHandler_jset_eventHandler = .false.

contains

  function TechEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TechEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TechEventHandler)
      jresult => object
    end select
  end function

  function TechEventHandler_jstatic_eventHandler() result(jresult)
    class(TechEventHandler), pointer :: jresult
    if (.not. TechEventHandler_jset_eventHandler) then
      TechEventHandler_jset_eventHandler = .true.
      TechEventHandler_jcell_eventHandler => TechEventHandler_jnew_0()
    end if
    jresult => TechEventHandler_jcell_eventHandler
  end function

  subroutine TechEventHandler_jsetstatic_eventHandler(jvalue)
    class(TechEventHandler), target, optional :: jvalue
    TechEventHandler_jset_eventHandler = .true.
    if (present(jvalue)) then
      TechEventHandler_jcell_eventHandler => jvalue
    else
      TechEventHandler_jcell_eventHandler => null()
    end if
  end subroutine

  recursive function TechEventHandler_jnew_0() result(this)
    class(TechEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'TechEventHandler'
        continue
  end function

  recursive function TechEventHandler_jm_getInstance_0() result(jresult)
    class(TechEventHandler), pointer :: jresult
        jresult => TechEventHandler_jstatic_eventHandler()
        return
  end function

  recursive subroutine TechEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(TechEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(TechEventListenerInterface), pointer :: j_techEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_techEventListenerInterface => TechEventListenerInterface_jcast(j_eventListenerInterface)
        call j_techEventListenerInterface%jm_onTechEvent_1(j_eventObject)
  end subroutine
end module TechEventHandler_m

function TechEventHandler_jnew_0_jext() result(this)
  use TechEventHandler_m, only: JObject, TechEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TechEventHandler_jnew_0()
end function

