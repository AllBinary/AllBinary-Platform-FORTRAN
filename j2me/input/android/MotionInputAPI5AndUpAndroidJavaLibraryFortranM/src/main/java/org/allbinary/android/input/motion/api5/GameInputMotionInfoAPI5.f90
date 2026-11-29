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
! package org.allbinary.android.input.motion.api5
module GameInputMotionInfoAPI5_m
  use JR_m
  use GameInputMotionInfo_m
  use Integer_m
  implicit none

  type, extends(GameInputMotionInfo) :: GameInputMotionInfoAPI5
  end type

  class(GameInputMotionInfoAPI5), pointer, save :: GameInputMotionInfoAPI5_jcell_instance => null()
  logical, save :: GameInputMotionInfoAPI5_jset_instance = .false.

contains

  function GameInputMotionInfoAPI5_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionInfoAPI5), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionInfoAPI5)
      jresult => object
    end select
  end function

  function GameInputMotionInfoAPI5_jstatic_instance() result(jresult)
    class(GameInputMotionInfoAPI5), pointer :: jresult
    if (.not. GameInputMotionInfoAPI5_jset_instance) then
      GameInputMotionInfoAPI5_jset_instance = .true.
      GameInputMotionInfoAPI5_jcell_instance => GameInputMotionInfoAPI5_jnew_0()
    end if
    jresult => GameInputMotionInfoAPI5_jcell_instance
  end function

  subroutine GameInputMotionInfoAPI5_jsetstatic_instance(jvalue)
    class(GameInputMotionInfoAPI5), target, optional :: jvalue
    GameInputMotionInfoAPI5_jset_instance = .true.
    if (present(jvalue)) then
      GameInputMotionInfoAPI5_jcell_instance => jvalue
    else
      GameInputMotionInfoAPI5_jcell_instance => null()
    end if
  end subroutine

  recursive function GameInputMotionInfoAPI5_jnew_0() result(this)
    class(GameInputMotionInfoAPI5), pointer :: this
    allocate(this)
    this%jclass = 'GameInputMotionInfoAPI5'
        continue ! super()
  end function

  recursive function GameInputMotionInfoAPI5_jm_getInstance_0() result(jresult)
    class(GameInputMotionInfoAPI5), pointer :: jresult
        jresult => GameInputMotionInfoAPI5_jstatic_instance()
        return
  end function
end module GameInputMotionInfoAPI5_m

function GameInputMotionInfoAPI5_jnew_0_jext() result(this)
  use GameInputMotionInfoAPI5_m, only: JObject, GameInputMotionInfoAPI5_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GameInputMotionInfoAPI5_jnew_0()
end function

