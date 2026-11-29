!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module MouseActionScriptInputInterface_m
  use JR_m
  use ProfileActionScriptInputInterface_m
  use Point_m
  implicit none

  type, extends(ProfileActionScriptInputInterface) :: MouseActionScriptInputInterface
  contains
    procedure :: jm_setPoint_1 => MouseActionScriptInputInterface_jm_setPoint_1
    procedure :: jm_getPoint_0 => MouseActionScriptInputInterface_jm_getPoint_0
    procedure :: jm_getButtonClicks_0 => MouseActionScriptInputInterface_jm_getButtonClicks_0
    procedure :: jm_setButtonClicks_1 => MouseActionScriptInputInterface_jm_setButtonClicks_1
    procedure :: jm_log_0 => MouseActionScriptInputInterface_jm_log_0
  end type


contains

  function MouseActionScriptInputInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseActionScriptInputInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseActionScriptInputInterface)
      jresult => object
    end select
  end function

  function MouseActionScriptInputInterface_jnew_0() result(this)
    class(MouseActionScriptInputInterface), pointer :: this
    allocate(this)
    this%jclass = 'MouseActionScriptInputInterface'
  end function

  recursive subroutine MouseActionScriptInputInterface_jm_setPoint_1(this, j_point)
    class(MouseActionScriptInputInterface), target :: this
    class(Point), target, optional :: j_point
    error stop 'AbstractMethodError: MouseActionScriptInputInterface.setPoint'
  end subroutine

  recursive function MouseActionScriptInputInterface_jm_getPoint_0(this) result(jresult)
    class(MouseActionScriptInputInterface), target :: this
    class(Point), pointer :: jresult
    error stop 'AbstractMethodError: MouseActionScriptInputInterface.getPoint'
  end function

  recursive function MouseActionScriptInputInterface_jm_getButtonClicks_0(this) result(jresult)
    class(MouseActionScriptInputInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MouseActionScriptInputInterface.getButtonClicks'
  end function

  recursive subroutine MouseActionScriptInputInterface_jm_setButtonClicks_1(this, j_buttons)
    class(MouseActionScriptInputInterface), target :: this
    integer(4), value :: j_buttons
    error stop 'AbstractMethodError: MouseActionScriptInputInterface.setButtonClicks'
  end subroutine

  recursive subroutine MouseActionScriptInputInterface_jm_log_0(this)
    class(MouseActionScriptInputInterface), target :: this
    error stop 'AbstractMethodError: MouseActionScriptInputInterface.log'
  end subroutine
end module MouseActionScriptInputInterface_m

