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
! package org.allbinary.game.displayable.canvas
module PreGameLockableFormPaintableFactory_m
  use JR_m
  use ItemPaintable_m
  use ItemPaintableFactory_m
  use PaintableForm_m
  use ScrollCurrentSelectionForm_m
  use PreGameLockablePaintable_m
  implicit none

  type, extends(ItemPaintableFactory) :: PreGameLockableFormPaintableFactory
    integer(4) :: f_lockedIndex = 0
  contains
    procedure :: jm_getInstanceItemPaintable_1 => PreGameLockableFormPaintableFactory_jm_getInstanceItem_232b76b9
  end type


contains

  function PreGameLockableFormPaintableFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreGameLockableFormPaintableFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreGameLockableFormPaintableFactory)
      jresult => object
    end select
  end function

  recursive function PreGameLockableFormPaintableFactory_jnew_1(j_lockedIndex) result(this)
    integer(4), value :: j_lockedIndex
    class(PreGameLockableFormPaintableFactory), pointer :: this
    allocate(this)
    this%jclass = 'PreGameLockableFormPaintableFactory'
    
        this%f_lockedIndex = j_lockedIndex
  end function

  recursive function PreGameLockableFormPaintableFactory_jm_getInstanceItem_232b76b9(this, j_paintableForm) result(jresult)
    class(PreGameLockableFormPaintableFactory), target :: this
    class(PaintableForm), target, optional :: j_paintableForm
    class(ItemPaintable), pointer :: jresult
        jresult => PreGameLockablePaintable_jnew_2(ScrollCurrentSelectionForm_jcast(j_paintableForm), this%f_lockedIndex)
        return
  end function
end module PreGameLockableFormPaintableFactory_m

function PreGameLockableFormPaintableFactory_jnew_1_jext(p1) result(this)
  use PreGameLockableFormPaintableFactory_m, only: JObject, PreGameLockableFormPaintableFactory_jnew_1
  implicit none
      integer(4), value :: p1
  class(JObject), pointer :: this
  this => PreGameLockableFormPaintableFactory_jnew_1(p1)
end function

