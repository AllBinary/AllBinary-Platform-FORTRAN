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
module WithNormalAttributePointerOpenGLProcessor_m
  use JR_m
  use GL10_m
  use ObjectThreedOpenGLProcessor_m
  implicit none

  type, extends(ObjectThreedOpenGLProcessor) :: WithNormalAttributePointerOpenGLProcessor
  contains
    procedure :: jm_process_2 => WithNormalAttributePointerOpenGLProcessor_jm_process_2
  end type

  class(WithNormalAttributePointerOpenGLProcessor), pointer, save :: WithNormalAttributePointerOpenGLProcessor_jcell_instance => null()
  logical, save :: WithNormalAttributePointerOpenGLProcessor_jset_instance = .false.

contains

  function WithNormalAttributePointerOpenGLProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WithNormalAttributePointerOpenGLProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WithNormalAttributePointerOpenGLProcessor)
      jresult => object
    end select
  end function

  function WithNormalAttributePointerOpenGLProcessor_jstatic_instance() result(jresult)
    class(WithNormalAttributePointerOpenGLProcessor), pointer :: jresult
    if (.not. WithNormalAttributePointerOpenGLProcessor_jset_instance) then
      WithNormalAttributePointerOpenGLProcessor_jset_instance = .true.
      WithNormalAttributePointerOpenGLProcessor_jcell_instance => WithNormalAttributePointerOpenGLProcessor_jnew_0()
    end if
    jresult => WithNormalAttributePointerOpenGLProcessor_jcell_instance
  end function

  subroutine WithNormalAttributePointerOpenGLProcessor_jsetstatic_instance(jvalue)
    class(WithNormalAttributePointerOpenGLProcessor), target, optional :: jvalue
    WithNormalAttributePointerOpenGLProcessor_jset_instance = .true.
    if (present(jvalue)) then
      WithNormalAttributePointerOpenGLProcessor_jcell_instance => jvalue
    else
      WithNormalAttributePointerOpenGLProcessor_jcell_instance => null()
    end if
  end subroutine

  recursive function WithNormalAttributePointerOpenGLProcessor_jnew_0() result(this)
    class(WithNormalAttributePointerOpenGLProcessor), pointer :: this
    allocate(this)
    this%jclass = 'WithNormalAttributePointerOpenGLProcessor'
        continue
  end function

  recursive function WithNormalAttributePointerOpenGLProcessor_jm_getInstance_0() result(jresult)
    class(WithNormalAttributePointerOpenGLProcessor), pointer :: jresult
        jresult => WithNormalAttributePointerOpenGLProcessor_jstatic_instance()
        return
  end function

  recursive subroutine WithNormalAttributePointerOpenGLProcessor_jm_process_2(this, j_gl, j_object3d)
    class(WithNormalAttributePointerOpenGLProcessor), target :: this
    class(GL10), target, optional :: j_gl
    class(JObject), target, optional :: j_object3d
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module WithNormalAttributePointerOpenGLProcessor_m

function WithNormalAttributePointerOpenGLProcessor_jnew_0_jext() result(this)
  use WithNormalAttributePointerOpenGLProcessor_m, only: JObject, WithNormalAttributePointerOpenGLProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WithNormalAttributePointerOpenGLProcessor_jnew_0()
end function

