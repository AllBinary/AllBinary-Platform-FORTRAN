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
! package org.allbinary.game.behavior.topview
module InitialJumpBehavior_m
  use JR_m
  implicit none

  type, extends(JObject) :: InitialJumpBehavior
  contains
    procedure :: jm_process_0 => InitialJumpBehavior_jm_process_0
  end type


contains

  function InitialJumpBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitialJumpBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitialJumpBehavior)
      jresult => object
    end select
  end function

  function InitialJumpBehavior_jnew_0() result(this)
    class(InitialJumpBehavior), pointer :: this
    allocate(this)
    this%jclass = 'InitialJumpBehavior'
  end function

  recursive subroutine InitialJumpBehavior_jm_process_0(this)
    class(InitialJumpBehavior), target :: this
    continue
  end subroutine
end module InitialJumpBehavior_m

