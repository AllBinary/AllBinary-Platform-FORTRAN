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
! package org.allbinary.graphics.opengles
module OrthogonalLightingOpenGLProcessorFactory_m
  use JR_m
  use NullOpenGLProcessorFactory_m
  use OpenGLProcessor_m
  implicit none

  type, extends(JObject) :: OrthogonalLightingOpenGLProcessorFactory
    class(OpenGLProcessor), pointer :: f_sceneLightingOrthogonalModeOpenGLProcessor => null()
    class(OpenGLProcessor), pointer :: f_sceneLightsOrthogonalModeOpenGLProcessor => null()
  end type

  class(OrthogonalLightingOpenGLProcessorFactory), pointer, save :: OrthogonalLightingOpenGLProcessorFactory_jcell_instance => null()
  logical, save :: OrthogonalLightingOpenGLProcessorFactory_jset_instance = .false.

contains

  function OrthogonalLightingOpenGLProcessorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrthogonalLightingOpenGLProcessorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrthogonalLightingOpenGLProcessorFactory)
      jresult => object
    end select
  end function

  function OrthogonalLightingOpenGLProcessorFactory_jstatic_instance() result(jresult)
    class(OrthogonalLightingOpenGLProcessorFactory), pointer :: jresult
    if (.not. OrthogonalLightingOpenGLProcessorFactory_jset_instance) then
      OrthogonalLightingOpenGLProcessorFactory_jset_instance = .true.
      OrthogonalLightingOpenGLProcessorFactory_jcell_instance => OrthogonalLightingOpenGLProcessorFactory_jnew_0()
    end if
    jresult => OrthogonalLightingOpenGLProcessorFactory_jcell_instance
  end function

  subroutine OrthogonalLightingOpenGLProcessorFactory_jsetstatic_instance(jvalue)
    class(OrthogonalLightingOpenGLProcessorFactory), target, optional :: jvalue
    OrthogonalLightingOpenGLProcessorFactory_jset_instance = .true.
    if (present(jvalue)) then
      OrthogonalLightingOpenGLProcessorFactory_jcell_instance => jvalue
    else
      OrthogonalLightingOpenGLProcessorFactory_jcell_instance => null()
    end if
  end subroutine

  function OrthogonalLightingOpenGLProcessorFactory_jnew_0() result(this)
    class(OrthogonalLightingOpenGLProcessorFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrthogonalLightingOpenGLProcessorFactory'
    this%f_sceneLightingOrthogonalModeOpenGLProcessor => NullOpenGLProcessorFactory_jm_getInstance_0()
    this%f_sceneLightsOrthogonalModeOpenGLProcessor => NullOpenGLProcessorFactory_jm_getInstance_0()
  end function

  recursive function OrthogonalLightingOpenGLProcessorFactory_jm_getInstance_0() result(jresult)
    class(OrthogonalLightingOpenGLProcessorFactory), pointer :: jresult
        jresult => OrthogonalLightingOpenGLProcessorFactory_jstatic_instance()
        return
  end function
end module OrthogonalLightingOpenGLProcessorFactory_m

