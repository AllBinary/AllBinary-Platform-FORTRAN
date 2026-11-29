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
module VertexAttributePointerVBOOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: VertexAttributePointerVBOOpenGLProcessor
  contains
    procedure :: jm_process_2 => VertexAttributePointerVBOOpenGLProcessor_jm_process_2
  end type

  class(VertexAttributePointerVBOOpenGLProcessor), pointer, save :: VertexAttributePointerVBOOpenGLProcessor_jcell_instance => null()
  logical, save :: VertexAttributePointerVBOOpenGLProcessor_jset_instance = .false.

contains

  function VertexAttributePointerVBOOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VertexAttributePointerVBOOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VertexAttributePointerVBOOpenGLProcessor)
      jresult => object
    end select
  end function

  function VertexAttributePointerVBOOpenGLProcessor_jstatic_instance() result(jresult)
    class(VertexAttributePointerVBOOpenGLProcessor), pointer :: jresult
    if (.not. VertexAttributePointerVBOOpenGLProcessor_jset_instance) then
      VertexAttributePointerVBOOpenGLProcessor_jset_instance = .true.
      VertexAttributePointerVBOOpenGLProcessor_jcell_instance => VertexAttributePointerVBOOpenGLProcessor_jnew_0()
    end if
    jresult => VertexAttributePointerVBOOpenGLProcessor_jcell_instance
  end function

  subroutine VertexAttributePointerVBOOpenGLProcessor_jsetstatic_instance(jvalue)
    class(VertexAttributePointerVBOOpenGLProcessor), target, optional :: jvalue
    VertexAttributePointerVBOOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      VertexAttributePointerVBOOpenGLProcessor_jcell_instance => jvalue
    else
      VertexAttributePointerVBOOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function VertexAttributePointerVBOOpenGLProcessor_jnew_0() result(this)
    class(VertexAttributePointerVBOOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'VertexAttributePointerVBOOpenGLProcessor'
        continue
  end function

  recursive function VertexAttributePointerVBOOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(VertexAttributePointerVBOOpenGLProcessor), pointer :: jresult
        jresult => VertexAttributePointerVBOOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine VertexAttributePointerVBOOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(VertexAttributePointerVBOOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module VertexAttributePointerVBOOpenGLProcessor_m

function VertexAttributePointerVBOOpenGLProcessor_jnew_0_jext() result(this)
  use VertexAttributePointerVBOOpenGLProcessor_m, only: JObject, VertexAttributePointerVBOOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => VertexAttributePointerVBOOpenGLProcessor_jnew_0()
end function

