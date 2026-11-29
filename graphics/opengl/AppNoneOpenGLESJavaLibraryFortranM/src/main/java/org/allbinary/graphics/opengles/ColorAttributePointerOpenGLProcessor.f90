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
module ColorAttributePointerOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: ColorAttributePointerOpenGLProcessor
  contains
    procedure :: jm_process_2 => ColorAttributePointerOpenGLProcessor_jm_process_2
  end type

  class(ColorAttributePointerOpenGLProcessor), pointer, save :: ColorAttributePointerOpenGLProcessor_jcell_instance => null()
  logical, save :: ColorAttributePointerOpenGLProcessor_jset_instance = .false.

contains

  function ColorAttributePointerOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAttributePointerOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAttributePointerOpenGLProcessor)
      jresult => object
    end select
  end function

  function ColorAttributePointerOpenGLProcessor_jstatic_instance() result(jresult)
    class(ColorAttributePointerOpenGLProcessor), pointer :: jresult
    if (.not. ColorAttributePointerOpenGLProcessor_jset_instance) then
      ColorAttributePointerOpenGLProcessor_jset_instance = .true.
      ColorAttributePointerOpenGLProcessor_jcell_instance => ColorAttributePointerOpenGLProcessor_jnew_0()
    end if
    jresult => ColorAttributePointerOpenGLProcessor_jcell_instance
  end function

  subroutine ColorAttributePointerOpenGLProcessor_jsetstatic_instance(jvalue)
    class(ColorAttributePointerOpenGLProcessor), target, optional :: jvalue
    ColorAttributePointerOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      ColorAttributePointerOpenGLProcessor_jcell_instance => jvalue
    else
      ColorAttributePointerOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function ColorAttributePointerOpenGLProcessor_jnew_0() result(this)
    class(ColorAttributePointerOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ColorAttributePointerOpenGLProcessor'
        continue
  end function

  recursive function ColorAttributePointerOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(ColorAttributePointerOpenGLProcessor), pointer :: jresult
        jresult => ColorAttributePointerOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine ColorAttributePointerOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(ColorAttributePointerOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module ColorAttributePointerOpenGLProcessor_m

function ColorAttributePointerOpenGLProcessor_jnew_0_jext() result(this)
  use ColorAttributePointerOpenGLProcessor_m, only: JObject, ColorAttributePointerOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ColorAttributePointerOpenGLProcessor_jnew_0()
end function

