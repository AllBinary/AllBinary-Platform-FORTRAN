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
! package org.allbinary.graphics.opengles.vbo
module TextureAttributePointerVBOOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: TextureAttributePointerVBOOpenGLProcessor
  contains
    procedure :: jm_process_2 => TextureAttributePointerVBOOpenGLProcessor_jm_process_2
  end type

  class(TextureAttributePointerVBOOpenGLProcessor), pointer, save :: TextureAttributePointerVBOOpenGLProcessor_jcell_instance => null()
  logical, save :: TextureAttributePointerVBOOpenGLProcessor_jset_instance = .false.

contains

  function TextureAttributePointerVBOOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TextureAttributePointerVBOOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TextureAttributePointerVBOOpenGLProcessor)
      jresult => object
    end select
  end function

  function TextureAttributePointerVBOOpenGLProcessor_jstatic_instance() result(jresult)
    class(TextureAttributePointerVBOOpenGLProcessor), pointer :: jresult
    if (.not. TextureAttributePointerVBOOpenGLProcessor_jset_instance) then
      TextureAttributePointerVBOOpenGLProcessor_jset_instance = .true.
      TextureAttributePointerVBOOpenGLProcessor_jcell_instance => TextureAttributePointerVBOOpenGLProcessor_jnew_0()
    end if
    jresult => TextureAttributePointerVBOOpenGLProcessor_jcell_instance
  end function

  subroutine TextureAttributePointerVBOOpenGLProcessor_jsetstatic_instance(jvalue)
    class(TextureAttributePointerVBOOpenGLProcessor), target, optional :: jvalue
    TextureAttributePointerVBOOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      TextureAttributePointerVBOOpenGLProcessor_jcell_instance => jvalue
    else
      TextureAttributePointerVBOOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function TextureAttributePointerVBOOpenGLProcessor_jnew_0() result(this)
    class(TextureAttributePointerVBOOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'TextureAttributePointerVBOOpenGLProcessor'
        continue
  end function

  recursive function TextureAttributePointerVBOOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(TextureAttributePointerVBOOpenGLProcessor), pointer :: jresult
        jresult => TextureAttributePointerVBOOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine TextureAttributePointerVBOOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(TextureAttributePointerVBOOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module TextureAttributePointerVBOOpenGLProcessor_m

function TextureAttributePointerVBOOpenGLProcessor_jnew_0_jext() result(this)
  use TextureAttributePointerVBOOpenGLProcessor_m, only: JObject, TextureAttributePointerVBOOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TextureAttributePointerVBOOpenGLProcessor_jnew_0()
end function

