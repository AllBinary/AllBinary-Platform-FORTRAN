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
module OpenGLESGL11ExtImage_m
  use JR_m
  use GL_m
  use GL10_m
  use GL11_m
  use GL11Ext_m
  use Image_m
  use DisplayInfoSingleton_m
  use DisplayChangeEvent_m
  use OpenGLLogUtil_m
  use LogUtil_m
  use PlatformBitmapBaseFactory_m
  use PlatformTextureBaseFactory_m
  use OpenGLESImage_m
  implicit none

  type, extends(OpenGLESImage) :: OpenGLESGL11ExtImage
    integer(4) :: f_a = 0
    integer(4), allocatable :: f_rectangle(:)
  contains
    procedure :: jm_onDisplayChangeEvent_1 => OpenGLESGL11ExtImage_jm_onDisplayChangeEvent_1
    procedure :: jm_set_1 => OpenGLESGL11ExtImage_jm_set_1
    procedure :: jm_draw_4 => OpenGLESGL11ExtImage_jm_draw_4
  end type


contains

  function OpenGLESGL11ExtImage_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESGL11ExtImage), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESGL11ExtImage)
      jresult => object
    end select
  end function

  recursive function OpenGLESGL11ExtImage_jnew_3(j_image, j_bitmapFactory, j_textureFactory) result(this)
    class(Image), target, optional :: j_image
    class(PlatformBitmapBaseFactory), target, optional :: j_bitmapFactory
    class(PlatformTextureBaseFactory), target, optional :: j_textureFactory
    class(OpenGLESGL11ExtImage), pointer :: this
    class(DisplayInfoSingleton), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OpenGLESGL11ExtImage'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        jtemp1 => DisplayInfoSingleton_jm_getInstance_0()
        call this%jm_onDisplayChangeEvent_1(jtemp1%f_displayChangeEvent)
        this%f_rectangle = [integer(4) :: 0, this%jm_getHeight_0(), this%jm_getWidth_0(), (-this%jm_getHeight_0())]
  end function

  recursive subroutine OpenGLESGL11ExtImage_jm_onDisplayChangeEvent_1(this, j_displayChangeEvent)
    class(OpenGLESGL11ExtImage), target :: this
    class(DisplayChangeEvent), target, optional :: j_displayChangeEvent
    class(DisplayInfoSingleton), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onResize')
            jtemp2 => DisplayInfoSingleton_jm_getInstance_0()
            this%f_a = (jtemp2%jm_getLastHeight_0() - this%jm_getHeight_0())
  end subroutine

  recursive subroutine OpenGLESGL11ExtImage_jm_set_1(this, j_gl)
    class(OpenGLESGL11ExtImage), target :: this
    class(GL), target, optional :: j_gl
    class(GL11), pointer :: j_gl11
    class(DisplayInfoSingleton), pointer :: jtemp3
    class(OpenGLLogUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => DisplayInfoSingleton_jm_getInstance_0()
        call this%jm_onDisplayChangeEvent_1(jtemp3%f_displayChangeEvent)
        j_gl11 => GL11_jcast(j_gl)
        if (this%OpenGLESImage%jm_initTexture_1(j_gl11)) then
            call this%f_textureFactory%jm_load_6(j_gl11, GL10_jstatic_GL_TEXTURE_2D(), 0, this, 0, .true.)
            call j_gl11%jm_glTexParameteriv_4(GL10_jstatic_GL_TEXTURE_2D(), GL11Ext_jstatic_GL_TEXTURE_CROP_RECT_OES(), this%f_rectangle, 0)
            call j_gl11%jm_glDisable_1(GL10_jstatic_GL_TEXTURE_2D())
            jtemp4 => OpenGLLogUtil_jm_getInstance_0()
            call jtemp4%jm_logError_2(j_gl11, this)
        end if
  end subroutine

  recursive subroutine OpenGLESGL11ExtImage_jm_draw_4(this, j_gl, j_x, j_y, j_z)
    class(OpenGLESGL11ExtImage), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(GL11Ext), pointer :: j_gl11Ext
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_gl%jm_glEnable_1(GL10_jstatic_GL_TEXTURE_2D())
        call j_gl%jm_glBindTexture_2(GL10_jstatic_GL_TEXTURE_2D(), this%f_openGLESImageProperties%f_textureID)
        j_gl11Ext => GL11Ext_jcast(j_gl)
        call j_gl11Ext%jm_glDrawTexfOES_5(real(j_x, 4), real(((this%f_a - j_y)), 4), real(j_z, 4), real(this%jm_getWidth_0(), 4), real(this%jm_getHeight_0(), 4))
        call j_gl%jm_glDisable_1(GL10_jstatic_GL_TEXTURE_2D())
  end subroutine
end module OpenGLESGL11ExtImage_m

