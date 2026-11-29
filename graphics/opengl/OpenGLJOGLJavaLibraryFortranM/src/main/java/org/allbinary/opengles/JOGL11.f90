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
! package org.allbinary.opengles
module JOGL11_m
  use JR_m
  use GL_m
  use GL2_m
  use Buffer_m
  use FloatBuffer_m
  use IntBuffer_m
  use GL11_m
  use JOGL10_m
  implicit none

  type, extends(JOGL10) :: JOGL11
    class(GL2), pointer :: f_gl11 => null()
  contains
    procedure :: jm_glBindBuffer_2 => JOGL11_jm_glBindBuffer_2
    procedure :: jm_glBufferData_4 => JOGL11_jm_glBufferData_4
    procedure :: jm_glBufferSubData_4 => JOGL11_jm_glBufferSubData_4
    procedure :: jm_glClipPlanef_3 => JOGL11_jm_glClipPlanef_3
    procedure :: jm_glClipPlanef_2 => JOGL11_jm_glClipPlanef_2
    procedure :: jm_glColor4ub_4 => JOGL11_jm_glColor4ub_4
    procedure :: jm_glColorPointer_4 => JOGL11_jm_glColorPointer_4
    procedure :: jm_glDeleteBuffers_3 => JOGL11_jm_glDeleteBuffers_3
    procedure :: jm_glDeleteBuffers_2 => JOGL11_jm_glDeleteBuffers_2
    procedure :: jm_glDrawElements_4 => JOGL11_jm_glDrawElements_4
    procedure :: jm_glGenBuffers_3 => JOGL11_jm_glGenBuffers_3
    procedure :: jm_glGenBuffers_2 => JOGL11_jm_glGenBuffers_2
    procedure :: jm_glGetBufferParameteriv_4 => JOGL11_jm_glGetBufferParameteriv_4
    procedure :: jm_glGetBufferParameteriv_3 => JOGL11_jm_glGetBufferParameteriv_3
    procedure :: jm_glGetClipPlanef_3 => JOGL11_jm_glGetClipPlanef_3
    procedure :: jm_glGetClipPlanef_2 => JOGL11_jm_glGetClipPlanef_2
    procedure :: jm_glGetFloatv_3 => JOGL11_jm_glGetFloatv_3
    procedure :: jm_glGetFloatv_2 => JOGL11_jm_glGetFloatv_2
    procedure :: jm_glGetLightfv_4 => JOGL11_jm_glGetLightfv_4
    procedure :: jm_glGetLightfv_3 => JOGL11_jm_glGetLightfv_3
    procedure :: jm_glGetMaterialfv_4 => JOGL11_jm_glGetMaterialfv_4
    procedure :: jm_glGetMaterialfv_3 => JOGL11_jm_glGetMaterialfv_3
    procedure :: jm_glGetTexEnviv_4 => JOGL11_jm_glGetTexEnviv_4
    procedure :: jm_glGetTexEnviv_3 => JOGL11_jm_glGetTexEnviv_3
    procedure :: jm_glGetTexParameterfv_4 => JOGL11_jm_glGetTexParameterfv_4
    procedure :: jm_glGetTexParameterfv_3 => JOGL11_jm_glGetTexParameterfv_3
    procedure :: jm_glGetTexParameteriv_4 => JOGL11_jm_glGetTexParameteriv_4
    procedure :: jm_glGetTexParameteriv_3 => JOGL11_jm_glGetTexParameteriv_3
    procedure :: jm_glIsBuffer_1 => JOGL11_jm_glIsBuffer_1
    procedure :: jm_glIsEnabled_1 => JOGL11_jm_glIsEnabled_1
    procedure :: jm_glIsTexture_1 => JOGL11_jm_glIsTexture_1
    procedure :: jm_glNormalPointer_3 => JOGL11_jm_glNormalPointer_3
    procedure :: jm_glPointParameterf_2 => JOGL11_jm_glPointParameterf_2
    procedure :: jm_glPointParameterfv_3 => JOGL11_jm_glPointParameterfv_3
    procedure :: jm_glPointParameterfv_2 => JOGL11_jm_glPointParameterfv_2
    procedure :: jm_glTexCoordPointer_4 => JOGL11_jm_glTexCoordPointer_4
    procedure :: jm_glTexEnvi_3 => JOGL11_jm_glTexEnvi_3
    procedure :: jm_glTexEnviv_4 => JOGL11_jm_glTexEnviv_4
    procedure :: jm_glTexEnviv_3 => JOGL11_jm_glTexEnviv_3
    procedure :: jm_glTexParameterfv_4 => JOGL11_jm_glTexParameterfv_4
    procedure :: jm_glTexParameterfv_3 => JOGL11_jm_glTexParameterfv_3
    procedure :: jm_glTexParameteri_3 => JOGL11_jm_glTexParameteri_3
    procedure :: jm_glTexParameteriv_4 => JOGL11_jm_glTexParameteriv_4
    procedure :: jm_glTexParameteriv_3 => JOGL11_jm_glTexParameteriv_3
    procedure :: jm_glTexParameterxv_4 => JOGL11_jm_glTexParameterxv_4
    procedure :: jm_glVertexPointer_4 => JOGL11_jm_glVertexPointer_4
  end type

  ! JOGL11 used as a GL11
  type, extends(GL11) :: JOGL11_jas_GL11
    class(JOGL11), pointer :: jtarget => null()
  contains
    procedure :: jm_glBindBuffer_2 => JOGL11_jas_GL11_jm_glBindBuffer_2
    procedure :: jm_glBufferData_4 => JOGL11_jas_GL11_jm_glBufferData_4
    procedure :: jm_glBufferSubData_4 => JOGL11_jas_GL11_jm_glBufferSubData_4
    procedure :: jm_glClipPlanef_3 => JOGL11_jas_GL11_jm_glClipPlanef_3
    procedure :: jm_glClipPlanef_2 => JOGL11_jas_GL11_jm_glClipPlanef_2
    procedure :: jm_glColor4ub_4 => JOGL11_jas_GL11_jm_glColor4ub_4
    procedure :: jm_glColorPointer_4 => JOGL11_jas_GL11_jm_glColorPointer_4
    procedure :: jm_glDeleteBuffers_3 => JOGL11_jas_GL11_jm_glDeleteBuffers_3
    procedure :: jm_glDeleteBuffers_2 => JOGL11_jas_GL11_jm_glDeleteBuffers_2
    procedure :: jm_glDrawElements_4 => JOGL11_jas_GL11_jm_glDrawElements_4
    procedure :: jm_glGenBuffers_3 => JOGL11_jas_GL11_jm_glGenBuffers_3
    procedure :: jm_glGenBuffers_2 => JOGL11_jas_GL11_jm_glGenBuffers_2
    procedure :: jm_glGetBufferParameteriv_4 => JOGL11_jas_GL11_jm_glGetBufferParameteriv_4
    procedure :: jm_glGetBufferParameteriv_3 => JOGL11_jas_GL11_jm_glGetBufferParameteriv_3
    procedure :: jm_glGetClipPlanef_3 => JOGL11_jas_GL11_jm_glGetClipPlanef_3
    procedure :: jm_glGetClipPlanef_2 => JOGL11_jas_GL11_jm_glGetClipPlanef_2
    procedure :: jm_glGetFloatv_3 => JOGL11_jas_GL11_jm_glGetFloatv_3
    procedure :: jm_glGetFloatv_2 => JOGL11_jas_GL11_jm_glGetFloatv_2
    procedure :: jm_glGetLightfv_4 => JOGL11_jas_GL11_jm_glGetLightfv_4
    procedure :: jm_glGetLightfv_3 => JOGL11_jas_GL11_jm_glGetLightfv_3
    procedure :: jm_glGetMaterialfv_4 => JOGL11_jas_GL11_jm_glGetMaterialfv_4
    procedure :: jm_glGetMaterialfv_3 => JOGL11_jas_GL11_jm_glGetMaterialfv_3
    procedure :: jm_glGetTexEnviv_4 => JOGL11_jas_GL11_jm_glGetTexEnviv_4
    procedure :: jm_glGetTexEnviv_3 => JOGL11_jas_GL11_jm_glGetTexEnviv_3
    procedure :: jm_glGetTexParameterfv_4 => JOGL11_jas_GL11_jm_glGetTexParameterfv_4
    procedure :: jm_glGetTexParameterfv_3 => JOGL11_jas_GL11_jm_glGetTexParameterfv_3
    procedure :: jm_glGetTexParameteriv_4 => JOGL11_jas_GL11_jm_glGetTexParameteriv_4
    procedure :: jm_glGetTexParameteriv_3 => JOGL11_jas_GL11_jm_glGetTexParameteriv_3
    procedure :: jm_glIsBuffer_1 => JOGL11_jas_GL11_jm_glIsBuffer_1
    procedure :: jm_glIsEnabled_1 => JOGL11_jas_GL11_jm_glIsEnabled_1
    procedure :: jm_glIsTexture_1 => JOGL11_jas_GL11_jm_glIsTexture_1
    procedure :: jm_glNormalPointer_3 => JOGL11_jas_GL11_jm_glNormalPointer_3
    procedure :: jm_glPointParameterf_2 => JOGL11_jas_GL11_jm_glPointParameterf_2
    procedure :: jm_glPointParameterfv_3 => JOGL11_jas_GL11_jm_glPointParameterfv_3
    procedure :: jm_glPointParameterfv_2 => JOGL11_jas_GL11_jm_glPointParameterfv_2
    procedure :: jm_glTexCoordPointer_4 => JOGL11_jas_GL11_jm_glTexCoordPointer_4
    procedure :: jm_glTexEnvi_3 => JOGL11_jas_GL11_jm_glTexEnvi_3
    procedure :: jm_glTexEnviv_4 => JOGL11_jas_GL11_jm_glTexEnviv_4
    procedure :: jm_glTexEnviv_3 => JOGL11_jas_GL11_jm_glTexEnviv_3
    procedure :: jm_glTexParameterfv_4 => JOGL11_jas_GL11_jm_glTexParameterfv_4
    procedure :: jm_glTexParameterfv_3 => JOGL11_jas_GL11_jm_glTexParameterfv_3
    procedure :: jm_glTexParameteri_3 => JOGL11_jas_GL11_jm_glTexParameteri_3
    procedure :: jm_glTexParameteriv_4 => JOGL11_jas_GL11_jm_glTexParameteriv_4
    procedure :: jm_glTexParameteriv_3 => JOGL11_jas_GL11_jm_glTexParameteriv_3
    procedure :: jm_glVertexPointer_4 => JOGL11_jas_GL11_jm_glVertexPointer_4
  end type


