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
module TextureAttributePointerOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: TextureAttributePointerOpenGLProcessor
  contains
    procedure :: jm_process_2 => TextureAttributePointerOpenGLProcessor_jm_process_2
  end type

  class(TextureAttributePointerOpenGLProcessor), pointer, save :: TextureAttributePointerOpenGLProcessor_jcell_instance => null()
  logical, save :: TextureAttributePointerOpenGLProcessor_jset_instance = .false.

contains

  function TextureAttributePointerOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TextureAttributePointerOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TextureAttributePointerOpenGLProcessor)
      jresult => object
    end select
  end function

  function TextureAttributePointerOpenGLProcessor_jstatic_instance() result(jresult)
    class(TextureAttributePointerOpenGLProcessor), pointer :: jresult
    if (.not. TextureAttributePointerOpenGLProcessor_jset_instance) then
      TextureAttributePointerOpenGLProcessor_jset_instance = .true.
      TextureAttributePointerOpenGLProcessor_jcell_instance => TextureAttributePointerOpenGLProcessor_jnew_0()
    end if
    jresult => TextureAttributePointerOpenGLProcessor_jcell_instance
  end function

  subroutine TextureAttributePointerOpenGLProcessor_jsetstatic_instance(jvalue)
    class(TextureAttributePointerOpenGLProcessor), target, optional :: jvalue
    TextureAttributePointerOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      TextureAttributePointerOpenGLProcessor_jcell_instance => jvalue
    else
      TextureAttributePointerOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function TextureAttributePointerOpenGLProcessor_jnew_0() result(this)
    class(TextureAttributePointerOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'TextureAttributePointerOpenGLProcessor'
        continue
  end function

  recursive function TextureAttributePointerOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(TextureAttributePointerOpenGLProcessor), pointer :: jresult
        jresult => TextureAttributePointerOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine TextureAttributePointerOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(TextureAttributePointerOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module TextureAttributePointerOpenGLProcessor_m

function TextureAttributePointerOpenGLProcessor_jnew_0_jext() result(this)
  use TextureAttributePointerOpenGLProcessor_m, only: JObject, TextureAttributePointerOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TextureAttributePointerOpenGLProcessor_jnew_0()
end function

