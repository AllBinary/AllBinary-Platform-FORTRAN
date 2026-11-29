! Generated Code Do Not Modify
! package org.allbinary.graphics.opengles
module EnableFacesShaderOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: EnableFacesShaderOpenGLProcessor
  contains
    procedure :: jm_process_2 => EnableFacesShaderOpenGLProcessor_jm_process_2
  end type

  class(EnableFacesShaderOpenGLProcessor), pointer, save :: EnableFacesShaderOpenGLProcessor_jcell_instance => null()
  logical, save :: EnableFacesShaderOpenGLProcessor_jset_instance = .false.

contains

  function EnableFacesShaderOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EnableFacesShaderOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EnableFacesShaderOpenGLProcessor)
      jresult => object
    end select
  end function

  function EnableFacesShaderOpenGLProcessor_jstatic_instance() result(jresult)
    class(EnableFacesShaderOpenGLProcessor), pointer :: jresult
    if (.not. EnableFacesShaderOpenGLProcessor_jset_instance) then
      EnableFacesShaderOpenGLProcessor_jset_instance = .true.
      EnableFacesShaderOpenGLProcessor_jcell_instance => EnableFacesShaderOpenGLProcessor_jnew_0()
    end if
    jresult => EnableFacesShaderOpenGLProcessor_jcell_instance
  end function

  subroutine EnableFacesShaderOpenGLProcessor_jsetstatic_instance(jvalue)
    class(EnableFacesShaderOpenGLProcessor), target, optional :: jvalue
    EnableFacesShaderOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      EnableFacesShaderOpenGLProcessor_jcell_instance => jvalue
    else
      EnableFacesShaderOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function EnableFacesShaderOpenGLProcessor_jnew_0() result(this)
    class(EnableFacesShaderOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'EnableFacesShaderOpenGLProcessor'
        continue
  end function

  recursive function EnableFacesShaderOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(EnableFacesShaderOpenGLProcessor), pointer :: jresult
        jresult => EnableFacesShaderOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine EnableFacesShaderOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(EnableFacesShaderOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
    continue
  end subroutine
end module EnableFacesShaderOpenGLProcessor_m

function EnableFacesShaderOpenGLProcessor_jnew_0_jext() result(this)
  use EnableFacesShaderOpenGLProcessor_m, only: JObject, EnableFacesShaderOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => EnableFacesShaderOpenGLProcessor_jnew_0()
end function

