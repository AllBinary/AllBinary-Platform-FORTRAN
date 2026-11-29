!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.graphics.paint
module InitUpdatePaintableInterface_m
  use JR_m
  use InitInterface_m
  use UpdateInterface_m
  use PaintableInterface_m
  use Graphics_m
  implicit none

  type, extends(InitInterface) :: InitUpdatePaintableInterface
  contains
    procedure :: jm_update_0 => InitUpdatePaintableInterface_jm_update_0
    procedure :: jm_paint_1 => InitUpdatePaintableInterface_jm_paint_1
    procedure :: jm_paintThreed_1 => InitUpdatePaintableInterface_jm_paintThreed_1
  end type

  ! InitUpdatePaintableInterface used as a UpdateInterface
  type, extends(UpdateInterface) :: InitUpdatePaintableInterface_jas_UpdateInterface
    class(InitUpdatePaintableInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_update_0 => InitUpdatePaintableInterface_jas_UpdateInterface_jm_update_0
  end type

  ! InitUpdatePaintableInterface used as a PaintableInterface
  type, extends(PaintableInterface) :: InitUpdatePaintableInterface_jas_PaintableInterface
    class(InitUpdatePaintableInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_paint_1 => InitUpdatePaintableInterface_jas_PaintableInterface_jm_paint_1
    procedure :: jm_paintThreed_1 => InitUpdatePaintableInterface_jas_PaintableInterface_jm_b8419fb0
  end type


contains

  function InitUpdatePaintableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitUpdatePaintableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitUpdatePaintableInterface)
      jresult => object
    class is (InitUpdatePaintableInterface_jas_UpdateInterface)
      jresult => object%jtarget
    class is (InitUpdatePaintableInterface_jas_PaintableInterface)
      jresult => object%jtarget
    end select
  end function

  function InitUpdatePaintableInterface_jas_UpdateInterface_jnew(object) result(jresult)
    class(InitUpdatePaintableInterface), target :: object
    class(InitUpdatePaintableInterface_jas_UpdateInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InitUpdatePaintableInterface'
    jresult%jtarget => object
  end function

  recursive subroutine InitUpdatePaintableInterface_jas_UpdateInterface_jm_update_0(this)
    class(InitUpdatePaintableInterface_jas_UpdateInterface), target :: this
    call this%jtarget%jm_update_0()
  end subroutine

  function InitUpdatePaintableInterface_jas_PaintableInterface_jnew(object) result(jresult)
    class(InitUpdatePaintableInterface), target :: object
    class(InitUpdatePaintableInterface_jas_PaintableInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InitUpdatePaintableInterface'
    jresult%jtarget => object
  end function

  recursive subroutine InitUpdatePaintableInterface_jas_PaintableInterface_jm_paint_1(this, j_graphics)
    class(InitUpdatePaintableInterface_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine InitUpdatePaintableInterface_jas_PaintableInterface_jm_b8419fb0(this, j_graphics)
    class(InitUpdatePaintableInterface_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paintThreed_1(j_graphics)
  end subroutine

  function InitUpdatePaintableInterface_jnew_0() result(this)
    class(InitUpdatePaintableInterface), pointer :: this
    allocate(this)
    this%jclass = 'InitUpdatePaintableInterface'
  end function

  recursive subroutine InitUpdatePaintableInterface_jm_update_0(this)
    class(InitUpdatePaintableInterface), target :: this
    error stop 'AbstractMethodError: InitUpdatePaintableInterface.update'
  end subroutine

  recursive subroutine InitUpdatePaintableInterface_jm_paint_1(this, j_graphics)
    class(InitUpdatePaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    error stop 'AbstractMethodError: InitUpdatePaintableInterface.paint'
  end subroutine

  recursive subroutine InitUpdatePaintableInterface_jm_paintThreed_1(this, j_graphics)
    class(InitUpdatePaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    error stop 'AbstractMethodError: InitUpdatePaintableInterface.paintThreed'
  end subroutine
end module InitUpdatePaintableInterface_m

