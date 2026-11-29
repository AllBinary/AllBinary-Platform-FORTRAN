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
! package org.allbinary.game.layer.capital.event
module CapitalEventHandler_m
  use JR_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use BasicEventHandler_m
  use CapitalEventListenerInterface_m
  use CapitalEvent_m
  implicit none

  type, extends(BasicEventHandler) :: CapitalEventHandler
  contains
    procedure :: jm_process_2 => CapitalEventHandler_jm_process_2
  end type


contains

  function CapitalEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapitalEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapitalEventHandler)
      jresult => object
    end select
  end function

  recursive function CapitalEventHandler_jnew_0() result(this)
    class(CapitalEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'CapitalEventHandler'
        continue
  end function

  recursive subroutine CapitalEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(CapitalEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(CapitalEventListenerInterface), pointer :: j_capitalEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_capitalEventListenerInterface => CapitalEventListenerInterface_jcast(j_eventListenerInterface)
        call j_capitalEventListenerInterface%jm_onCapitalChangeEvent_1(CapitalEvent_jcast(j_eventObject))
  end subroutine
end module CapitalEventHandler_m

function CapitalEventHandler_jnew_0_jext() result(this)
  use CapitalEventHandler_m, only: JObject, CapitalEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CapitalEventHandler_jnew_0()
end function

