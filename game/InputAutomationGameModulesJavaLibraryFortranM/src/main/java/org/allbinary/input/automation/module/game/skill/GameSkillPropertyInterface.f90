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
! package org.allbinary.input.automation.module.game.skill
module GameSkillPropertyInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: GameSkillPropertyInterface
  contains
    procedure :: jm_getName_0 => GameSkillPropertyInterface_jm_getName_0
    procedure :: jm_getValue_0 => GameSkillPropertyInterface_jm_getValue_0
  end type


contains

  function GameSkillPropertyInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameSkillPropertyInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameSkillPropertyInterface)
      jresult => object
    end select
  end function

  function GameSkillPropertyInterface_jnew_0() result(this)
    class(GameSkillPropertyInterface), pointer :: this
    allocate(this)
    this%jclass = 'GameSkillPropertyInterface'
  end function

  recursive function GameSkillPropertyInterface_jm_getName_0(this) result(jresult)
    class(GameSkillPropertyInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GameSkillPropertyInterface.getName'
  end function

  recursive function GameSkillPropertyInterface_jm_getValue_0(this) result(jresult)
    class(GameSkillPropertyInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GameSkillPropertyInterface.getValue'
  end function
end module GameSkillPropertyInterface_m

