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
module JOGL10_m
  use JR_m
  use GLU_m
  use GL_m
  use GL2_m
  use Buffer_m
  use FloatBuffer_m
  use IntBuffer_m
  use GL10_m
  implicit none

  type, extends(GL10) :: JOGL10
    character(len=:), allocatable :: f_RED
    character(len=:), allocatable :: f_GREEN
    character(len=:), allocatable :: f_BLUE
    character(len=:), allocatable :: f_ALPHA
    character(len=:), allocatable :: f_PNAME
    character(len=:), allocatable :: f__PNAME
    character(len=:), allocatable :: f_PARAM
    character(len=:), allocatable :: f_PARAMS
    character(len=:), allocatable :: f_LIGHT
    character(len=:), allocatable :: f_FACE
    character(len=:), allocatable :: f_TARGET
    class(GL2), pointer :: f_gl10 => null()
    class(GLU), pointer :: f_glu => null()
    integer(4) :: f_GL_LINE = 0
    integer(4) :: f_GL_QUAD_STRIP = 0
  contains
    procedure :: jm_getJOGLGL_0 => JOGL10_jm_getJOGLGL_0
    procedure :: jm_glActiveTexture_1 => JOGL10_jm_glActiveTexture_1
    procedure :: jm_glAlphaFunc_2 => JOGL10_jm_glAlphaFunc_2
    procedure :: jm_glBindTexture_2 => JOGL10_jm_glBindTexture_2
    procedure :: jm_glBlendFunc_2 => JOGL10_jm_glBlendFunc_2
    procedure :: jm_glClear_1 => JOGL10_jm_glClear_1
    procedure :: jm_glClearColor_4 => JOGL10_jm_glClearColor_4
    procedure :: jm_glClearDepthf_1 => JOGL10_jm_glClearDepthf_1
    procedure :: jm_glClearStencil_1 => JOGL10_jm_glClearStencil_1
    procedure :: jm_glClientActiveTexture_1 => JOGL10_jm_glClientActiveTexture_1
    procedure :: jm_glColor4f_4 => JOGL10_jm_glColor4f_4
    procedure :: jm_glColorMask_4 => JOGL10_jm_glColorMask_4
    procedure :: jm_glColorPointer_4 => JOGL10_jm_glColorPointer_4
    procedure :: jm_glCompressedTexImage2D_8 => JOGL10_jm_glCompressedTexImage2D_8
    procedure :: jm_glCompressedTexSubImage2D_9 => JOGL10_jm_glCompressedTexSubImage2D_9
    procedure :: jm_glCopyTexImage2D_8 => JOGL10_jm_glCopyTexImage2D_8
    procedure :: jm_glCopyTexSubImage2D_8 => JOGL10_jm_glCopyTexSubImage2D_8
    procedure :: jm_glCullFace_1 => JOGL10_jm_glCullFace_1
    procedure :: jm_glDeleteTextures_3 => JOGL10_jm_glDeleteTextures_3
    procedure :: jm_glDeleteTextures_2 => JOGL10_jm_glDeleteTextures_2
    procedure :: jm_glDepthFunc_1 => JOGL10_jm_glDepthFunc_1
    procedure :: jm_glDepthMask_1 => JOGL10_jm_glDepthMask_1
    procedure :: jm_glDepthRangef_2 => JOGL10_jm_glDepthRangef_2
    procedure :: jm_glDisable_1 => JOGL10_jm_glDisable_1
    procedure :: jm_glDisableClientState_1 => JOGL10_jm_glDisableClientState_1
    procedure :: jm_glDrawArrays_3 => JOGL10_jm_glDrawArrays_3
    procedure :: jm_glDrawElements_4 => JOGL10_jm_glDrawElements_4
    procedure :: jm_glEnable_1 => JOGL10_jm_glEnable_1
    procedure :: jm_glEnableClientState_1 => JOGL10_jm_glEnableClientState_1
    procedure :: jm_glFinish_0 => JOGL10_jm_glFinish_0
    procedure :: jm_glFlush_0 => JOGL10_jm_glFlush_0
    procedure :: jm_glFogf_2 => JOGL10_jm_glFogf_2
    procedure :: jm_glFogfv_3 => JOGL10_jm_glFogfv_3
    procedure :: jm_glFogfv_2 => JOGL10_jm_glFogfv_2
    procedure :: jm_glFrontFace_1 => JOGL10_jm_glFrontFace_1
    procedure :: jm_glFrustumf_6 => JOGL10_jm_glFrustumf_6
    procedure :: jm_glGenTextures_3 => JOGL10_jm_glGenTextures_3
    procedure :: jm_glGenTextures_2 => JOGL10_jm_glGenTextures_2
    procedure :: jm_glGetError_0 => JOGL10_jm_glGetError_0
    procedure :: jm_glGetIntegerv_3 => JOGL10_jm_glGetIntegerv_3
    procedure :: jm_glGetIntegerv_2 => JOGL10_jm_glGetIntegerv_2
    procedure :: jm_glGetString_1 => JOGL10_jm_glGetString_1
    procedure :: jm_glHint_2 => JOGL10_jm_glHint_2
    procedure :: jm_glLightModelf_2 => JOGL10_jm_glLightModelf_2
    procedure :: jm_glLightModelfv_3 => JOGL10_jm_glLightModelfv_3
    procedure :: jm_glLightModelfv_2 => JOGL10_jm_glLightModelfv_2
    procedure :: jm_glLightf_3 => JOGL10_jm_glLightf_3
    procedure :: jm_glLightfv_4 => JOGL10_jm_glLightfv_4
    procedure :: jm_glLightfv_3 => JOGL10_jm_glLightfv_3
    procedure :: jm_glLineWidth_1 => JOGL10_jm_glLineWidth_1
    procedure :: jm_glLoadIdentity_0 => JOGL10_jm_glLoadIdentity_0
    procedure :: jm_glLoadMatrixf_2 => JOGL10_jm_glLoadMatrixf_2
    procedure :: jm_glLoadMatrixf_1 => JOGL10_jm_glLoadMatrixf_1
    procedure :: jm_glLogicOp_1 => JOGL10_jm_glLogicOp_1
    procedure :: jm_glMaterialf_3 => JOGL10_jm_glMaterialf_3
    procedure :: jm_glMaterialfv_4 => JOGL10_jm_glMaterialfv_4
    procedure :: jm_glMaterialfv_3 => JOGL10_jm_glMaterialfv_3
    procedure :: jm_glMatrixMode_1 => JOGL10_jm_glMatrixMode_1
    procedure :: jm_glMultMatrixf_2 => JOGL10_jm_glMultMatrixf_2
    procedure :: jm_glMultMatrixf_1 => JOGL10_jm_glMultMatrixf_1
    procedure :: jm_glMultiTexCoord4f_5 => JOGL10_jm_glMultiTexCoord4f_5
    procedure :: jm_glNormal3f_3 => JOGL10_jm_glNormal3f_3
    procedure :: jm_glNormalPointer_3 => JOGL10_jm_glNormalPointer_3
    procedure :: jm_glOrthof_6 => JOGL10_jm_glOrthof_6
    procedure :: jm_glPixelStorei_2 => JOGL10_jm_glPixelStorei_2
    procedure :: jm_glPointSize_1 => JOGL10_jm_glPointSize_1
    procedure :: jm_glPolygonOffset_2 => JOGL10_jm_glPolygonOffset_2
    procedure :: jm_glPopMatrix_0 => JOGL10_jm_glPopMatrix_0
    procedure :: jm_glPushMatrix_0 => JOGL10_jm_glPushMatrix_0
    procedure :: jm_glReadPixels_7 => JOGL10_jm_glReadPixels_7
    procedure :: jm_glRotatef_4 => JOGL10_jm_glRotatef_4
    procedure :: jm_glRotatex_4 => JOGL10_jm_glRotatex_4
    procedure :: jm_glSampleCoverage_2 => JOGL10_jm_glSampleCoverage_2
    procedure :: jm_glScalef_3 => JOGL10_jm_glScalef_3
    procedure :: jm_glScalex_3 => JOGL10_jm_glScalex_3
    procedure :: jm_glScissor_4 => JOGL10_jm_glScissor_4
    procedure :: jm_glShadeModel_1 => JOGL10_jm_glShadeModel_1
    procedure :: jm_glStencilFunc_3 => JOGL10_jm_glStencilFunc_3
    procedure :: jm_glStencilMask_1 => JOGL10_jm_glStencilMask_1
    procedure :: jm_glStencilOp_3 => JOGL10_jm_glStencilOp_3
    procedure :: jm_glTexCoordPointer_4 => JOGL10_jm_glTexCoordPointer_4
    procedure :: jm_glTexEnvf_3 => JOGL10_jm_glTexEnvf_3
    procedure :: jm_glTexEnvfv_4 => JOGL10_jm_glTexEnvfv_4
    procedure :: jm_glTexEnvfv_3 => JOGL10_jm_glTexEnvfv_3
    procedure :: jm_glTexImage2D_9 => JOGL10_jm_glTexImage2D_9
    procedure :: jm_glTexParameterf_3 => JOGL10_jm_glTexParameterf_3
    procedure :: jm_glTexParameteri_3 => JOGL10_jm_glTexParameteri_3
    procedure :: jm_glTexSubImage2D_9 => JOGL10_jm_glTexSubImage2D_9
    procedure :: jm_glTranslatef_3 => JOGL10_jm_glTranslatef_3
    procedure :: jm_glVertexPointer_4 => JOGL10_jm_glVertexPointer_4
    procedure :: jm_glViewport_4 => JOGL10_jm_glViewport_4
    procedure :: jm_glBegin_1 => JOGL10_jm_glBegin_1
    procedure :: jm_glEnd_0 => JOGL10_jm_glEnd_0
    procedure :: jm_glVertex3f_3 => JOGL10_jm_glVertex3f_3
    procedure :: jm_glPolygonMode_2 => JOGL10_jm_glPolygonMode_2
  end type


