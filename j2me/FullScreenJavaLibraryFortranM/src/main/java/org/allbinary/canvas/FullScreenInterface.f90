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
! package org.allbinary.canvas
module FullScreenInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: FullScreenInterface
  contains
    procedure :: jm_isFullScreenMode_0 => FullScreenInterface_jm_isFullScreenMode_0
    procedure :: jm_setFullScreenMode_1 => FullScreenInterface_jm_setFullScreenMode_1
    procedure :: jm_stopWaiting_0 => FullScreenInterface_jm_stopWaiting_0
    procedure :: jm_waitOnNotify_1 => FullScreenInterface_jm_waitOnNotify_1
  end type


contains

  function FullScreenInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FullScreenInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FullScreenInterface)
      jresult => object
    end select
  end function

  function FullScreenInterface_jnew_0() result(this)
    class(FullScreenInterface), pointer :: this
    allocate(this)
    this%jclass = 'FullScreenInterface'
  end function

  recursive function FullScreenInterface_jm_isFullScreenMode_0(this) result(jresult)
    class(FullScreenInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: FullScreenInterface.isFullScreenMode'
  end function

  recursive subroutine FullScreenInterface_jm_setFullScreenMode_1(this, j_mode)
    class(FullScreenInterface), target :: this
    logical, value :: j_mode
    error stop 'AbstractMethodError: FullScreenInterface.setFullScreenMode'
  end subroutine

  recursive subroutine FullScreenInterface_jm_stopWaiting_0(this)
    class(FullScreenInterface), target :: this
    error stop 'AbstractMethodError: FullScreenInterface.stopWaiting'
  end subroutine

  recursive subroutine FullScreenInterface_jm_waitOnNotify_1(this, j_wait)
    class(FullScreenInterface), target :: this
    integer(4), value :: j_wait
    error stop 'AbstractMethodError: FullScreenInterface.waitOnNotify'
  end subroutine
end module FullScreenInterface_m

