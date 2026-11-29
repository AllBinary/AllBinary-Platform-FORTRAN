!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion.api1
module GameInputMotionInfoAPI1_m
  use JR_m
  use GameInputMotionInfo_m
  implicit none

  type, extends(GameInputMotionInfo) :: GameInputMotionInfoAPI1
  end type

  class(GameInputMotionInfoAPI1), pointer, save :: GameInputMotionInfoAPI1_jcell_instance => null()
  logical, save :: GameInputMotionInfoAPI1_jset_instance = .false.

contains

  function GameInputMotionInfoAPI1_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionInfoAPI1), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionInfoAPI1)
      jresult => object
    end select
  end function

  function GameInputMotionInfoAPI1_jstatic_instance() result(jresult)
    class(GameInputMotionInfoAPI1), pointer :: jresult
    if (.not. GameInputMotionInfoAPI1_jset_instance) then
      GameInputMotionInfoAPI1_jset_instance = .true.
      GameInputMotionInfoAPI1_jcell_instance => GameInputMotionInfoAPI1_jnew_0()
    end if
    jresult => GameInputMotionInfoAPI1_jcell_instance
  end function

  subroutine GameInputMotionInfoAPI1_jsetstatic_instance(jvalue)
    class(GameInputMotionInfoAPI1), target, optional :: jvalue
    GameInputMotionInfoAPI1_jset_instance = .true.
    if (present(jvalue)) then
      GameInputMotionInfoAPI1_jcell_instance => jvalue
    else
      GameInputMotionInfoAPI1_jcell_instance => null()
    end if
  end subroutine

  recursive function GameInputMotionInfoAPI1_jnew_0() result(this)
    class(GameInputMotionInfoAPI1), pointer :: this
    allocate(this)
    this%jclass = 'GameInputMotionInfoAPI1'
        continue ! super()
  end function

  recursive function GameInputMotionInfoAPI1_jm_getInstance_0() result(jresult)
    class(GameInputMotionInfoAPI1), pointer :: jresult
        jresult => GameInputMotionInfoAPI1_jstatic_instance()
        return
  end function
end module GameInputMotionInfoAPI1_m

function GameInputMotionInfoAPI1_jnew_0_jext() result(this)
  use GameInputMotionInfoAPI1_m, only: JObject, GameInputMotionInfoAPI1_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GameInputMotionInfoAPI1_jnew_0()
end function

