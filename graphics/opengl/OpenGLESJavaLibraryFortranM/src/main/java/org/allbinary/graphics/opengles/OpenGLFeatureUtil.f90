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
module OpenGLFeatureUtil_m
  use JR_m
  use Features_m
  use OpenGLConfiguration_m
  use OpenGLFeatureFactory_m
  implicit none

  type, extends(JObject) :: OpenGLFeatureUtil
    logical :: f_anyThreed = .false.
  contains
    procedure :: jm_isAnyThreed_0 => OpenGLFeatureUtil_jm_isAnyThreed_0
  end type

  class(OpenGLFeatureUtil), pointer, save :: OpenGLFeatureUtil_jcell_instance => null()
  logical, save :: OpenGLFeatureUtil_jset_instance = .false.

contains

  function OpenGLFeatureUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLFeatureUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLFeatureUtil)
      jresult => object
    end select
  end function

  function OpenGLFeatureUtil_jstatic_instance() result(jresult)
    class(OpenGLFeatureUtil), pointer :: jresult
    if (.not. OpenGLFeatureUtil_jset_instance) then
      OpenGLFeatureUtil_jset_instance = .true.
      OpenGLFeatureUtil_jcell_instance => OpenGLFeatureUtil_jnew_0()
    end if
    jresult => OpenGLFeatureUtil_jcell_instance
  end function

  subroutine OpenGLFeatureUtil_jsetstatic_instance(jvalue)
    class(OpenGLFeatureUtil), target, optional :: jvalue
    OpenGLFeatureUtil_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLFeatureUtil_jcell_instance => jvalue
    else
      OpenGLFeatureUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function OpenGLFeatureUtil_jnew_0() result(this)
    class(OpenGLFeatureUtil), pointer :: this
    class(OpenGLConfiguration), pointer :: j_openGLConfiguration
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: j_openGLFeatureFactory
    logical :: jsc_N67414
    logical :: jsc_N67437
    allocate(this)
    this%jclass = 'OpenGLFeatureUtil'
    
        j_openGLConfiguration => OpenGLConfiguration_jm_getInstance_0()
        j_features => Features_jm_getInstance_0()
        j_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
        jsc_N67414 = j_openGLConfiguration%jm_isOpenGL_0()
        if (jsc_N67414) then
            jsc_N67437 = j_features%jm_isFeature_1(j_openGLFeatureFactory%f_OPENGL_2D_AND_3D)
            if (.not. jsc_N67437) then
                jsc_N67437 = j_features%jm_isFeature_1(j_openGLFeatureFactory%f_OPENGL_3D)
            end if
            jsc_N67414 = (jsc_N67437)
        end if
        this%f_anyThreed = jsc_N67414
  end function

  recursive function OpenGLFeatureUtil_jm_getInstance_0() result(jresult)
    class(OpenGLFeatureUtil), pointer :: jresult
        jresult => OpenGLFeatureUtil_jstatic_instance()
        return
  end function

  recursive function OpenGLFeatureUtil_jm_isAnyThreed_0(this) result(jresult)
    class(OpenGLFeatureUtil), target :: this
    logical :: jresult
        jresult = this%f_anyThreed
        return
  end function
end module OpenGLFeatureUtil_m

