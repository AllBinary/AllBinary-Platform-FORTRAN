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
! package org.allbinary.graphics.opengles
module OpenGLCapabilities_m
  use JR_m
  use GL10_m
  use GL11_m
  use AndroidUtil_m
  use OpenGLESGL10ImageFactory_m
  use OpenGLESGL11VBOImageFactory_m
  use OpenGLImageSpecificFactory_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CommonSeps_m
  use CommonStrings_m
  use StringMaker_m
  use StringUtil_m
  use Tokenizer_m
  use PreLogUtil_m
  use Features_m
  use LogUtil_m
  use Integer_m
  use OpenGLFeatureFactory_m
  use OpenGLFeature_m
  use String_m
  implicit none

  type, extends(JObject) :: OpenGLCapabilities
    class(LogUtil), pointer :: f_logUtil => null()
    logical :: f_CUSTOM_GL_SURFACE_VIEW = .false.
    class(StringUtil), pointer :: f_stringUtil => null()
    logical :: f_initialized = .false.
    character(len=:), allocatable :: f_glVersionString
    character(len=:), allocatable :: f_glShaderVersionString
    integer(4) :: f_shaderVersion = 0
    character(len=:), allocatable :: f_glRenderer
    character(len=:), allocatable :: f_glVendor
    character(len=:), allocatable :: f_glExtensions
    logical :: f_possiblyAccelerated = .false.
    character(len=:), allocatable :: f_acceleratedString
    integer(4) :: f_maxTextureSize = 0
    character(len=:), allocatable :: f_VERSION_1_0
    character(len=:), allocatable :: f_VERSION_1_1
    character(len=:), allocatable :: f_VERSION_2_0
    character(len=:), allocatable :: f_VERSION_3_0
    character(len=:), allocatable :: f_VERSION_3_1
    character(len=:), allocatable :: f_VERSION_3_2
    character(len=:), allocatable :: f_VERSION_HIGHER_THAN_EXISTS
    character(len=:), allocatable :: f_VERSION_UNK
    character(len=:), allocatable :: f_GL_EXT_GPU_SHADER_100
    character(len=:), allocatable :: f_GL_EXT_GPU_SHADER4
    character(len=:), allocatable :: f_glVersion
    character(len=:), allocatable :: f_glInstanceVersion
    logical :: f_glExtensionDrawTexture = .false.
    logical :: f_glThreedDrawTexture = .false.
    logical :: f_glExtensionGPUShader4 = .false.
    logical :: f_glExtensionGPUShader100 = .false.
    logical :: f_vertexBufferObjectSupport = .false.
  contains
    procedure :: jm_isInitialized_0 => OpenGLCapabilities_jm_isInitialized_0
    procedure :: jm_requireInitialization_0 => OpenGLCapabilities_jm_requireInitialization_0
    procedure :: jm_initCapabilities_1 => OpenGLCapabilities_jm_initCapabilities_1
    procedure :: jm_isExtension_1 => OpenGLCapabilities_jm_isExtension_1
    procedure :: jm_isGlExtensionDrawTexture_0 => OpenGLCapabilities_jm_isGlExtensionDrawTexture_0
    procedure :: jm_isGlExtensionGPUShader100_0 => OpenGLCapabilities_jm_isGlExtensionGPUShader100_0
    procedure :: jm_isGlExtensionGPUShader4_0 => OpenGLCapabilities_jm_isGlExtensionGPUShader4_0
    procedure :: jm_getGlVersion_0 => OpenGLCapabilities_jm_getGlVersion_0
    procedure :: jm_getGlVersionString_0 => OpenGLCapabilities_jm_getGlVersionString_0
    procedure :: jm_getGlShaderVersion_0 => OpenGLCapabilities_jm_getGlShaderVersion_0
    procedure :: jm_isGlThreedDrawTexture_0 => OpenGLCapabilities_jm_isGlThreedDrawTexture_0
    procedure :: jm_getGlRenderer_0 => OpenGLCapabilities_jm_getGlRenderer_0
    procedure :: jm_isVertexBufferObjectSupport_0 => OpenGLCapabilities_jm_isVertexBufferObjectSupport_0
    procedure :: jm_isTextureSizeValid_1 => OpenGLCapabilities_jm_isTextureSizeValid_1
    procedure :: jm_toString_0 => OpenGLCapabilities_jm_toString_0
  end type

  class(OpenGLCapabilities), pointer, save :: OpenGLCapabilities_jcell_instance => null()
  logical, save :: OpenGLCapabilities_jset_instance = .false.

