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
module AppRendererShaderUpdaterFactory_m
  use JR_m
  use ShaderUpdater_m
  use ShaderComposite_m
  use ShaderOpenGLProcessor_m
  implicit none

  type, extends(ShaderUpdater) :: AppRendererShaderUpdaterFactory
    type(JRef), allocatable :: f_NULL_SHADER_COMPOSITE_ARRAY(:)
    type(JRef), allocatable :: f_shaderCompositeArray(:)
    type(JRef), allocatable :: f_shaderOpenGLProcessorArray(:)
  contains
    procedure :: jm_getTestShaders_0 => AppRendererShaderUpdaterFactory_jm_getTestShaders_0
    procedure :: jm_setShaderComposite_1 => AppRendererShaderUpdaterFactory_jm_setShaderComposite_1
  end type

  class(AppRendererShaderUpdaterFactory), pointer, save :: AppRendererShaderUpdaterFactory_jcell_instanceC => null()
  logical, save :: AppRendererShaderUpdaterFactory_jset_instanceC = .false.

contains

  function AppRendererShaderUpdaterFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AppRendererShaderUpdaterFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AppRendererShaderUpdaterFactory)
      jresult => object
    end select
  end function

  function AppRendererShaderUpdaterFactory_jstatic_instanceC() result(jresult)
    class(AppRendererShaderUpdaterFactory), pointer :: jresult
    if (.not. AppRendererShaderUpdaterFactory_jset_instanceC) then
      AppRendererShaderUpdaterFactory_jset_instanceC = .true.
      AppRendererShaderUpdaterFactory_jcell_instanceC => AppRendererShaderUpdaterFactory_jnew_0()
    end if
    jresult => AppRendererShaderUpdaterFactory_jcell_instanceC
  end function

  subroutine AppRendererShaderUpdaterFactory_jsetstatic_instanceC(jvalue)
    class(AppRendererShaderUpdaterFactory), target, optional :: jvalue
    AppRendererShaderUpdaterFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      AppRendererShaderUpdaterFactory_jcell_instanceC => jvalue
    else
      AppRendererShaderUpdaterFactory_jcell_instanceC => null()
    end if
  end subroutine

  function AppRendererShaderUpdaterFactory_jnew_0() result(this)
    class(AppRendererShaderUpdaterFactory), pointer :: this
    allocate(this)
    this%jclass = 'AppRendererShaderUpdaterFactory'
    this%f_NULL_SHADER_COMPOSITE_ARRAY = JR_newRefArray(0)
    this%f_shaderCompositeArray = this%f_NULL_SHADER_COMPOSITE_ARRAY
    this%f_shaderOpenGLProcessorArray = JR_newRefArray(0)
  end function

  recursive function AppRendererShaderUpdaterFactory_jm_getInstance_0() result(jresult)
    class(AppRendererShaderUpdaterFactory), pointer :: jresult
        jresult => AppRendererShaderUpdaterFactory_jstatic_instanceC()
        return
  end function

  recursive function AppRendererShaderUpdaterFactory_jm_getTestShaders_0(this) result(jresult)
    class(AppRendererShaderUpdaterFactory), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_shaderOpenGLProcessorArray
        return
  end function

  recursive subroutine AppRendererShaderUpdaterFactory_jm_setShaderComposite_1(this, j_object3d)
    class(AppRendererShaderUpdaterFactory), target :: this
    class(JObject), target, optional :: j_object3d
    continue
  end subroutine
end module AppRendererShaderUpdaterFactory_m

function AppRendererShaderUpdaterFactory_jnew_0_jext() result(this)
  use AppRendererShaderUpdaterFactory_m, only: JObject, AppRendererShaderUpdaterFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AppRendererShaderUpdaterFactory_jnew_0()
end function

