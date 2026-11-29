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
module VertexAttributePointerOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: VertexAttributePointerOpenGLProcessor
  contains
    procedure :: jm_process_2 => VertexAttributePointerOpenGLProcessor_jm_process_2
  end type

  class(VertexAttributePointerOpenGLProcessor), pointer, save :: VertexAttributePointerOpenGLProcessor_jcell_instance => null()
  logical, save :: VertexAttributePointerOpenGLProcessor_jset_instance = .false.

contains

  function VertexAttributePointerOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VertexAttributePointerOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VertexAttributePointerOpenGLProcessor)
      jresult => object
    end select
  end function

  function VertexAttributePointerOpenGLProcessor_jstatic_instance() result(jresult)
    class(VertexAttributePointerOpenGLProcessor), pointer :: jresult
    if (.not. VertexAttributePointerOpenGLProcessor_jset_instance) then
      VertexAttributePointerOpenGLProcessor_jset_instance = .true.
      VertexAttributePointerOpenGLProcessor_jcell_instance => VertexAttributePointerOpenGLProcessor_jnew_0()
    end if
    jresult => VertexAttributePointerOpenGLProcessor_jcell_instance
  end function

  subroutine VertexAttributePointerOpenGLProcessor_jsetstatic_instance(jvalue)
    class(VertexAttributePointerOpenGLProcessor), target, optional :: jvalue
    VertexAttributePointerOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      VertexAttributePointerOpenGLProcessor_jcell_instance => jvalue
    else
      VertexAttributePointerOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function VertexAttributePointerOpenGLProcessor_jnew_0() result(this)
    class(VertexAttributePointerOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'VertexAttributePointerOpenGLProcessor'
        continue
  end function

  recursive function VertexAttributePointerOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(VertexAttributePointerOpenGLProcessor), pointer :: jresult
        jresult => VertexAttributePointerOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine VertexAttributePointerOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(VertexAttributePointerOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module VertexAttributePointerOpenGLProcessor_m

function VertexAttributePointerOpenGLProcessor_jnew_0_jext() result(this)
  use VertexAttributePointerOpenGLProcessor_m, only: JObject, VertexAttributePointerOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => VertexAttributePointerOpenGLProcessor_jnew_0()
end function

