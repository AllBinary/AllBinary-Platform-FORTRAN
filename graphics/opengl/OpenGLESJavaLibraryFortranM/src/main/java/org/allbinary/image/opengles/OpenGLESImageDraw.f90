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
! package org.allbinary.image.opengles
module OpenGLESImageDraw_m
  use JR_m
  use GL10_m
  implicit none

  type, extends(JObject) :: OpenGLESImageDraw
  contains
    procedure :: jm_drawRegion_9 => OpenGLESImageDraw_jm_drawRegion_9
    procedure :: jm_draw_4 => OpenGLESImageDraw_jm_draw_4
  end type

  class(OpenGLESImageDraw), pointer, save :: OpenGLESImageDraw_jcell_instance => null()
  logical, save :: OpenGLESImageDraw_jset_instance = .false.

contains

  function OpenGLESImageDraw_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESImageDraw), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESImageDraw)
      jresult => object
    end select
  end function

  function OpenGLESImageDraw_jstatic_instance() result(jresult)
    class(OpenGLESImageDraw), pointer :: jresult
    if (.not. OpenGLESImageDraw_jset_instance) then
      OpenGLESImageDraw_jset_instance = .true.
      OpenGLESImageDraw_jcell_instance => OpenGLESImageDraw_jnew_0()
    end if
    jresult => OpenGLESImageDraw_jcell_instance
  end function

  subroutine OpenGLESImageDraw_jsetstatic_instance(jvalue)
    class(OpenGLESImageDraw), target, optional :: jvalue
    OpenGLESImageDraw_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLESImageDraw_jcell_instance => jvalue
    else
      OpenGLESImageDraw_jcell_instance => null()
    end if
  end subroutine

  function OpenGLESImageDraw_jnew_0() result(this)
    class(OpenGLESImageDraw), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLESImageDraw'
  end function

  recursive function OpenGLESImageDraw_jm_getInstance_0() result(jresult)
    class(OpenGLESImageDraw), pointer :: jresult
        jresult => OpenGLESImageDraw_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLESImageDraw_jm_drawRegion_9(this, j_gl, j_viewHeight, j_x_src, j_y_src, j_width, j_height, j_x, j_y, j_z)
    class(OpenGLESImageDraw), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_viewHeight
    real(4), value :: j_x_src
    real(4), value :: j_y_src
    real(4), value :: j_width
    real(4), value :: j_height
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    continue
  end subroutine

  recursive subroutine OpenGLESImageDraw_jm_draw_4(this, j_gl, j_x, j_y, j_z)
    class(OpenGLESImageDraw), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    continue
  end subroutine
end module OpenGLESImageDraw_m

