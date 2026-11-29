! Generated Code Do Not Modify
! package org.platform.opengl
module OpenGLGLUUtils_m
  use JR_m
  use ByteBuffer_m
  use GL10_m
  use OpenGLBitmap_m
  use OpenGLESImage_m
  implicit none

  type, extends(JObject) :: OpenGLGLUUtils
  contains
    procedure :: jm_makeByteBuffer_2 => OpenGLGLUUtils_jm_makeByteBuffer_2
    procedure :: jm_texImage2D_8 => OpenGLGLUUtils_jm_texImage2D_8
    procedure :: jm_texImage2D_8b => OpenGLGLUUtils_jm_texImage2D_8b
  end type

  class(OpenGLGLUUtils), pointer, save :: OpenGLGLUUtils_jcell_instance => null()
  logical, save :: OpenGLGLUUtils_jset_instance = .false.

contains

  function OpenGLGLUUtils_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLGLUUtils), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLGLUUtils)
      jresult => object
    end select
  end function

  function OpenGLGLUUtils_jstatic_instance() result(jresult)
    class(OpenGLGLUUtils), pointer :: jresult
    if (.not. OpenGLGLUUtils_jset_instance) then
      OpenGLGLUUtils_jset_instance = .true.
      OpenGLGLUUtils_jcell_instance => OpenGLGLUUtils_jnew_0()
    end if
    jresult => OpenGLGLUUtils_jcell_instance
  end function

  subroutine OpenGLGLUUtils_jsetstatic_instance(jvalue)
    class(OpenGLGLUUtils), target, optional :: jvalue
    OpenGLGLUUtils_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLGLUUtils_jcell_instance => jvalue
    else
      OpenGLGLUUtils_jcell_instance => null()
    end if
  end subroutine

  function OpenGLGLUUtils_jnew_0() result(this)
    class(OpenGLGLUUtils), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLGLUUtils'
  end function

  recursive function OpenGLGLUUtils_jm_getInstance_0() result(jresult)
    class(OpenGLGLUUtils), pointer :: jresult
        jresult => OpenGLGLUUtils_jstatic_instance()
        return
  end function

  recursive function OpenGLGLUUtils_jm_makeByteBuffer_2(this, j_bmp, j_flip) result(jresult)
    class(OpenGLGLUUtils), target :: this
    class(OpenGLBitmap), target, optional :: j_bmp
    logical, value :: j_flip
    class(ByteBuffer), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine OpenGLGLUUtils_jm_texImage2D_8(this, j_gl, j_glVersion, j_target, j_level, j_generateMipMap, j_openGLESImage, j_border, j_flip)
    class(OpenGLGLUUtils), target :: this
    class(GL10), target, optional :: j_gl
    character(len=*), intent(in) :: j_glVersion
    integer(4), value :: j_target
    integer(4), value :: j_level
    logical, value :: j_generateMipMap
    class(OpenGLESImage), target, optional :: j_openGLESImage
    integer(4), value :: j_border
    logical, value :: j_flip
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLGLUUtils_jm_texImage2D_8b(this, j_gl, j_glVersion, j_target, j_level, j_generateMipMap, j_bitmap, j_border, j_flip)
    class(OpenGLGLUUtils), target :: this
    class(GL10), target, optional :: j_gl
    character(len=*), intent(in) :: j_glVersion
    integer(4), value :: j_target
    integer(4), value :: j_level
    logical, value :: j_generateMipMap
    class(OpenGLBitmap), target, optional :: j_bitmap
    integer(4), value :: j_border
    logical, value :: j_flip
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module OpenGLGLUUtils_m

