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
! package org.allbinary.image.opengles
module OpenGLESGL11VBOImage_m
  use JR_m
  use ByteBuffer_m
  use ByteOrder_m
  use FloatBuffer_m
  use GL_m
  use GL10_m
  use Image_m
  use OpenGLLogUtil_m
  use DisplayInfoSingleton_m
  use GLUtil_m
  use PlatformBitmapBaseFactory_m
  use PlatformTextureBaseFactory_m
  use OpenGLESImage_m
  implicit none

  type, extends(OpenGLESImage) :: OpenGLESGL11VBOImage
    class(GLUtil), pointer :: f_glUtil => null()
    class(FloatBuffer), pointer :: f_textureVertexFloatBuffer => null()
    real(4), allocatable :: f_regionRectangleFloatArray(:)
    class(FloatBuffer), pointer :: f_regionRectangleVertexFloatBuffer => null()
    real(4), allocatable :: f_regionTextureRectangleFloatArray(:)
    class(FloatBuffer), pointer :: f_regionTextureVertexFloatBuffer => null()
  contains
    procedure :: jm_initVertices_0 => OpenGLESGL11VBOImage_jm_initVertices_0
    procedure :: jm_set_1 => OpenGLESGL11VBOImage_jm_set_1
    procedure :: jm_drawRegion_9 => OpenGLESGL11VBOImage_jm_drawRegion_9
    procedure :: jm_draw_4 => OpenGLESGL11VBOImage_jm_draw_4
  end type