contains

  function JOGL10_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JOGL10), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JOGL10)
      jresult => object
    end select
  end function

  recursive function JOGL10_jnew_2(j_gl, j_gl2) result(this)
    class(GL), target, optional :: j_gl
    class(GL2), target, optional :: j_gl2
    class(JOGL10), pointer :: this
    allocate(this)
    this%jclass = 'JOGL10'
    this%f_RED = ''
    this%f_GREEN = ''
    this%f_BLUE = ''
    this%f_ALPHA = ''
    this%f_PNAME = ''
    this%f__PNAME = ''
    this%f_PARAM = ''
    this%f_PARAMS = ''
    this%f_LIGHT = ''
    this%f_FACE = ''
    this%f_TARGET = ''
    this%f_RED = 'red: '
    this%f_GREEN = ' green: '
    this%f_BLUE = ' blue: '
    this%f_ALPHA = ' alpha: '
    this%f_PNAME = 'pname: '
    this%f__PNAME = ' pname: '
    this%f_PARAM = ' param: '
    this%f_PARAMS = ' params: '
    this%f_LIGHT = 'light: '
    this%f_FACE = 'face: '
    this%f_TARGET = 'target: '
    
    
    
    
        this%f_gl10 => j_gl2
        this%f_glu => GLU_jm_createGLU_1(this%f_gl10)
        this%f_GL_LINE = GL2_jstatic_GL_LINE()
        this%f_GL_QUAD_STRIP = GL2_jstatic_GL_QUAD_STRIP()
  end function

  recursive function JOGL10_jm_getJOGLGL_0(this) result(jresult)
    class(JOGL10), target :: this
    class(GL2), pointer :: jresult
        jresult => this%f_gl10
        return
  end function

  recursive subroutine JOGL10_jm_glActiveTexture_1(this, j_texture)
    class(JOGL10), target :: this
    integer(4), value :: j_texture
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glActiveTexture_1(j_texture)
  end subroutine

  recursive subroutine JOGL10_jm_glAlphaFunc_2(this, j_func, j_ref)
    class(JOGL10), target :: this
    integer(4), value :: j_func
    real(4), value :: j_ref
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glAlphaFunc_2(j_func, j_ref)
  end subroutine

  recursive subroutine JOGL10_jm_glBindTexture_2(this, j_target, j_texture)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_texture
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glBindTexture_2(j_target, j_texture)
  end subroutine

  recursive subroutine JOGL10_jm_glBlendFunc_2(this, j_sfactor, j_dfactor)
    class(JOGL10), target :: this
    integer(4), value :: j_sfactor
    integer(4), value :: j_dfactor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glBlendFunc_2(j_sfactor, j_dfactor)
  end subroutine

  recursive subroutine JOGL10_jm_glClear_1(this, j_mask)
    class(JOGL10), target :: this
    integer(4), value :: j_mask
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glClear_1(j_mask)
  end subroutine

  recursive subroutine JOGL10_jm_glClearColor_4(this, j_red, j_green, j_blue, j_alpha)
    class(JOGL10), target :: this
    real(4), value :: j_red
    real(4), value :: j_green
    real(4), value :: j_blue
    real(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glClearColor_4(j_red, j_green, j_blue, j_alpha)
  end subroutine

  recursive subroutine JOGL10_jm_glClearDepthf_1(this, j_depth)
    class(JOGL10), target :: this
    real(4), value :: j_depth
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glClearDepthf_1(j_depth)
  end subroutine

  recursive subroutine JOGL10_jm_glClearStencil_1(this, j_s)
    class(JOGL10), target :: this
    integer(4), value :: j_s
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glClearStencil_1(j_s)
  end subroutine

  recursive subroutine JOGL10_jm_glClientActiveTexture_1(this, j_texture)
    class(JOGL10), target :: this
    integer(4), value :: j_texture
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glClientActiveTexture_1(j_texture)
  end subroutine

  recursive subroutine JOGL10_jm_glColor4f_4(this, j_red, j_green, j_blue, j_alpha)
    class(JOGL10), target :: this
    real(4), value :: j_red
    real(4), value :: j_green
    real(4), value :: j_blue
    real(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glColor4f_4(j_red, j_green, j_blue, j_alpha)
  end subroutine

  recursive subroutine JOGL10_jm_glColorMask_4(this, j_red, j_green, j_blue, j_alpha)
    class(JOGL10), target :: this
    logical, value :: j_red
    logical, value :: j_green
    logical, value :: j_blue
    logical, value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glColorMask_4(j_red, j_green, j_blue, j_alpha)
  end subroutine

  recursive subroutine JOGL10_jm_glColorPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL10), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    class(Buffer), target, optional :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glColorPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL10_jm_glCompressedTexImage2D_8(this, j_target, j_level, j_internalformat, j_width, j_height, j_border, j_imageSize, j_data)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_internalformat
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_border
    integer(4), value :: j_imageSize
    class(Buffer), target, optional :: j_data
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glCompressedTexImage2D_8(j_target, j_level, j_internalformat, j_width, j_height, j_border, j_imageSize, j_data)
  end subroutine

  recursive subroutine JOGL10_jm_glCompressedTexSubImage2D_9(this, j_target, j_level, j_xoffset, j_yoffset, j_width, j_height, j_format, j_imageSize, j_data)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_xoffset
    integer(4), value :: j_yoffset
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_format
    integer(4), value :: j_imageSize
    class(Buffer), target, optional :: j_data
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glCompressedTexSubImage2D_9(j_target, j_level, j_xoffset, j_yoffset, j_width, j_height, j_format, j_imageSize, j_data)
  end subroutine

  recursive subroutine JOGL10_jm_glCopyTexImage2D_8(this, j_target, j_level, j_internalformat, j_x, j_y, j_width, j_height, j_border)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_internalformat
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_border
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glCopyTexImage2D_8(j_target, j_level, j_internalformat, j_x, j_y, j_width, j_height, j_border)
  end subroutine

  recursive subroutine JOGL10_jm_glCopyTexSubImage2D_8(this, j_target, j_level, j_xoffset, j_yoffset, j_x, j_y, j_width, j_height)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_xoffset
    integer(4), value :: j_yoffset
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glCopyTexSubImage2D_8(j_target, j_level, j_xoffset, j_yoffset, j_x, j_y, j_width, j_height)
  end subroutine

  recursive subroutine JOGL10_jm_glCullFace_1(this, j_mode)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glCullFace_1(j_mode)
  end subroutine

  recursive subroutine JOGL10_jm_glDeleteTextures_3(this, j_n, j_textures, j_offset)
    class(JOGL10), target :: this
    integer(4), value :: j_n
    integer(4) :: j_textures(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDeleteTextures_3(j_n, j_textures, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glDeleteTextures_2(this, j_n, j_textures)
    class(JOGL10), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_textures
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDeleteTextures_2(j_n, j_textures)
  end subroutine

  recursive subroutine JOGL10_jm_glDepthFunc_1(this, j_func)
    class(JOGL10), target :: this
    integer(4), value :: j_func
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDepthFunc_1(j_func)
  end subroutine

  recursive subroutine JOGL10_jm_glDepthMask_1(this, j_flag)
    class(JOGL10), target :: this
    logical, value :: j_flag
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDepthMask_1(j_flag)
  end subroutine

  recursive subroutine JOGL10_jm_glDepthRangef_2(this, j_zNear, j_zFar)
    class(JOGL10), target :: this
    real(4), value :: j_zNear
    real(4), value :: j_zFar
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDepthRangef_2(j_zNear, j_zFar)
  end subroutine

  recursive subroutine JOGL10_jm_glDisable_1(this, j_cap)
    class(JOGL10), target :: this
    integer(4), value :: j_cap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDisable_1(j_cap)
  end subroutine

  recursive subroutine JOGL10_jm_glDisableClientState_1(this, j_array)
    class(JOGL10), target :: this
    integer(4), value :: j_array
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDisableClientState_1(j_array)
  end subroutine

  recursive subroutine JOGL10_jm_glDrawArrays_3(this, j_mode, j_first, j_count)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    integer(4), value :: j_first
    integer(4), value :: j_count
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDrawArrays_3(j_mode, j_first, j_count)
  end subroutine

  recursive subroutine JOGL10_jm_glDrawElements_4(this, j_mode, j_count, j_type, j_indices)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    integer(4), value :: j_count
    integer(4), value :: j_type
    class(Buffer), target, optional :: j_indices
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glDrawElements_4(j_mode, j_count, j_type, j_indices)
  end subroutine

  recursive subroutine JOGL10_jm_glEnable_1(this, j_cap)
    class(JOGL10), target :: this
    integer(4), value :: j_cap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glEnable_1(j_cap)
  end subroutine

  recursive subroutine JOGL10_jm_glEnableClientState_1(this, j_array)
    class(JOGL10), target :: this
    integer(4), value :: j_array
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glEnableClientState_1(j_array)
  end subroutine

  recursive subroutine JOGL10_jm_glFinish_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glFinish_0()
  end subroutine

  recursive subroutine JOGL10_jm_glFlush_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glFlush_0()
  end subroutine

  recursive subroutine JOGL10_jm_glFogf_2(this, j_pname, j_param)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glFogf_2(j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glFogfv_3(this, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glFogfv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glFogfv_2(this, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glFogfv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL10_jm_glFrontFace_1(this, j_mode)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glFrontFace_1(j_mode)
  end subroutine

  recursive subroutine JOGL10_jm_glFrustumf_6(this, j_left, j_right, j_bottom, j_top, j_zNear, j_zFar)
    class(JOGL10), target :: this
    real(4), value :: j_left
    real(4), value :: j_right
    real(4), value :: j_bottom
    real(4), value :: j_top
    real(4), value :: j_zNear
    real(4), value :: j_zFar
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glFrustumf_6(j_left, j_right, j_bottom, j_top, j_zNear, j_zFar)
  end subroutine

  recursive subroutine JOGL10_jm_glGenTextures_3(this, j_n, j_textures, j_offset)
    class(JOGL10), target :: this
    integer(4), value :: j_n
    integer(4) :: j_textures(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glGenTextures_3(j_n, j_textures, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glGenTextures_2(this, j_n, j_textures)
    class(JOGL10), target :: this
    integer(4), value :: j_n
    class(IntBuffer), target, optional :: j_textures
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glGenTextures_2(j_n, j_textures)
  end subroutine

  recursive function JOGL10_jm_glGetError_0(this) result(jresult)
    class(JOGL10), target :: this
    integer(4) :: jresult
        jresult = this%f_gl10%jm_glGetError_0()
        return
  end function

  recursive subroutine JOGL10_jm_glGetIntegerv_3(this, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glGetIntegerv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glGetIntegerv_2(this, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glGetIntegerv_2(j_pname, j_params)
  end subroutine

  recursive function JOGL10_jm_glGetString_1(this, j_name) result(jresult)
    class(JOGL10), target :: this
    integer(4), value :: j_name
    character(len=:), allocatable :: jresult
        jresult = this%f_gl10%jm_glGetString_1(j_name)
        return
  end function

  recursive subroutine JOGL10_jm_glHint_2(this, j_target, j_mode)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_mode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glHint_2(j_target, j_mode)
  end subroutine

  recursive subroutine JOGL10_jm_glLightModelf_2(this, j_pname, j_param)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glLightModelf_2(j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glLightModelfv_3(this, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glLightModelfv_3(j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glLightModelfv_2(this, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glLightModelfv_2(j_pname, j_params)
  end subroutine

  recursive subroutine JOGL10_jm_glLightf_3(this, j_light, j_pname, j_param)
    class(JOGL10), target :: this
    integer(4), value :: j_light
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
        call this%f_gl10%jm_glLightf_3(j_light, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glLightfv_4(this, j_light, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glLightfv_4(j_light, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glLightfv_3(this, j_light, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glLightfv_3(j_light, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL10_jm_glLineWidth_1(this, j_width)
    class(JOGL10), target :: this
    real(4), value :: j_width
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glLineWidth_1(j_width)
  end subroutine

  recursive subroutine JOGL10_jm_glLoadIdentity_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glLoadIdentity_0()
  end subroutine

  recursive subroutine JOGL10_jm_glLoadMatrixf_2(this, j_m, j_offset)
    class(JOGL10), target :: this
    real(4) :: j_m(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glLoadMatrixf_2(j_m, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glLoadMatrixf_1(this, j_m)
    class(JOGL10), target :: this
    class(FloatBuffer), target, optional :: j_m
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glLoadMatrixf_1(j_m)
  end subroutine

  recursive subroutine JOGL10_jm_glLogicOp_1(this, j_opcode)
    class(JOGL10), target :: this
    integer(4), value :: j_opcode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glLogicOp_1(j_opcode)
  end subroutine

  recursive subroutine JOGL10_jm_glMaterialf_3(this, j_face, j_pname, j_param)
    class(JOGL10), target :: this
    integer(4), value :: j_face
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
        call this%f_gl10%jm_glMaterialf_3(j_face, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glMaterialfv_4(this, j_face, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glMaterialfv_4(j_face, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glMaterialfv_3(this, j_face, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glMaterialfv_3(j_face, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL10_jm_glMatrixMode_1(this, j_mode)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glMatrixMode_1(j_mode)
  end subroutine

  recursive subroutine JOGL10_jm_glMultMatrixf_2(this, j_m, j_offset)
    class(JOGL10), target :: this
    real(4) :: j_m(:)
    integer(4), value :: j_offset
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glMultMatrixf_2(j_m, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glMultMatrixf_1(this, j_m)
    class(JOGL10), target :: this
    class(FloatBuffer), target, optional :: j_m
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glMultMatrixf_1(j_m)
  end subroutine

  recursive subroutine JOGL10_jm_glMultiTexCoord4f_5(this, j_target, j_s, j_t, j_r, j_q)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    real(4), value :: j_s
    real(4), value :: j_t
    real(4), value :: j_r
    real(4), value :: j_q
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glMultiTexCoord4f_5(j_target, j_s, j_t, j_r, j_q)
  end subroutine

  recursive subroutine JOGL10_jm_glNormal3f_3(this, j_nx, j_ny, j_nz)
    class(JOGL10), target :: this
    real(4), value :: j_nx
    real(4), value :: j_ny
    real(4), value :: j_nz
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glNormal3f_3(j_nx, j_ny, j_nz)
  end subroutine

  recursive subroutine JOGL10_jm_glNormalPointer_3(this, j_type, j_stride, j_pointer)
    class(JOGL10), target :: this
    integer(4), value :: j_type
    integer(4), value :: j_stride
    class(Buffer), target, optional :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glNormalPointer_3(j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL10_jm_glOrthof_6(this, j_left, j_right, j_bottom, j_top, j_zNear, j_zFar)
    class(JOGL10), target :: this
    real(4), value :: j_left
    real(4), value :: j_right
    real(4), value :: j_bottom
    real(4), value :: j_top
    real(4), value :: j_zNear
    real(4), value :: j_zFar
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glOrthof_6(j_left, j_right, j_bottom, j_top, j_zNear, j_zFar)
  end subroutine

  recursive subroutine JOGL10_jm_glPixelStorei_2(this, j_pname, j_param)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glPixelStorei_2(j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glPointSize_1(this, j_size)
    class(JOGL10), target :: this
    real(4), value :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glPointSize_1(j_size)
  end subroutine

  recursive subroutine JOGL10_jm_glPolygonOffset_2(this, j_factor, j_units)
    class(JOGL10), target :: this
    real(4), value :: j_factor
    real(4), value :: j_units
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glPolygonOffset_2(j_factor, j_units)
  end subroutine

  recursive subroutine JOGL10_jm_glPopMatrix_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glPopMatrix_0()
  end subroutine

  recursive subroutine JOGL10_jm_glPushMatrix_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glPushMatrix_0()
  end subroutine

  recursive subroutine JOGL10_jm_glReadPixels_7(this, j_x, j_y, j_width, j_height, j_format, j_type, j_pixels)
    class(JOGL10), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_format
    integer(4), value :: j_type
    class(Buffer), target, optional :: j_pixels
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glReadPixels_7(j_x, j_y, j_width, j_height, j_format, j_type, j_pixels)
  end subroutine

  recursive subroutine JOGL10_jm_glRotatef_4(this, j_angle, j_x, j_y, j_z)
    class(JOGL10), target :: this
    real(4), value :: j_angle
    real(4), value :: j_x
    real(4), value :: j_y
    real(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glRotatef_4(j_angle, j_x, j_y, j_z)
  end subroutine

  recursive subroutine JOGL10_jm_glRotatex_4(this, j_angle, j_x, j_y, j_z)
    class(JOGL10), target :: this
    integer(4), value :: j_angle
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glRotatef_4(j_angle, j_x, j_y, j_z)
  end subroutine

  recursive subroutine JOGL10_jm_glSampleCoverage_2(this, j_value, j_invert)
    class(JOGL10), target :: this
    real(4), value :: j_value
    logical, value :: j_invert
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glSampleCoverage_2(j_value, j_invert)
  end subroutine

  recursive subroutine JOGL10_jm_glScalef_3(this, j_x, j_y, j_z)
    class(JOGL10), target :: this
    real(4), value :: j_x
    real(4), value :: j_y
    real(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glScalef_3(j_x, j_y, j_z)
  end subroutine

  recursive subroutine JOGL10_jm_glScalex_3(this, j_x, j_y, j_z)
    class(JOGL10), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glScalef_3(j_x, j_y, j_z)
  end subroutine

  recursive subroutine JOGL10_jm_glScissor_4(this, j_x, j_y, j_width, j_height)
    class(JOGL10), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glScissor_4(j_x, j_y, j_width, j_height)
  end subroutine

  recursive subroutine JOGL10_jm_glShadeModel_1(this, j_mode)
    class(JOGL10), target :: this
    integer(4), value :: j_mode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glShadeModel_1(j_mode)
  end subroutine

  recursive subroutine JOGL10_jm_glStencilFunc_3(this, j_func, j_ref, j_mask)
    class(JOGL10), target :: this
    integer(4), value :: j_func
    integer(4), value :: j_ref
    integer(4), value :: j_mask
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glStencilFunc_3(j_func, j_ref, j_mask)
  end subroutine

  recursive subroutine JOGL10_jm_glStencilMask_1(this, j_mask)
    class(JOGL10), target :: this
    integer(4), value :: j_mask
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glStencilMask_1(j_mask)
  end subroutine

  recursive subroutine JOGL10_jm_glStencilOp_3(this, j_fail, j_zfail, j_zpass)
    class(JOGL10), target :: this
    integer(4), value :: j_fail
    integer(4), value :: j_zfail
    integer(4), value :: j_zpass
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glStencilOp_3(j_fail, j_zfail, j_zpass)
  end subroutine

  recursive subroutine JOGL10_jm_glTexCoordPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL10), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    class(Buffer), target, optional :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glTexCoordPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL10_jm_glTexEnvf_3(this, j_target, j_pname, j_param)
    class(JOGL10), target :: this
    integer(4), value :: j_target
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
        call this%f_gl10%jm_glTexEnvf_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glTexEnvfv_4(this, j_target, j_pname, j_params, j_offset)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glTexEnvfv_4(j_target, j_pname, j_params, j_offset)
  end subroutine

  recursive subroutine JOGL10_jm_glTexEnvfv_3(this, j_target, j_pname, j_params)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glTexEnvfv_3(j_target, j_pname, j_params)
  end subroutine

  recursive subroutine JOGL10_jm_glTexImage2D_9(this, j_target, j_level, j_internalformat, j_width, j_height, j_border, j_format, j_type, j_pixels)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_internalformat
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_border
    integer(4), value :: j_format
    integer(4), value :: j_type
    class(Buffer), target, optional :: j_pixels
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glTexImage2D_9(j_target, j_level, j_internalformat, j_width, j_height, j_border, j_format, j_type, j_pixels)
  end subroutine

  recursive subroutine JOGL10_jm_glTexParameterf_3(this, j_target, j_pname, j_param)
    class(JOGL10), target :: this
    integer(4), value :: j_target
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
        call this%f_gl10%jm_glTexParameterf_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glTexParameteri_3(this, j_target, j_pname, j_param)
    class(JOGL10), target :: this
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
        call this%f_gl10%jm_glTexParameteri_3(j_target, j_pname, j_param)
  end subroutine

  recursive subroutine JOGL10_jm_glTexSubImage2D_9(this, j_target, j_level, j_xoffset, j_yoffset, j_width, j_height, j_format, j_type, j_pixels)
    class(JOGL10), target :: this
    integer(4), value :: j_target
    integer(4), value :: j_level
    integer(4), value :: j_xoffset
    integer(4), value :: j_yoffset
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_format
    integer(4), value :: j_type
    class(Buffer), target, optional :: j_pixels
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glTexSubImage2D_9(j_target, j_level, j_xoffset, j_yoffset, j_width, j_height, j_format, j_type, j_pixels)
  end subroutine

  recursive subroutine JOGL10_jm_glTranslatef_3(this, j_x, j_y, j_z)
    class(JOGL10), target :: this
    real(4), value :: j_x
    real(4), value :: j_y
    real(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glTranslatef_3(j_x, j_y, j_z)
  end subroutine

  recursive subroutine JOGL10_jm_glVertexPointer_4(this, j_size, j_type, j_stride, j_pointer)
    class(JOGL10), target :: this
    integer(4), value :: j_size
    integer(4), value :: j_type
    integer(4), value :: j_stride
    class(Buffer), target, optional :: j_pointer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glVertexPointer_4(j_size, j_type, j_stride, j_pointer)
  end subroutine

  recursive subroutine JOGL10_jm_glViewport_4(this, j_x, j_y, j_width, j_height)
    class(JOGL10), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glViewport_4(j_x, j_y, j_width, j_height)
  end subroutine

  recursive subroutine JOGL10_jm_glBegin_1(this, j_i)
    class(JOGL10), target :: this
    integer(4), value :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glBegin_1(j_i)
  end subroutine

  recursive subroutine JOGL10_jm_glEnd_0(this)
    class(JOGL10), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glEnd_0()
  end subroutine

  recursive subroutine JOGL10_jm_glVertex3f_3(this, j_f, j_f2, j_f3)
    class(JOGL10), target :: this
    real(4), value :: j_f
    real(4), value :: j_f2
    real(4), value :: j_f3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glVertex3f_3(j_f, j_f2, j_f3)
  end subroutine

  recursive subroutine JOGL10_jm_glPolygonMode_2(this, j_i, j_i1)
    class(JOGL10), target :: this
    integer(4), value :: j_i
    integer(4), value :: j_i1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_gl10%jm_glPolygonMode_2(j_i, j_i1)
  end subroutine
end module JOGL10_m

