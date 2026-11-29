! Generated Code Do Not Modify
! package org.allbinary.graphics.opengles
module OpenGLLogUtil_m
  use JR_m
  use GL10_m
  use Image_m
  use OpenGLStrings_m
  use StringMaker_m
  use ForcedLogUtil_m
  use PreLogUtil_m
  implicit none

  type, extends(JObject) :: OpenGLLogUtil
    character(len=:), allocatable :: f_MAX_TEXTURE
    character(len=:), allocatable :: f_LOG_ERROR
    character(len=:), allocatable :: f_IMAGE
  contains
    procedure :: jm_logError_1 => OpenGLLogUtil_jm_logError_1
    procedure :: jm_logError_2 => OpenGLLogUtil_jm_logError_2
  end type

  class(OpenGLLogUtil), pointer, save :: OpenGLLogUtil_jcell_instance => null()
  logical, save :: OpenGLLogUtil_jset_instance = .false.

contains

  function OpenGLLogUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLLogUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLLogUtil)
      jresult => object
    end select
  end function

  function OpenGLLogUtil_jstatic_instance() result(jresult)
    class(OpenGLLogUtil), pointer :: jresult
    if (.not. OpenGLLogUtil_jset_instance) then
      OpenGLLogUtil_jset_instance = .true.
      OpenGLLogUtil_jcell_instance => OpenGLLogUtil_jnew_0()
    end if
    jresult => OpenGLLogUtil_jcell_instance
  end function

  subroutine OpenGLLogUtil_jsetstatic_instance(jvalue)
    class(OpenGLLogUtil), target, optional :: jvalue
    OpenGLLogUtil_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLLogUtil_jcell_instance => jvalue
    else
      OpenGLLogUtil_jcell_instance => null()
    end if
  end subroutine

  function OpenGLLogUtil_jnew_0() result(this)
    class(OpenGLLogUtil), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLLogUtil'
    this%f_MAX_TEXTURE = ''
    this%f_LOG_ERROR = ''
    this%f_IMAGE = ''
    this%f_MAX_TEXTURE = ' Max Texture Size: '
    this%f_LOG_ERROR = 'logError'
    this%f_IMAGE = ' Image: '
  end function

  recursive function OpenGLLogUtil_jm_getInstance_0() result(jresult)
    class(OpenGLLogUtil), pointer :: jresult
        jresult => OpenGLLogUtil_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLLogUtil_jm_logError_1(this, j_gl)
    class(OpenGLLogUtil), target :: this
    class(GL10), target, optional :: j_gl
    integer(4) :: j_error
    class(StringMaker), pointer :: j_stringBuffer
    integer(4), allocatable :: j_maxTextureSize(:)
    class(OpenGLStrings), pointer :: jtemp1
    class(OpenGLStrings), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_error = j_gl%jm_glGetError_0()
        if ((j_error /= GL10_jstatic_GL_NO_ERROR())) then
            j_stringBuffer => StringMaker_jnew_0()
            jtemp1 => OpenGLStrings_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_GL_ERROR_LABEL)
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_error)
            if ((j_error == 1281)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_MAX_TEXTURE)
                j_maxTextureSize = JR_newIntArray(1)
                call j_gl%jm_glGetIntegerv_3(GL10_jstatic_GL_MAX_TEXTURE_SIZE(), j_maxTextureSize, 0)
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_maxTextureSize((0) + 1))
            end if
            if ((j_error == 1280)) then
                jtemp2 => OpenGLStrings_jm_getInstance_0()
                call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, jtemp2%f_SET)
            else
                call ForcedLogUtil_jm_log_2(j_stringBuffer%jm_toString_0(), this)
            end if
        end if
  end subroutine

  recursive subroutine OpenGLLogUtil_jm_logError_2(this, j_gl, j_image)
    class(OpenGLLogUtil), target :: this
    class(GL10), target, optional :: j_gl
    class(Image), target, optional :: j_image
    integer(4) :: j_error
    class(StringMaker), pointer :: j_stringBuffer
    integer(4), allocatable :: j_maxTextureSize(:)
    class(OpenGLStrings), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_error = j_gl%jm_glGetError_0()
        if ((j_error /= GL10_jstatic_GL_NO_ERROR())) then
            j_stringBuffer => StringMaker_jnew_0()
            jtemp3 => OpenGLStrings_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_GL_ERROR_LABEL)
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_error)
            if ((j_error == 1281)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_MAX_TEXTURE)
                j_maxTextureSize = JR_newIntArray(1)
                call j_gl%jm_glGetIntegerv_3(GL10_jstatic_GL_MAX_TEXTURE_SIZE(), j_maxTextureSize, 0)
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_maxTextureSize((0) + 1))
            end if
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_IMAGE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_image%jm_toString_0())
            call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, this%f_LOG_ERROR)
        end if
  end subroutine
end module OpenGLLogUtil_m