contains

  function OpenGLCapabilities_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLCapabilities), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLCapabilities)
      jresult => object
    end select
  end function

  function OpenGLCapabilities_jstatic_instance() result(jresult)
    class(OpenGLCapabilities), pointer :: jresult
    if (.not. OpenGLCapabilities_jset_instance) then
      OpenGLCapabilities_jset_instance = .true.
      OpenGLCapabilities_jcell_instance => OpenGLCapabilities_jnew_0()
    end if
    jresult => OpenGLCapabilities_jcell_instance
  end function

  subroutine OpenGLCapabilities_jsetstatic_instance(jvalue)
    class(OpenGLCapabilities), target, optional :: jvalue
    OpenGLCapabilities_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLCapabilities_jcell_instance => jvalue
    else
      OpenGLCapabilities_jcell_instance => null()
    end if
  end subroutine

  recursive function OpenGLCapabilities_jnew_0() result(this)
    class(OpenGLCapabilities), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLCapabilities'
    this%f_glVersionString = ''
    this%f_glShaderVersionString = ''
    this%f_glRenderer = ''
    this%f_glVendor = ''
    this%f_glExtensions = ''
    this%f_acceleratedString = ''
    this%f_VERSION_1_0 = ''
    this%f_VERSION_1_1 = ''
    this%f_VERSION_2_0 = ''
    this%f_VERSION_3_0 = ''
    this%f_VERSION_3_1 = ''
    this%f_VERSION_3_2 = ''
    this%f_VERSION_HIGHER_THAN_EXISTS = ''
    this%f_VERSION_UNK = ''
    this%f_GL_EXT_GPU_SHADER_100 = ''
    this%f_GL_EXT_GPU_SHADER4 = ''
    this%f_glVersion = ''
    this%f_glInstanceVersion = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_CUSTOM_GL_SURFACE_VIEW = .true.
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_initialized = .false.
    this%f_glVersionString = this%f_stringUtil%f_EMPTY_STRING
    this%f_glShaderVersionString = this%f_stringUtil%f_EMPTY_STRING
    this%f_shaderVersion = 0
    this%f_glRenderer = this%f_stringUtil%f_EMPTY_STRING
    this%f_glVendor = this%f_stringUtil%f_EMPTY_STRING
    this%f_glExtensions = this%f_stringUtil%f_EMPTY_STRING
    
    this%f_acceleratedString = this%f_stringUtil%f_EMPTY_STRING
    this%f_maxTextureSize = 64
    this%f_VERSION_1_0 = '1.0'
    this%f_VERSION_1_1 = '1.1'
    this%f_VERSION_2_0 = '2.0'
    this%f_VERSION_3_0 = '3.0'
    this%f_VERSION_3_1 = '3.1'
    this%f_VERSION_3_2 = '3.2'
    this%f_VERSION_HIGHER_THAN_EXISTS = '999.999'
    this%f_VERSION_UNK = 'Unk'
    this%f_GL_EXT_GPU_SHADER_100 = 'GL_ARB_shading_language_100'
    this%f_GL_EXT_GPU_SHADER4 = 'GL_EXT_gpu_shader4'
    this%f_glVersion = this%f_glVersionString
    this%f_glInstanceVersion = this%f_VERSION_UNK
    
    
    
    
    
        continue
  end function

  recursive function OpenGLCapabilities_jm_getInstance_0() result(jresult)
    class(OpenGLCapabilities), pointer :: jresult
        jresult => OpenGLCapabilities_jstatic_instance()
        return
  end function

  recursive function OpenGLCapabilities_jm_isInitialized_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
        jresult = this%f_initialized
        return
  end function

  recursive subroutine OpenGLCapabilities_jm_requireInitialization_0(this)
    class(OpenGLCapabilities), target :: this
    continue
  end subroutine

  recursive subroutine OpenGLCapabilities_jm_initCapabilities_1(this, j_gl)
    class(OpenGLCapabilities), target :: this
    class(GL10), target, optional :: j_gl
    character(len=:), allocatable :: j_METHOD_NAME
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: j_openGLFeatureFactory
    class(OpenGLImageSpecificFactory), pointer :: j_openGLImageSpecificFactory
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_GL_SHADING_LANGUAGE_VERSION
    integer(4) :: j_startIndex
    class(CommonStrings), pointer :: j_commonStrings
    class(StringUtil), pointer :: j_stringUtil
    integer(4), allocatable :: j_maxTextureSizeArray(:)
    class(CommonSeps), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    character(len=:), allocatable :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    logical :: jsc_N74525
    logical :: jsc_N76405
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_METHOD_NAME = 'initGLCapabilities'
        continue ! try
            j_features => Features_jm_getInstance_0()
            j_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
            j_openGLImageSpecificFactory => OpenGLImageSpecificFactory_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            this%f_glVersionString = j_gl%jm_glGetString_1(GL10_jstatic_GL_VERSION())
            j_GL_SHADING_LANGUAGE_VERSION = int(z'8b8c', 4)
            this%f_glShaderVersionString = j_gl%jm_glGetString_1(j_GL_SHADING_LANGUAGE_VERSION)
            if (.false.) then
                this%f_glShaderVersionString = this%f_stringUtil%f_EMPTY_STRING
            end if
            continue ! try
                jsc_N74525 = .true.
                if (jsc_N74525) then
                    jsc_N74525 = (JR_indexOf(this%f_glShaderVersionString, iachar('.')) >= 0)
                end if
                if (jsc_N74525) then
                    j_startIndex = JR_lastIndexOf(this%f_glShaderVersionString, iachar(' '))
                    if ((j_startIndex >= 0)) then
                        this%f_glShaderVersionString = JR_substring(this%f_glShaderVersionString, (j_startIndex + 1))
                    end if
                    jtemp1 => CommonSeps_jm_getInstance_0()
                    jtemp2 => StringUtil_jm_getInstance_0()
                    this%f_shaderVersion = Integer_jm_parseInt_1(JR_replace(this%f_glShaderVersionString, jtemp1%f_PERIOD, jtemp2%f_EMPTY_STRING))
                end if
            this%f_glRenderer = j_gl%jm_glGetString_1(GL10_jstatic_GL_RENDERER())
            this%f_glVendor = j_gl%jm_glGetString_1(GL10_jstatic_GL_VENDOR())
            this%f_glExtensions = j_gl%jm_glGetString_1(GL10_jstatic_GL_EXTENSIONS())
            if ((JR_indexOf(this%f_glExtensions, this%f_GL_EXT_GPU_SHADER_100) >= 0)) then
                this%f_glExtensionGPUShader100 = .true.
            else
                this%f_glExtensionGPUShader100 = .false.
            end if
            if ((JR_indexOf(this%f_glExtensions, this%f_GL_EXT_GPU_SHADER4) >= 0)) then
                this%f_glExtensionGPUShader4 = .true.
            else
                this%f_glExtensionGPUShader4 = .false.
            end if
            if (.false.) then
                this%f_glRenderer = this%f_stringUtil%f_EMPTY_STRING
            end if
            jtemp3 = JR_toLowerCase(this%f_glRenderer)
            if ((JR_indexOf(jtemp3, 'pixelflinger') >= 0)) then
                this%f_acceleratedString = ('Probably Not for ' // this%f_glRenderer)
                this%f_possiblyAccelerated = .false.
            else
                this%f_acceleratedString = ('Probably for ' // this%f_glRenderer)
                this%f_possiblyAccelerated = .true.
            end if
            this%f_glExtensionDrawTexture = .false.
            if (.false.) then
                this%f_glVersionString = this%f_stringUtil%f_EMPTY_STRING
                this%f_glVersion = this%f_VERSION_UNK
            else if ((JR_indexOf(this%f_glVersionString, ' 1.0') >= 0)) then
                this%f_glVersion = this%f_VERSION_1_0
            else if ((JR_indexOf(this%f_glVersionString, ' 1.1') >= 0)) then
                this%f_glVersion = this%f_VERSION_1_1
            else
                this%f_glVersion = this%f_VERSION_UNK
            end if
            if ((JR_className(j_gl) == 'GL11')) then
                this%f_glInstanceVersion = this%f_VERSION_1_1
            else if ((JR_className(j_gl) == 'GL10')) then
                this%f_glInstanceVersion = this%f_VERSION_1_0
            end if
            if (.false.) then
                this%f_glVendor = this%f_stringUtil%f_EMPTY_STRING
            end if
            if (.false.) then
                this%f_glExtensions = this%f_stringUtil%f_EMPTY_STRING
            end if
            if (this%f_possiblyAccelerated) then
                jtemp8 => StringMaker_jnew_0()
                jtemp7 => jtemp8%jm_append_1('VBO:?')
                jtemp6 => jtemp7%jm_appendboolean_1((JR_strEquals(this%f_glInstanceVersion, this%f_VERSION_1_1)))
                jtemp5 => jtemp6%jm_append_1('||')
                jtemp4 => jtemp5%jm_appendboolean_1(this%jm_isExtension_1(j_openGLFeatureFactory%f_OPENGL_VERTEX_BUFFER_OBJECT))
                call PreLogUtil_jm_put_3(jtemp4%jm_toString_0(), this, j_METHOD_NAME)
                jsc_N76405 = JR_strEquals(this%f_glInstanceVersion, this%f_VERSION_1_1)
                if (.not. jsc_N76405) then
                    jsc_N76405 = this%jm_isExtension_1(j_openGLFeatureFactory%f_OPENGL_VERTEX_BUFFER_OBJECT)
                end if
                if ((jsc_N76405)) then
                    if (AndroidUtil_jm_isAndroid_0()) then
                        call PreLogUtil_jm_put_3('VBO implementation was detected, but disabled by default for Android', this, j_METHOD_NAME)
                    else
                        call PreLogUtil_jm_put_3('VBO implementation was detected, but disabled for now', this, j_METHOD_NAME)
                    end if
                end if
            end if
            j_stringUtil => StringUtil_jm_getInstance_0()
            if (j_features%jm_isDefault_1(j_openGLFeatureFactory%f_OPENGL_AUTO_SELECT)) then
                if (this%f_vertexBufferObjectSupport) then
                    call j_openGLImageSpecificFactory%jm_setImageFactory_1(OpenGLESGL11VBOImageFactory_jnew_0())
                else
                    jdiscardRef => j_stringBuffer%jm_append_1('OpenGL is on but ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(j_openGLFeatureFactory%f_OPENGL_DRAW_TEXTURE))
                    jdiscardRef => j_stringBuffer%jm_append_1(' was not available')
                    call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, j_METHOD_NAME)
                    call j_openGLImageSpecificFactory%jm_setImageFactory_1(OpenGLESGL10ImageFactory_jnew_0())
                end if
            else
                jdiscardRef => j_stringBuffer%jm_append_1(j_stringUtil%jm_toString_1(j_openGLFeatureFactory%f_OPENGL_AUTO_SELECT))
                jdiscardRef => j_stringBuffer%jm_append_1(' is not on')
                call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, j_METHOD_NAME)
                call j_openGLImageSpecificFactory%jm_setImageFactory_1(OpenGLESGL10ImageFactory_jnew_0())
            end if
            j_maxTextureSizeArray = JR_newIntArray(1)
            call j_gl%jm_glGetIntegerv_3(GL10_jstatic_GL_MAX_TEXTURE_SIZE(), j_maxTextureSizeArray, 0)
            this%f_maxTextureSize = j_maxTextureSizeArray((0) + 1)
            this%f_initialized = .true.
  end subroutine

  recursive function OpenGLCapabilities_jm_isExtension_1(this, j_gameFeature) result(jresult)
    class(OpenGLCapabilities), target :: this
    class(OpenGLFeature), target, optional :: j_gameFeature
    logical :: jresult
    integer(4) :: j_index
        j_index = JR_indexOf(this%f_glExtensions, j_gameFeature%jm_getName_0())
        if ((j_index >= 0)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function OpenGLCapabilities_jm_isGlExtensionDrawTexture_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glExtensionDrawTexture
        return
  end function

  recursive function OpenGLCapabilities_jm_isGlExtensionGPUShader100_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
        jresult = this%f_glExtensionGPUShader100
        return
  end function

  recursive function OpenGLCapabilities_jm_isGlExtensionGPUShader4_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glExtensionGPUShader4
        return
  end function

  recursive function OpenGLCapabilities_jm_getGlVersion_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glVersion
        return
  end function

  recursive function OpenGLCapabilities_jm_getGlVersionString_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glVersionString
        return
  end function

  recursive function OpenGLCapabilities_jm_getGlShaderVersion_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glShaderVersionString
        return
  end function

  recursive function OpenGLCapabilities_jm_isGlThreedDrawTexture_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glThreedDrawTexture
        return
  end function

  recursive function OpenGLCapabilities_jm_getGlRenderer_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_glRenderer
        return
  end function

  recursive function OpenGLCapabilities_jm_isVertexBufferObjectSupport_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        jresult = this%f_vertexBufferObjectSupport
        return
  end function

  recursive function OpenGLCapabilities_jm_isTextureSizeValid_1(this, j_widthAndHeight) result(jresult)
    class(OpenGLCapabilities), target :: this
    integer(4), value :: j_widthAndHeight
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_requireInitialization_0()
        if ((this%f_maxTextureSize >= j_widthAndHeight)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function OpenGLCapabilities_jm_toString_0(this) result(jresult)
    class(OpenGLCapabilities), target :: this
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringBuffer
    class(Tokenizer), pointer :: j_tokenizer
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('GL_VERSION: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_glVersionString)
        jdiscardRef => j_stringBuffer%jm_append_1(' GL_SHADING_LANGUAGE_VERSION: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_glShaderVersionString)
        jdiscardRef => j_stringBuffer%jm_append_1(' GL_RENDERER: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_glRenderer)
        jdiscardRef => j_stringBuffer%jm_append_1(' GL_VENDOR: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_glVendor)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(' Is Accelerated: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_acceleratedString)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(' VBO Support: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isVertexBufferObjectSupport_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(' Max Texture Size: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_maxTextureSize)
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(' GL_EXTENSIONS: ')
        continue ! try
            j_tokenizer => Tokenizer_jnew_1(j_commonSeps%f_SPACE)
            j_list => j_tokenizer%jm_getTokensFromString_2(this%f_glExtensions, BasicArrayListD_jnew_0())
            j_size = j_list%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_list%f_objectArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module OpenGLCapabilities_m

