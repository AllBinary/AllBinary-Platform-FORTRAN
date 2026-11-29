! Generated Code Do Not Modify
! package org.platform.opengl
module OpenGLTextureFactory_m
  use JR_m
  use GL10_m
  use Image_m
  use PlatformTextureBaseFactory_m
  use OpenGLGLUUtils_m
  implicit none

  type, extends(PlatformTextureBaseFactory) :: OpenGLTextureFactory
    class(OpenGLGLUUtils), pointer :: f_gluUtils => null()
  contains
    procedure :: jm_load_6 => OpenGLTextureFactory_jm_load_6
  end type

  class(OpenGLTextureFactory), pointer, save :: OpenGLTextureFactory_jcell_instance => null()
  logical, save :: OpenGLTextureFactory_jset_instance = .false.

contains

  function OpenGLTextureFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLTextureFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLTextureFactory)
      jresult => object
    end select
  end function

  function OpenGLTextureFactory_jstatic_instance() result(jresult)
    class(OpenGLTextureFactory), pointer :: jresult
    if (.not. OpenGLTextureFactory_jset_instance) then
      OpenGLTextureFactory_jset_instance = .true.
      OpenGLTextureFactory_jcell_instance => OpenGLTextureFactory_jnew_0()
    end if
    jresult => OpenGLTextureFactory_jcell_instance
  end function

  subroutine OpenGLTextureFactory_jsetstatic_instance(jvalue)
    class(OpenGLTextureFactory), target, optional :: jvalue
    OpenGLTextureFactory_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLTextureFactory_jcell_instance => jvalue
    else
      OpenGLTextureFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function OpenGLTextureFactory_jnew_0() result(this)
    class(OpenGLTextureFactory), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLTextureFactory'
    this%f_gluUtils => OpenGLGLUUtils_jm_getInstance_0()
        continue
  end function

  recursive function OpenGLTextureFactory_jm_getInstance_0() result(jresult)
    class(OpenGLTextureFactory), pointer :: jresult
        jresult => OpenGLTextureFactory_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLTextureFactory_jm_load_6(this, j_gl, j_target, j_level, j_image, j_border, j_flip)
    class(OpenGLTextureFactory), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_target
    integer(4), value :: j_level
    class(Image), target, optional :: j_image
    integer(4), value :: j_border
    logical, value :: j_flip
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module OpenGLTextureFactory_m

function OpenGLTextureFactory_jnew_0_jext() result(this)
  use OpenGLTextureFactory_m, only: JObject, OpenGLTextureFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OpenGLTextureFactory_jnew_0()
end function