contains

  function OpenGLESGL11VBOImage_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESGL11VBOImage), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESGL11VBOImage)
      jresult => object
    end select
  end function

  recursive function OpenGLESGL11VBOImage_jnew_3(j_image, j_bitmapFactory, j_textureFactory) result(this)
    class(Image), target, optional :: j_image
    class(PlatformBitmapBaseFactory), target, optional :: j_bitmapFactory
    class(PlatformTextureBaseFactory), target, optional :: j_textureFactory
    class(OpenGLESGL11VBOImage), pointer :: this
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OpenGLESGL11VBOImage'
    this%f_glUtil => GLUtil_jm_getInstance_0()
    jtemp2 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 2))
    jtemp1 => jtemp2%jm_order_1(ByteOrder_jm_nativeOrder_0())
    this%f_textureVertexFloatBuffer => jtemp1%jm_asFloatBuffer_0()
    this%f_regionRectangleFloatArray = [real(4) :: 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
    jtemp5 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 3))
    jtemp4 => jtemp5%jm_order_1(ByteOrder_jm_nativeOrder_0())
    this%f_regionRectangleVertexFloatBuffer => jtemp4%jm_asFloatBuffer_0()
    this%f_regionTextureRectangleFloatArray = JR_newFloatArray(8)
    jtemp7 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 2))
    jtemp6 => jtemp7%jm_order_1(ByteOrder_jm_nativeOrder_0())
    this%f_regionTextureVertexFloatBuffer => jtemp6%jm_asFloatBuffer_0()
        continue ! super()
        call this%jm_initVertices_0()
        jdiscardRef => this%f_regionRectangleVertexFloatBuffer%jm_put_1(this%f_regionRectangleFloatArray)
        jdiscardRef => this%f_regionTextureVertexFloatBuffer%jm_put_1(this%f_regionTextureRectangleFloatArray)
  end function

  recursive subroutine OpenGLESGL11VBOImage_jm_initVertices_0(this)
    class(OpenGLESGL11VBOImage), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(0.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(1.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(1.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(1.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(0.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(0.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(1.0)
        jdiscardRef => this%f_textureVertexFloatBuffer%jm_put_1(0.0)
        call this%f_textureVertexFloatBuffer%jm_rewind_0()
  end subroutine

  recursive subroutine OpenGLESGL11VBOImage_jm_set_1(this, j_gl)
    class(OpenGLESGL11VBOImage), target :: this
    class(GL), target, optional :: j_gl
    class(GL10), pointer :: j_gl10
    class(OpenGLLogUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_gl10 => GL10_jcast(j_gl)
        if (this%OpenGLESImage%jm_initTexture_1(j_gl10)) then
            call this%f_textureFactory%jm_load_6(j_gl10, GL10_jstatic_GL_TEXTURE_2D(), 0, this, 0, .true.)
            call j_gl10%jm_glDisable_1(GL10_jstatic_GL_TEXTURE_2D())
            jtemp3 => OpenGLLogUtil_jm_getInstance_0()
            call jtemp3%jm_logError_2(j_gl10, this)
        end if
  end subroutine

  recursive subroutine OpenGLESGL11VBOImage_jm_drawRegion_9(this, j_gl, j_viewHeight, j_x_src, j_y_src, j_width, j_height, j_x, j_y, j_z)
    class(OpenGLESGL11VBOImage), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_viewHeight
    real(4), value :: j_x_src
    real(4), value :: j_y_src
    real(4), value :: j_width
    real(4), value :: j_height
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
        this%f_regionRectangleFloatArray((0) + 1) = real(j_x, 4)
        this%f_regionRectangleFloatArray((7) + 1) = real((j_viewHeight - j_y), 4)
        this%f_regionRectangleFloatArray((1) + 1) = (this%f_regionRectangleFloatArray((7) + 1) - j_height)
        this%f_regionRectangleFloatArray((3) + 1) = (real(j_x, 4) + j_width)
        this%f_regionRectangleFloatArray((4) + 1) = this%f_regionRectangleFloatArray((1) + 1)
        this%f_regionRectangleFloatArray((6) + 1) = real(j_x, 4)
        this%f_regionRectangleFloatArray((9) + 1) = this%f_regionRectangleFloatArray((3) + 1)
        this%f_regionRectangleFloatArray((10) + 1) = this%f_regionRectangleFloatArray((7) + 1)
        this%f_regionTextureRectangleFloatArray((0) + 1) = (j_x_src / real(this%jm_getWidth_0(), 4))
        this%f_regionTextureRectangleFloatArray((1) + 1) = (((j_y_src + j_height)) / real(this%jm_getHeight_0(), 4))
        this%f_regionTextureRectangleFloatArray((2) + 1) = (((j_x_src + j_width)) / real(this%jm_getWidth_0(), 4))
        this%f_regionTextureRectangleFloatArray((3) + 1) = this%f_regionTextureRectangleFloatArray((1) + 1)
        this%f_regionTextureRectangleFloatArray((4) + 1) = this%f_regionTextureRectangleFloatArray((0) + 1)
        this%f_regionTextureRectangleFloatArray((5) + 1) = (j_y_src / real(this%jm_getHeight_0(), 4))
        this%f_regionTextureRectangleFloatArray((6) + 1) = this%f_regionTextureRectangleFloatArray((2) + 1)
        this%f_regionTextureRectangleFloatArray((7) + 1) = this%f_regionTextureRectangleFloatArray((5) + 1)
        jdiscardRef => this%f_glUtil%jm_position_2(this%f_regionRectangleVertexFloatBuffer, 0)
        call j_gl%jm_glVertexPointer_4(3, GL10_jstatic_GL_FLOAT(), 0, this%f_regionRectangleVertexFloatBuffer)
        call j_gl%jm_glEnableClientState_1(GL10_jstatic_GL_VERTEX_ARRAY())
        call j_gl%jm_glEnable_1(GL10_jstatic_GL_TEXTURE_2D())
        call j_gl%jm_glBindTexture_2(GL10_jstatic_GL_TEXTURE_2D(), this%f_openGLESImageProperties%f_textureID)
        call j_gl%jm_glEnableClientState_1(GL10_jstatic_GL_TEXTURE_COORD_ARRAY())
        jdiscardRef => this%f_glUtil%jm_position_2(this%f_regionTextureVertexFloatBuffer, 0)
        call j_gl%jm_glTexCoordPointer_4(2, GL10_jstatic_GL_FLOAT(), 0, this%f_regionTextureVertexFloatBuffer)
        call j_gl%jm_glDrawArrays_3(GL10_jstatic_GL_TRIANGLE_STRIP(), 0, 4)
        call j_gl%jm_glDisableClientState_1(GL10_jstatic_GL_VERTEX_ARRAY())
        call j_gl%jm_glDisableClientState_1(GL10_jstatic_GL_TEXTURE_COORD_ARRAY())
        call j_gl%jm_glDisable_1(GL10_jstatic_GL_TEXTURE_2D())
  end subroutine

  recursive subroutine OpenGLESGL11VBOImage_jm_draw_4(this, j_gl, j_x, j_y, j_z)
    class(OpenGLESGL11VBOImage), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(DisplayInfoSingleton), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_regionRectangleFloatArray((0) + 1) = real(j_x, 4)
        jtemp8 => DisplayInfoSingleton_jm_getInstance_0()
        this%f_regionRectangleFloatArray((7) + 1) = real(((jtemp8%jm_getLastHeight_0() - j_y)), 4)
        this%f_regionRectangleFloatArray((1) + 1) = (this%f_regionRectangleFloatArray((7) + 1) - real(this%jm_getHeight_0(), 4))
        this%f_regionRectangleFloatArray((3) + 1) = real(((j_x + this%jm_getWidth_0())), 4)
        this%f_regionRectangleFloatArray((4) + 1) = this%f_regionRectangleFloatArray((1) + 1)
        this%f_regionRectangleFloatArray((6) + 1) = real(j_x, 4)
        this%f_regionRectangleFloatArray((9) + 1) = this%f_regionRectangleFloatArray((3) + 1)
        this%f_regionRectangleFloatArray((10) + 1) = this%f_regionRectangleFloatArray((7) + 1)
        jdiscardRef => this%f_glUtil%jm_position_2(this%f_regionRectangleVertexFloatBuffer, 0)
        call j_gl%jm_glVertexPointer_4(3, GL10_jstatic_GL_FLOAT(), 0, this%f_regionRectangleVertexFloatBuffer)
        call j_gl%jm_glEnableClientState_1(GL10_jstatic_GL_VERTEX_ARRAY())
        call j_gl%jm_glEnable_1(GL10_jstatic_GL_TEXTURE_2D())
        call j_gl%jm_glBindTexture_2(GL10_jstatic_GL_TEXTURE_2D(), this%f_openGLESImageProperties%f_textureID)
        call j_gl%jm_glEnableClientState_1(GL10_jstatic_GL_TEXTURE_COORD_ARRAY())
        jdiscardRef => this%f_glUtil%jm_position_2(this%f_textureVertexFloatBuffer, 0)
        call j_gl%jm_glTexCoordPointer_4(2, GL10_jstatic_GL_FLOAT(), 0, this%f_textureVertexFloatBuffer)
        call j_gl%jm_glDrawArrays_3(GL10_jstatic_GL_TRIANGLE_STRIP(), 0, 4)
        call j_gl%jm_glDisableClientState_1(GL10_jstatic_GL_VERTEX_ARRAY())
        call j_gl%jm_glDisableClientState_1(GL10_jstatic_GL_TEXTURE_COORD_ARRAY())
        call j_gl%jm_glDisable_1(GL10_jstatic_GL_TEXTURE_2D())
  end subroutine
end module OpenGLESGL11VBOImage_m

