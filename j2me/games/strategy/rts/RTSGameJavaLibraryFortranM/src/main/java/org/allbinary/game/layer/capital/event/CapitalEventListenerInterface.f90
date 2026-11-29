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
module CapitalEventListenerInterface_m
  use JR_m
  use EventListenerInterface_m
  use CapitalEvent_m
  implicit none

  type, extends(EventListenerInterface) :: CapitalEventListenerInterface
  contains
    procedure :: jm_onCapitalChangeEvent_1 => CapitalEventListenerInterface_jm_onCapitalChangeEvent_1
  end type


contains

  function CapitalEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapitalEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapitalEventListenerInterface)
      jresult => object
    end select
  end function

  function CapitalEventListenerInterface_jnew_0() result(this)
    class(CapitalEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'CapitalEventListenerInterface'
  end function

  recursive subroutine CapitalEventListenerInterface_jm_onCapitalChangeEvent_1(this, j_event)
    class(CapitalEventListenerInterface), target :: this
    class(CapitalEvent), target, optional :: j_event
    error stop 'AbstractMethodError: CapitalEventListenerInterface.onCapitalChangeEvent'
  end subroutine
end module CapitalEventListenerInterface_m

