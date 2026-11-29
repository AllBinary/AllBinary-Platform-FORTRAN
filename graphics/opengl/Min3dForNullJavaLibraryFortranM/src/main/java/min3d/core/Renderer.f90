! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package min3d.core
module Renderer_m
  use JR_m
  use EGLConfig_m
  use GL10_m
  implicit none

  type, extends(JObject) :: Renderer
  contains
    procedure :: jm_onSurfaceCreated_2 => Renderer_jm_onSurfaceCreated_2
    procedure :: jm_onSurfaceChanged_3 => Renderer_jm_onSurfaceChanged_3
    procedure :: jm_onDrawFrame_1 => Renderer_jm_onDrawFrame_1
  end type


contains

  function Renderer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Renderer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Renderer)
      jresult => object
    end select
  end function

  function Renderer_jnew_0() result(this)
    class(Renderer), pointer :: this
    allocate(this)
    this%jclass = 'Renderer'
  end function

  recursive subroutine Renderer_jm_onSurfaceCreated_2(this, j_gl, j_config)
    class(Renderer), target :: this
    class(GL10), target, optional :: j_gl
    class(EGLConfig), target, optional :: j_config
    error stop 'AbstractMethodError: Renderer.onSurfaceCreated'
  end subroutine

  recursive subroutine Renderer_jm_onSurfaceChanged_3(this, j_gl, j_width, j_height)
    class(Renderer), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_width
    integer(4), value :: j_height
    error stop 'AbstractMethodError: Renderer.onSurfaceChanged'
  end subroutine

  recursive subroutine Renderer_jm_onDrawFrame_1(this, j_gl)
    class(Renderer), target :: this
    class(GL10), target, optional :: j_gl
    error stop 'AbstractMethodError: Renderer.onDrawFrame'
  end subroutine
end module Renderer_m

