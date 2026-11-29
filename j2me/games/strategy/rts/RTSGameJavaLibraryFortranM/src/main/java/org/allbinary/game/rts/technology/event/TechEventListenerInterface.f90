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
module TechEventListenerInterface_m
  use JR_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  implicit none

  type, extends(EventListenerInterface) :: TechEventListenerInterface
  contains
    procedure :: jm_onTechEvent_1 => TechEventListenerInterface_jm_onTechEvent_1
  end type


contains

  function TechEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TechEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TechEventListenerInterface)
      jresult => object
    end select
  end function

  function TechEventListenerInterface_jnew_0() result(this)
    class(TechEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'TechEventListenerInterface'
  end function

  recursive subroutine TechEventListenerInterface_jm_onTechEvent_1(this, j_event)
    class(TechEventListenerInterface), target :: this
    class(AllBinaryEventObject), target, optional :: j_event
    error stop 'AbstractMethodError: TechEventListenerInterface.onTechEvent'
  end subroutine
end module TechEventListenerInterface_m

