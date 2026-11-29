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
! package org.allbinary.animation
module SideScrollerAnimation_m
  use JR_m
  implicit none

  type, extends(JObject) :: SideScrollerAnimation
  contains
    procedure :: jm_jump_0 => SideScrollerAnimation_jm_jump_0
    procedure :: jm_walk_0 => SideScrollerAnimation_jm_walk_0
    procedure :: jm_run_0 => SideScrollerAnimation_jm_run_0
    procedure :: jm_crouch_0 => SideScrollerAnimation_jm_crouch_0
  end type


contains

  function SideScrollerAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SideScrollerAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SideScrollerAnimation)
      jresult => object
    end select
  end function

  recursive function SideScrollerAnimation_jnew_0() result(this)
    class(SideScrollerAnimation), pointer :: this
    allocate(this)
    this%jclass = 'SideScrollerAnimation'
        continue
  end function

  recursive subroutine SideScrollerAnimation_jm_jump_0(this)
    class(SideScrollerAnimation), target :: this
    continue
  end subroutine

  recursive subroutine SideScrollerAnimation_jm_walk_0(this)
    class(SideScrollerAnimation), target :: this
    continue
  end subroutine

  recursive subroutine SideScrollerAnimation_jm_run_0(this)
    class(SideScrollerAnimation), target :: this
    continue
  end subroutine

  recursive subroutine SideScrollerAnimation_jm_crouch_0(this)
    class(SideScrollerAnimation), target :: this
    continue
  end subroutine
end module SideScrollerAnimation_m

