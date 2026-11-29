! Generated Code Do Not Modify
! package org.platform.opengl
module OpenGLGLU_m
  use JR_m
  use GL10_m
  implicit none

  type, extends(JObject) :: OpenGLGLU
  contains
    procedure :: jm_gluLookAt_10 => OpenGLGLU_jm_gluLookAt_10
    procedure :: jm_gluProject_12 => OpenGLGLU_jm_gluProject_12
    procedure :: jm_gluUnProject_12 => OpenGLGLU_jm_gluUnProject_12
    procedure :: jm_glFrustumf_7 => OpenGLGLU_jm_glFrustumf_7
  end type

  class(OpenGLGLU), pointer, save :: OpenGLGLU_jcell_instance => null()
  logical, save :: OpenGLGLU_jset_instance = .false.

contains

  function OpenGLGLU_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLGLU), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLGLU)
      jresult => object
    end select
  end function

  function OpenGLGLU_jstatic_instance() result(jresult)
    class(OpenGLGLU), pointer :: jresult
    if (.not. OpenGLGLU_jset_instance) then
      OpenGLGLU_jset_instance = .true.
      OpenGLGLU_jcell_instance => OpenGLGLU_jnew_0()
    end if
    jresult => OpenGLGLU_jcell_instance
  end function

  subroutine OpenGLGLU_jsetstatic_instance(jvalue)
    class(OpenGLGLU), target, optional :: jvalue
    OpenGLGLU_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLGLU_jcell_instance => jvalue
    else
      OpenGLGLU_jcell_instance => null()
    end if
  end subroutine

  function OpenGLGLU_jnew_0() result(this)
    class(OpenGLGLU), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLGLU'
  end function

  recursive function OpenGLGLU_jm_getInstance_0() result(jresult)
    class(OpenGLGLU), pointer :: jresult
        jresult => OpenGLGLU_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLGLU_jm_gluLookAt_10(this, j_gl, j_eyeX, j_eyeY, j_eyeZ, j_centerX, j_centerY, j_centerZ, j_upX, j_upY, j_upZ)
    class(OpenGLGLU), target :: this
    class(GL10), target, optional :: j_gl
    real(4), value :: j_eyeX
    real(4), value :: j_eyeY
    real(4), value :: j_eyeZ
    real(4), value :: j_centerX
    real(4), value :: j_centerY
    real(4), value :: j_centerZ
    real(4), value :: j_upX
    real(4), value :: j_upY
    real(4), value :: j_upZ
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function OpenGLGLU_jm_gluProject_12(this, j_gl, j_objX, j_objY, j_objZ, j_model, j_modelOffset, j_project, j_projectOffset, j_view, j_viewOffset, j_win, j_winOffset) result(jresult)
    class(OpenGLGLU), target :: this
    class(GL10), target, optional :: j_gl
    real(4), value :: j_objX
    real(4), value :: j_objY
    real(4), value :: j_objZ
    real(4) :: j_model(:)
    integer(4), value :: j_modelOffset
    real(4) :: j_project(:)
    integer(4), value :: j_projectOffset
    integer(4) :: j_view(:)
    integer(4), value :: j_viewOffset
    real(4) :: j_win(:)
    integer(4), value :: j_winOffset
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLGLU_jm_gluUnProject_12(this, j_gl, j_winX, j_winY, j_winZ, j_model, j_modelOffset, j_project, j_projectOffset, j_view, j_viewOffset, j_obj, j_objOffset) result(jresult)
    class(OpenGLGLU), target :: this
    class(GL10), target, optional :: j_gl
    real(4), value :: j_winX
    real(4), value :: j_winY
    real(4), value :: j_winZ
    real(4) :: j_model(:)
    integer(4), value :: j_modelOffset
    real(4) :: j_project(:)
    integer(4), value :: j_projectOffset
    integer(4) :: j_view(:)
    integer(4), value :: j_viewOffset
    real(4) :: j_obj(:)
    integer(4), value :: j_objOffset
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine OpenGLGLU_jm_glFrustumf_7(this, j_gl, j_lt, j_rt, j_btm, j_top, j_zNear, j_zFar)
    class(OpenGLGLU), target :: this
    class(GL10), target, optional :: j_gl
    real(4), value :: j_lt
    real(4), value :: j_rt
    real(4), value :: j_btm
    real(4), value :: j_top
    real(4), value :: j_zNear
    real(4), value :: j_zFar
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module OpenGLGLU_m

