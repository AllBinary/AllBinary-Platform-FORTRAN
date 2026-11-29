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
! package org.allbinary.game.state
module RaceGameStateFactory_m
  use JR_m
  use NullUtil_m
  use GameStateFactory_m
  use GameState_m
  implicit none

  type, extends(JObject) :: RaceGameStateFactory
    class(GameState), pointer :: f_START_GAME_STATE => null()
    class(GameState), pointer :: f_YELLOW_LIGHT_GAME_STATE => null()
    class(GameState), pointer :: f_RED_LIGHT_GAME_STATE => null()
  end type

  class(JObject), pointer, save :: RaceGameStateFactory_jcell_instance => null()
  logical, save :: RaceGameStateFactory_jset_instance = .false.

contains

  function RaceGameStateFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceGameStateFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceGameStateFactory)
      jresult => object
    end select
  end function

  function RaceGameStateFactory_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. RaceGameStateFactory_jset_instance) then
      RaceGameStateFactory_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    RaceGameStateFactory_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => RaceGameStateFactory_jcell_instance
  end function

  subroutine RaceGameStateFactory_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    RaceGameStateFactory_jset_instance = .true.
    if (present(jvalue)) then
      RaceGameStateFactory_jcell_instance => jvalue
    else
      RaceGameStateFactory_jcell_instance => null()
    end if
  end subroutine

  function RaceGameStateFactory_jnew_0() result(this)
    class(RaceGameStateFactory), pointer :: this
    class(GameStateFactory), pointer :: jtemp3
    class(GameStateFactory), pointer :: jtemp4
    class(GameStateFactory), pointer :: jtemp5
    allocate(this)
    this%jclass = 'RaceGameStateFactory'
    jtemp3 => GameStateFactory_jm_getInstance_0()
    this%f_START_GAME_STATE => jtemp3%jm_createGameState_1('START_GAME_STATE')
    jtemp4 => GameStateFactory_jm_getInstance_0()
    this%f_YELLOW_LIGHT_GAME_STATE => jtemp4%jm_createGameState_1('YELLOW_LIGHT_GAME_STATE')
    jtemp5 => GameStateFactory_jm_getInstance_0()
    this%f_RED_LIGHT_GAME_STATE => jtemp5%jm_createGameState_1('RED_LIGHT_GAME_STATE')
  end function

  recursive function RaceGameStateFactory_jm_getInstance_0() result(jresult)
    class(RaceGameStateFactory), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(RaceGameStateFactory_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call RaceGameStateFactory_jsetstatic_instance(RaceGameStateFactory_jnew_0())
        end if
        jresult => RaceGameStateFactory_jcast(RaceGameStateFactory_jstatic_instance())
        return
  end function
end module RaceGameStateFactory_m

