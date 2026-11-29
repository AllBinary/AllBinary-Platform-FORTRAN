! Generated Code Do Not Modify
! package org.platform.graphics
module OpenGLImageUtil_m
  use JR_m
  use OpenGLImageUtilBase_m
  implicit none

  type, extends(OpenGLImageUtilBase) :: OpenGLImageUtil
  end type

  class(OpenGLImageUtil), pointer, save :: OpenGLImageUtil_jcell_instance => null()
  logical, save :: OpenGLImageUtil_jset_instance = .false.

contains

  function OpenGLImageUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLImageUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLImageUtil)
      jresult => object
    end select
  end function

  function OpenGLImageUtil_jstatic_instance() result(jresult)
    class(OpenGLImageUtil), pointer :: jresult
    if (.not. OpenGLImageUtil_jset_instance) then
      OpenGLImageUtil_jset_instance = .true.
      OpenGLImageUtil_jcell_instance => OpenGLImageUtil_jnew_0()
    end if
    jresult => OpenGLImageUtil_jcell_instance
  end function

  subroutine OpenGLImageUtil_jsetstatic_instance(jvalue)
    class(OpenGLImageUtil), target, optional :: jvalue
    OpenGLImageUtil_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLImageUtil_jcell_instance => jvalue
    else
      OpenGLImageUtil_jcell_instance => null()
    end if
  end subroutine

  function OpenGLImageUtil_jnew_0() result(this)
    class(OpenGLImageUtil), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLImageUtil'
  end function

  recursive function OpenGLImageUtil_jm_getInstance_0() result(jresult)
    class(OpenGLImageUtil), pointer :: jresult
        jresult => OpenGLImageUtil_jstatic_instance()
        return
  end function
end module OpenGLImageUtil_m

function OpenGLImageUtil_jnew_0_jext() result(this)
  use OpenGLImageUtil_m, only: JObject, OpenGLImageUtil_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OpenGLImageUtil_jnew_0()
end function

