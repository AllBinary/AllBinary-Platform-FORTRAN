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
module ColorAttributePointerVBOOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: ColorAttributePointerVBOOpenGLProcessor
  contains
    procedure :: jm_process_2 => ColorAttributePointerVBOOpenGLProcessor_jm_process_2
  end type

  class(ColorAttributePointerVBOOpenGLProcessor), pointer, save :: ColorAttributePointerVBOOpenGLProcessor_jcell_instance => null()
  logical, save :: ColorAttributePointerVBOOpenGLProcessor_jset_instance = .false.

contains

  function ColorAttributePointerVBOOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAttributePointerVBOOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAttributePointerVBOOpenGLProcessor)
      jresult => object
    end select
  end function

  function ColorAttributePointerVBOOpenGLProcessor_jstatic_instance() result(jresult)
    class(ColorAttributePointerVBOOpenGLProcessor), pointer :: jresult
    if (.not. ColorAttributePointerVBOOpenGLProcessor_jset_instance) then
      ColorAttributePointerVBOOpenGLProcessor_jset_instance = .true.
      ColorAttributePointerVBOOpenGLProcessor_jcell_instance => ColorAttributePointerVBOOpenGLProcessor_jnew_0()
    end if
    jresult => ColorAttributePointerVBOOpenGLProcessor_jcell_instance
  end function

  subroutine ColorAttributePointerVBOOpenGLProcessor_jsetstatic_instance(jvalue)
    class(ColorAttributePointerVBOOpenGLProcessor), target, optional :: jvalue
    ColorAttributePointerVBOOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      ColorAttributePointerVBOOpenGLProcessor_jcell_instance => jvalue
    else
      ColorAttributePointerVBOOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function ColorAttributePointerVBOOpenGLProcessor_jnew_0() result(this)
    class(ColorAttributePointerVBOOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ColorAttributePointerVBOOpenGLProcessor'
        continue
  end function

  recursive function ColorAttributePointerVBOOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(ColorAttributePointerVBOOpenGLProcessor), pointer :: jresult
        jresult => ColorAttributePointerVBOOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine ColorAttributePointerVBOOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(ColorAttributePointerVBOOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module ColorAttributePointerVBOOpenGLProcessor_m

function ColorAttributePointerVBOOpenGLProcessor_jnew_0_jext() result(this)
  use ColorAttributePointerVBOOpenGLProcessor_m, only: JObject, ColorAttributePointerVBOOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ColorAttributePointerVBOOpenGLProcessor_jnew_0()
end function

