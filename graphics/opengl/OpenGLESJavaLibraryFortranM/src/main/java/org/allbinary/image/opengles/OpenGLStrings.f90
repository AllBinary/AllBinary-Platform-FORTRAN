! Generated Code Do Not Modify
! package org.allbinary.image.opengles
module OpenGLStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: OpenGLStrings
    character(len=:), allocatable :: f_GL_ERROR_LABEL
    character(len=:), allocatable :: f_SET
  end type

  class(OpenGLStrings), pointer, save :: OpenGLStrings_jcell_instance => null()
  logical, save :: OpenGLStrings_jset_instance = .false.

contains

  function OpenGLStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLStrings)
      jresult => object
    end select
  end function

  function OpenGLStrings_jstatic_instance() result(jresult)
    class(OpenGLStrings), pointer :: jresult
    if (.not. OpenGLStrings_jset_instance) then
      OpenGLStrings_jset_instance = .true.
      OpenGLStrings_jcell_instance => OpenGLStrings_jnew_0()
    end if
    jresult => OpenGLStrings_jcell_instance
  end function

  subroutine OpenGLStrings_jsetstatic_instance(jvalue)
    class(OpenGLStrings), target, optional :: jvalue
    OpenGLStrings_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLStrings_jcell_instance => jvalue
    else
      OpenGLStrings_jcell_instance => null()
    end if
  end subroutine

  function OpenGLStrings_jnew_0() result(this)
    class(OpenGLStrings), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLStrings'
    this%f_GL_ERROR_LABEL = ''
    this%f_SET = ''
    this%f_GL_ERROR_LABEL = 'GLError: '
    this%f_SET = 'set(GL10)'
  end function

  recursive function OpenGLStrings_jm_getInstance_0() result(jresult)
    class(OpenGLStrings), pointer :: jresult
        jresult => OpenGLStrings_jstatic_instance()
        return
  end function
end module OpenGLStrings_m

