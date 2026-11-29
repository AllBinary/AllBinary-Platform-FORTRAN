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
module OpenGLVersionValidator_m
  use JR_m
  use ShaderComposite_m
  implicit none

  type, extends(JObject) :: OpenGLVersionValidator
    integer(4) :: f_EGL_CONTEXT_CLIENT_VERSION_VALUE = 0
  contains
    procedure :: jm_isGL31OrHigher_0 => OpenGLVersionValidator_jm_isGL31OrHigher_0
    procedure :: jm_isAvailable_1 => OpenGLVersionValidator_jm_isAvailable_1
    procedure :: jm_setShaderComposite_2 => OpenGLVersionValidator_jm_setShaderComposite_2
  end type

  class(OpenGLVersionValidator), pointer, save :: OpenGLVersionValidator_jcell_instance => null()
  logical, save :: OpenGLVersionValidator_jset_instance = .false.

contains

  function OpenGLVersionValidator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLVersionValidator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLVersionValidator)
      jresult => object
    end select
  end function

  function OpenGLVersionValidator_jstatic_instance() result(jresult)
    class(OpenGLVersionValidator), pointer :: jresult
    if (.not. OpenGLVersionValidator_jset_instance) then
      OpenGLVersionValidator_jset_instance = .true.
      OpenGLVersionValidator_jcell_instance => OpenGLVersionValidator_jnew_0()
    end if
    jresult => OpenGLVersionValidator_jcell_instance
  end function

  subroutine OpenGLVersionValidator_jsetstatic_instance(jvalue)
    class(OpenGLVersionValidator), target, optional :: jvalue
    OpenGLVersionValidator_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLVersionValidator_jcell_instance => jvalue
    else
      OpenGLVersionValidator_jcell_instance => null()
    end if
  end subroutine

  function OpenGLVersionValidator_jnew_0() result(this)
    class(OpenGLVersionValidator), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLVersionValidator'
    this%f_EGL_CONTEXT_CLIENT_VERSION_VALUE = (-1)
  end function

  recursive function OpenGLVersionValidator_jm_getInstance_0() result(jresult)
    class(OpenGLVersionValidator), pointer :: jresult
        jresult => OpenGLVersionValidator_jstatic_instance()
        return
  end function

  recursive function OpenGLVersionValidator_jm_isGL31OrHigher_0(this) result(jresult)
    class(OpenGLVersionValidator), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function OpenGLVersionValidator_jm_isAvailable_1(this, j_glVersionRequired) result(jresult)
    class(OpenGLVersionValidator), target :: this
    character(len=*), intent(in) :: j_glVersionRequired
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine OpenGLVersionValidator_jm_setShaderComposite_2(this, j_shaderComposite, j_anyType)
    class(OpenGLVersionValidator), target :: this
    class(ShaderComposite), target, optional :: j_shaderComposite
    class(JObject), target, optional :: j_anyType
    continue
  end subroutine
end module OpenGLVersionValidator_m

