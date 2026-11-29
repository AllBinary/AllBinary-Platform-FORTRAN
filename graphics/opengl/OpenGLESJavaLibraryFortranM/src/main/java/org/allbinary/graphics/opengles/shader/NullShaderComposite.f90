! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.graphics.opengles.shader
module NullShaderComposite_m
  use JR_m
  use GL10_m
  use NullOpenGLProcessorFactory_m
  use OpenGLCapabilities_m
  use OpenGLProcessor_m
  use ShaderComposite_m
  use Shader_m
  use CompositeShaderUpdater_m
  use ShaderInitializer_m
  use ModelViewProjection_m
  implicit none

  type, extends(ShaderComposite) :: NullShaderComposite
  end type

  class(NullShaderComposite), pointer, save :: NullShaderComposite_jcell_instance => null()
  logical, save :: NullShaderComposite_jset_instance = .false.

contains

  function NullShaderComposite_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullShaderComposite), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullShaderComposite)
      jresult => object
    end select
  end function

  function NullShaderComposite_jstatic_instance() result(jresult)
    class(NullShaderComposite), pointer :: jresult
    class(OpenGLCapabilities), pointer :: jtemp1
    if (.not. NullShaderComposite_jset_instance) then
      NullShaderComposite_jset_instance = .true.
      jtemp1 => OpenGLCapabilities_jm_getInstance_0()
    NullShaderComposite_jcell_instance => NullShaderComposite_jnew_8(jtemp1%f_VERSION_2_0, [JRef :: JRef(Shader_jnew_0()), JRef(Shader_jnew_0())], CompositeShaderUpdater_jm_getInstance_0(), ShaderInitializer_jm_getInstance_0(), ModelViewProjection_jm_getInstance_0(), NullOpenGLProcessorFactory_jm_getInstance_0(), NullOpenGLProcessorFactory_jm_getInstance_0(), NullOpenGLProcessorFactory_jm_getInstance_0())
    end if
    jresult => NullShaderComposite_jcell_instance
  end function

  subroutine NullShaderComposite_jsetstatic_instance(jvalue)
    class(NullShaderComposite), target, optional :: jvalue
    NullShaderComposite_jset_instance = .true.
    if (present(jvalue)) then
      NullShaderComposite_jcell_instance => jvalue
    else
      NullShaderComposite_jcell_instance => null()
    end if
  end subroutine

  recursive function NullShaderComposite_jnew_8(j_requiresOpenGLVersion, j_shaderArray, j_compositeShaderUpdater, j_shaderInitializer, j_modelViewProjection, j_colorOpenGLProcessor, j_vertexOpenGLProcessor, j_disableProgramShaderOpenGLProcessor) result(this)
    character(len=*), intent(in) :: j_requiresOpenGLVersion
    type(JRef) :: j_shaderArray(:)
    class(CompositeShaderUpdater), target, optional :: j_compositeShaderUpdater
    class(ShaderInitializer), target, optional :: j_shaderInitializer
    class(ModelViewProjection), target, optional :: j_modelViewProjection
    class(OpenGLProcessor), target, optional :: j_colorOpenGLProcessor
    class(OpenGLProcessor), target, optional :: j_vertexOpenGLProcessor
    class(OpenGLProcessor), target, optional :: j_disableProgramShaderOpenGLProcessor
    class(NullShaderComposite), pointer :: this
    allocate(this)
    this%jclass = 'NullShaderComposite'
        continue ! super()
        this%f_useProgramShaderOpenGLProcessor => NullOpenGLProcessorFactory_jm_getInstance_0()
  end function

  recursive function NullShaderComposite_jm_getInstance_0() result(jresult)
    class(ShaderComposite), pointer :: jresult
        jresult => NullShaderComposite_jstatic_instance()
        return
  end function
end module NullShaderComposite_m