contains

  function JOGL11_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JOGL11), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JOGL11)
      jresult => object
    class is (JOGL11_jas_GL11)
      jresult => object%jtarget
    end select
  end function

  function JOGL11_jas_GL11_jnew(object) result(jresult)
    class(JOGL11), target :: object
    class(JOGL11_jas_GL11), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'JOGL11'
    jresult%jtarget => object
  end function

  recursive subroutine JOGL11_jas_GL11_jm_glBindBuffer_2(this, j_target, j_buffer)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_buffer
    call this%jtarget%jm_glBindBuffer_2(j_target, j_buffer)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glBufferData_4(this, j_target, j_size, j_data, j_usage)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_size
    class(Buffer), target, optional :: j_data
    integer(4), value :: j_usage
    call this%jtarget%jm_glBufferData_4(j_target, j_size, j_data, j_usage)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glBufferSubData_4(this, j_target, j_offset, j_size, j_data)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_offset
    integer(4), value :: j_size
    class(Buffer), target, optional :: j_data
    call this%jtarget%jm_glBufferSubData_4(j_target, j_offset, j_size, j_data)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glClipPlanef_3(this, j_plane, j_equation, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_plane
    real(4) :: j_equation(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glClipPlanef_3(j_plane, j_equation, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glClipPlanef_2(this, j_plane, j_equation)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_plane
    class(FloatBuffer), target, optional :: j_equation
    call this%jtarget%jm_glClipPlanef_2(j_plane, j_equation)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glColor4ub_4(this, j_red, j_green, j_blue, j_alpha)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_red
    integer(4), value :: j_green
    integer(4), value :: j_blue
    integer(4), value :: j_alpha
    call this%jtarget%jm_glColor4ub_4(j_red, j_green, j_blue, j_alpha)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glColorPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    call this%jtarget%jm_glColorPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glDeleteBuffers_3(this, j_n, j_buffers, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_n
    integer(4) :: j_buffers(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glDeleteBuffers_3(j_n, j_buffers, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glDeleteBuffers_2(this, j_n, j_buffers)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_buffers
    call this%jtarget%jm_glDeleteBuffers_2(j_n, j_buffers)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glDrawElements_4(this, j_mode, j_count, j_type, j_indices)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_mode
    integer(4), value :: j_count
    integer(4), value :: j_type
    integer(4), value :: j_indices
    call this%jtarget%jm_glDrawElements_4(j_mode, j_count, j_type, j_indices)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGenBuffers_3(this, j_n, j_buffers, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_n
    integer(4) :: j_buffers(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGenBuffers_3(j_n, j_buffers, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGenBuffers_2(this, j_n, j_buffers)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_buffers
    call this%jtarget%jm_glGenBuffers_2(j_n, j_buffers)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetBufferParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetBufferParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetBufferParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetBufferParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetClipPlanef_3(this, j_pname, j_eqn, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_eqn(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetClipPlanef_3(j_pname, j_eqn, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetClipPlanef_2(this, j_pname, j_eqn)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_eqn
    call this%jtarget%jm_glGetClipPlanef_2(j_pname, j_eqn)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetFloatv_3(this, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetFloatv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetFloatv_2(this, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetFloatv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetLightfv_4(this, j_light, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_light
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetLightfv_4(j_light, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetLightfv_3(this, j_light, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_light
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetLightfv_3(j_light, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetMaterialfv_4(this, j_face, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_face
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetMaterialfv_4(j_face, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetMaterialfv_3(this, j_face, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_face
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetMaterialfv_3(j_face, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexEnviv_4(this, j_env, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_env
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetTexEnviv_4(j_env, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexEnviv_3(this, j_env, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_env
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetTexEnviv_3(j_env, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexParameterfv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetTexParameterfv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexParameterfv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetTexParameterfv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glGetTexParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glGetTexParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    call this%jtarget%jm_glGetTexParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive function JOGL11_jas_GL11_jm_glIsBuffer_1(this, j_buffer) result(jresult)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_buffer
    logical :: jresult
    jresult = this%jtarget%jm_glIsBuffer_1(j_buffer)
  end function

  recursive function JOGL11_jas_GL11_jm_glIsEnabled_1(this, j_cap) result(jresult)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_cap
    logical :: jresult
    jresult = this%jtarget%jm_glIsEnabled_1(j_cap)
  end function

  recursive function JOGL11_jas_GL11_jm_glIsTexture_1(this, j_texture) result(jresult)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_texture
    logical :: jresult
    jresult = this%jtarget%jm_glIsTexture_1(j_texture)
  end function

  recursive subroutine JOGL11_jas_GL11_jm_glNormalPointer_3(this, j_type, j_stride, j_pointer)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    call this%jtarget%jm_glNormalPointer_3(j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glPointParameterf_2(this, j_pname, j_param)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    real(4), value :: j_param
    call this%jtarget%jm_glPointParameterf_2(j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glPointParameterfv_3(this, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glPointParameterfv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glPointParameterfv_2(this, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glPointParameterfv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexCoordPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    call this%jtarget%jm_glTexCoordPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexEnvi_3(this, j_target, j_pname, j_param)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4), value :: j_param
    call this%jtarget%jm_glTexEnvi_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexEnviv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glTexEnviv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexEnviv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    call this%jtarget%jm_glTexEnviv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexParameterfv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glTexParameterfv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexParameterfv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    call this%jtarget%jm_glTexParameterfv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexParameteri_3(this, j_target, j_pname, j_param)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4), value :: j_param
    call this%jtarget%jm_glTexParameteri_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    call this%jtarget%jm_glTexParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glTexParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    call this%jtarget%jm_glTexParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jas_GL11_jm_glVertexPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11_jas_GL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    call this%jtarget%jm_glVertexPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive function JOGL11_jnew_1(j_gl) result(this)
    class(GL), target, optional :: j_gl
    class(JOGL11), pointer :: this
    allocate(this)
    this%jclass = 'JOGL11'
    
        this => JOGL11_jnew_2(j_gl, GL2_jcast(j_gl))
  end function

  recursive function JOGL11_jnew_2(j_gl, j_gl2) result(this)
    class(GL), target, optional :: j_gl
    class(GL2), target, optional :: j_gl2
    class(JOGL11), pointer :: this
    allocate(this)
    this%jclass = 'JOGL11'
    
        continue ! super()
        this%f_gl11 => this%jm_getJOGLGL_0()
  end function

  recursive subroutine JOGL11_jm_glBindBuffer_2(this, j_target, j_buffer)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_buffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glBindBuffer_2(j_target, j_buffer)
  end subroutine

  recursive subroutine JOGL11_jm_glBufferData_4(this, j_target, j_size, j_data, j_usage)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_size
    class(Buffer), target, optional :: j_data
    integer(4), value :: j_usage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glBufferData_4(j_target, j_size, j_data, j_usage)
  end subroutine

  recursive subroutine JOGL11_jm_glBufferSubData_4(this, j_target, j_offset, j_size, j_data)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_offset
    integer(4), value :: j_size
    class(Buffer), target, optional :: j_data
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glBufferSubData_4(j_target, j_offset, j_size, j_data)
  end subroutine

  recursive subroutine JOGL11_jm_glClipPlanef_3(this, j_plane, j_equation, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_plane
    real(4) :: j_equation(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glClipPlanef_3(j_plane, j_equation, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glClipPlanef_2(this, j_plane, j_equation)
    class(JOGL11), target :: this
    integer(4), value :: j_plane
    class(FloatBuffer), target, optional :: j_equation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glClipPlanef_2(j_plane, j_equation)
  end subroutine

  recursive subroutine JOGL11_jm_glColor4ub_4(this, j_red, j_green, j_blue, j_alpha)
    class(JOGL11), target :: this
    integer(4), value :: j_red
    integer(4), value :: j_green
    integer(4), value :: j_blue
    integer(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glColor4ub_4(j_red, j_green, j_blue, j_alpha)
  end subroutine

  recursive subroutine JOGL11_jm_glColorPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glColorPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jm_glDeleteBuffers_3(this, j_n, j_buffers, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_n
    integer(4) :: j_buffers(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glDeleteBuffers_3(j_n, j_buffers, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glDeleteBuffers_2(this, j_n, j_buffers)
    class(JOGL11), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_buffers
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glDeleteBuffers_2(j_n, j_buffers)
  end subroutine

  recursive subroutine JOGL11_jm_glDrawElements_4(this, j_mode, j_count, j_type, j_indices)
    class(JOGL11), target :: this
    integer(4), value :: j_mode
    integer(4), value :: j_count
    integer(4), value :: j_type
    integer(4), value :: j_indices
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glDrawElements_4(j_mode, j_count, j_type, j_indices)
  end subroutine

  recursive subroutine JOGL11_jm_glGenBuffers_3(this, j_n, j_buffers, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_n
    integer(4) :: j_buffers(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGenBuffers_3(j_n, j_buffers, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGenBuffers_2(this, j_n, j_buffers)
    class(JOGL11), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_buffers
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGenBuffers_2(j_n, j_buffers)
  end subroutine

  recursive subroutine JOGL11_jm_glGetBufferParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetBufferParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetBufferParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetBufferParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetClipPlanef_3(this, j_pname, j_eqn, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_eqn(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetClipPlanef_3(j_pname, j_eqn, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetClipPlanef_2(this, j_pname, j_eqn)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_eqn
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetClipPlanef_2(j_pname, j_eqn)
  end subroutine

  recursive subroutine JOGL11_jm_glGetFloatv_3(this, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetFloatv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetFloatv_2(this, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetFloatv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetLightfv_4(this, j_light, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_light
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetLightfv_4(j_light, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetLightfv_3(this, j_light, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_light
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetLightfv_3(j_light, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetMaterialfv_4(this, j_face, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_face
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetMaterialfv_4(j_face, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetMaterialfv_3(this, j_face, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_face
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetMaterialfv_3(j_face, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexEnviv_4(this, j_env, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_env
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexEnviv_4(j_env, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexEnviv_3(this, j_env, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_env
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexEnviv_3(j_env, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexParameterfv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexParameterfv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexParameterfv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexParameterfv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glGetTexParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glGetTexParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive function JOGL11_jm_glIsBuffer_1(this, j_buffer) result(jresult)
    class(JOGL11), target :: this
    integer(4), value :: j_buffer
    logical :: jresult
        jresult = this%f_gl11%jm_glIsBuffer_1(j_buffer)
        return
  end function

  recursive function JOGL11_jm_glIsEnabled_1(this, j_cap) result(jresult)
    class(JOGL11), target :: this
    integer(4), value :: j_cap
    logical :: jresult
        jresult = this%f_gl11%jm_glIsEnabled_1(j_cap)
        return
  end function

  recursive function JOGL11_jm_glIsTexture_1(this, j_texture) result(jresult)
    class(JOGL11), target :: this
    integer(4), value :: j_texture
    logical :: jresult
        jresult = this%f_gl11%jm_glIsTexture_1(j_texture)
        return
  end function

  recursive subroutine JOGL11_jm_glNormalPointer_3(this, j_type, j_stride, j_pointer)
    class(JOGL11), target :: this
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glNormalPointer_3(j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jm_glPointParameterf_2(this, j_pname, j_param)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    real(4), value :: j_param
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glPointParameterf_2(j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jm_glPointParameterfv_3(this, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glPointParameterfv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glPointParameterfv_2(this, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glPointParameterfv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glTexCoordPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexCoordPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL11_jm_glTexEnvi_3(this, j_target, j_pname, j_param)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4), value :: j_param
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexEnvi_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jm_glTexEnviv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexEnviv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glTexEnviv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexEnviv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameterfv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    real(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameterfv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameterfv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(FloatBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameterfv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameteri_3(this, j_target, j_pname, j_param)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4), value :: j_param
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameteri_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameteriv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameteriv_3(this, j_target, j_pname, j_params)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    class(IntBuffer), target, optional :: j_params
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameteriv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL11_jm_glTexParameterxv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL11), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_pname
    integer(4) :: j_params(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glTexParameteriv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL11_jm_glVertexPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL11), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    integer(4), value :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl11%jm_glVertexPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine
end module JOGL11_m

