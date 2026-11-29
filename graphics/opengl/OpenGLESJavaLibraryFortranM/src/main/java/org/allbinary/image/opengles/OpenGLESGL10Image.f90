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
module OpenGLESGL10Image_m
  use JR_m
  use ByteBuffer_m
  use ByteOrder_m
  use FloatBuffer_m
  use GL_m
  use GL10_m
  use Image_m
  use DisplayInfoSingleton_m
  use OpenGLLogUtil_m
  use GLUtil_m
  use PlatformBitmapBaseFactory_m
  use PlatformTextureBaseFactory_m
  use OpenGLESImage_m
  use OpenGLESImageDraw_m
  use OpenGLESImageProperties_m
  use OpenGLESImageProcessor_m
  implicit none

  type, extends(OpenGLESImage) :: OpenGLESGL10Image
    class(FloatBuffer), pointer :: f_textureVertexFloatBuffer => null()
    class(OpenGLESImageDraw), pointer :: f_realOpenGLESImageDraw => null()
    class(OpenGLESImageDraw), pointer :: f_openGLESImageDraw => null()
  contains
    procedure :: jm_initVertices_0 => OpenGLESGL10Image_jm_initVertices_0
    procedure :: jm_set_1 => OpenGLESGL10Image_jm_set_1
    procedure :: jm_drawRegion_9 => OpenGLESGL10Image_jm_drawRegion_9
    procedure :: jm_draw_4 => OpenGLESGL10Image_jm_draw_4
  end type


contains

  function OpenGLESGL10Image_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESGL10Image), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESGL10Image)
      jresult => object
    end select
  end function

  recursive function OpenGLESGL10Image_jnew_3(j_image, j_bitmapFactory, j_textureFactory) result(this)
    class(Image), target, optional :: j_image
    class(PlatformBitmapBaseFactory), target, optional :: j_bitmapFactory
    class(PlatformTextureBaseFactory), target, optional :: j_textureFactory
    class(OpenGLESGL10Image), pointer :: this
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OpenGLESGL10Image'
    jtemp2 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 2))
    jtemp1 => jtemp2%jm_order_1(ByteOrder_jm_nativeOrder_0())
    this%f_textureVertexFloatBuffer => jtemp1%jm_asFloatBuffer_0()
    jtemp4 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 2))
        jtemp6 => ByteBuffer_jm_allocateDirect_1(((4 * 4) * 3))
        jtemp3 => jtemp4%jm_order_1(ByteOrder_jm_nativeOrder_0())
        jtemp5 => jtemp6%jm_order_1(ByteOrder_jm_nativeOrder_0())
        this%f_realOpenGLESImageDraw => OpenGLESImageDraw_jnew_0()
    this%f_openGLESImageDraw => OpenGLESImageDraw_jm_getInstance_0()
        continue ! super()
        call this%jm_initVertices_0()
  end function

  recursive subroutine OpenGLESGL10Image_jm_initVertices_0(this)
    class(OpenGLESGL10Image), target :: this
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

  recursive subroutine OpenGLESGL10Image_jm_set_1(this, j_gl)
    class(OpenGLESGL10Image), target :: this
    class(GL), target, optional :: j_gl
    class(GL10), pointer :: j_gl10
    class(OpenGLLogUtil), pointer :: jtemp7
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
            this%f_openGLESImageDraw => this%f_realOpenGLESImageDraw
            jtemp7 => OpenGLLogUtil_jm_getInstance_0()
            call jtemp7%jm_logError_2(j_gl10, this)
        end if
  end subroutine

  recursive subroutine OpenGLESGL10Image_jm_drawRegion_9(this, j_gl, j_viewHeight, j_x_src, j_y_src, j_width, j_height, j_x, j_y, j_z)
    class(OpenGLESGL10Image), target :: this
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
        call this%f_openGLESImageDraw%jm_drawRegion_9(j_gl, j_viewHeight, j_x_src, j_y_src, j_width, j_height, j_x, j_y, j_z)
  end subroutine

  recursive subroutine OpenGLESGL10Image_jm_draw_4(this, j_gl, j_x, j_y, j_z)
    class(OpenGLESGL10Image), target :: this
    class(GL10), target, optional :: j_gl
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
        call this%f_openGLESImageDraw%jm_draw_4(j_gl, j_x, j_y, j_z)
  end subroutine
end module OpenGLESGL10Image_m

