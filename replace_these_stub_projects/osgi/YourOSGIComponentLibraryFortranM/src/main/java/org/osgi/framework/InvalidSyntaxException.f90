! Generated Code Do Not Modify
! package org.osgi.framework
module InvalidSyntaxException_m
  use JR_m
  implicit none

  type, extends(JObject) :: InvalidSyntaxException
  end type


contains

  function InvalidSyntaxException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InvalidSyntaxException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InvalidSyntaxException)
      jresult => object
    end select
  end function

  function InvalidSyntaxException_jnew_0() result(this)
    class(InvalidSyntaxException), pointer :: this
    allocate(this)
    this%jclass = 'InvalidSyntaxException'
  end function
end module InvalidSyntaxException_m

function InvalidSyntaxException_jnew_0_jext() result(this)
  use InvalidSyntaxException_m, only: JObject, InvalidSyntaxException_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InvalidSyntaxException_jnew_0()
end function

