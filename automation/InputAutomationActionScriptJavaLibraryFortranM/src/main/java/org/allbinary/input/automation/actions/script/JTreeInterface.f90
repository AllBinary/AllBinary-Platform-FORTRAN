! Generated Code Do Not Modify
! package org.allbinary.input.automation.actions.script
module JTreeInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: JTreeInterface
  contains
    procedure :: jm_updateJTree_0 => JTreeInterface_jm_updateJTree_0
    procedure :: jm_getActionScriptJTree_0 => JTreeInterface_jm_getActionScriptJTree_0
  end type


contains

  function JTreeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JTreeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JTreeInterface)
      jresult => object
    end select
  end function

  function JTreeInterface_jnew_0() result(this)
    class(JTreeInterface), pointer :: this
    allocate(this)
    this%jclass = 'JTreeInterface'
  end function

  recursive subroutine JTreeInterface_jm_updateJTree_0(this)
    class(JTreeInterface), target :: this
    error stop 'AbstractMethodError: JTreeInterface.updateJTree'
  end subroutine

  recursive function JTreeInterface_jm_getActionScriptJTree_0(this) result(jresult)
    class(JTreeInterface), target :: this
    class(JTree), pointer :: jresult
    error stop 'AbstractMethodError: JTreeInterface.getActionScriptJTree'
  end function
end module JTreeInterface_m

