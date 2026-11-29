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
module GameSkillType_m
  use JR_m
  implicit none

  type, extends(JObject) :: GameSkillType
    character(len=:), allocatable :: f_SPELL_GAME_SKILL_TYPE
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_getName_0 => GameSkillType_jm_getName_0
    procedure :: jm_setName_1 => GameSkillType_jm_setName_1
    procedure :: jm_toString_0 => GameSkillType_jm_toString_0
  end type

  class(GameSkillType), pointer, save :: GameSkillType_jcell_MANA => null()
  logical, save :: GameSkillType_jset_MANA = .false.
  class(GameSkillType), pointer, save :: GameSkillType_jcell_REPLENISH => null()
  logical, save :: GameSkillType_jset_REPLENISH = .false.
  class(GameSkillType), pointer, save :: GameSkillType_jcell_TIMED => null()
  logical, save :: GameSkillType_jset_TIMED = .false.
  class(GameSkillType), pointer, save :: GameSkillType_jcell_ATTACK => null()
  logical, save :: GameSkillType_jset_ATTACK = .false.
  class(GameSkillType), pointer, save :: GameSkillType_jcell_TRANSPORT => null()
  logical, save :: GameSkillType_jset_TRANSPORT = .false.

contains

  function GameSkillType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameSkillType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameSkillType)
      jresult => object
    end select
  end function

  function GameSkillType_jstatic_MANA() result(jresult)
    class(GameSkillType), pointer :: jresult
    if (.not. GameSkillType_jset_MANA) then
      GameSkillType_jset_MANA = .true.
      GameSkillType_jcell_MANA => GameSkillType_jnew_1('Mana')
    end if
    jresult => GameSkillType_jcell_MANA
  end function

  subroutine GameSkillType_jsetstatic_MANA(jvalue)
    class(GameSkillType), target, optional :: jvalue
    GameSkillType_jset_MANA = .true.
    if (present(jvalue)) then
      GameSkillType_jcell_MANA => jvalue
    else
      GameSkillType_jcell_MANA => null()
    end if
  end subroutine

  function GameSkillType_jstatic_REPLENISH() result(jresult)
    class(GameSkillType), pointer :: jresult
    if (.not. GameSkillType_jset_REPLENISH) then
      GameSkillType_jset_REPLENISH = .true.
      GameSkillType_jcell_REPLENISH => GameSkillType_jnew_1('Replenish')
    end if
    jresult => GameSkillType_jcell_REPLENISH
  end function

  subroutine GameSkillType_jsetstatic_REPLENISH(jvalue)
    class(GameSkillType), target, optional :: jvalue
    GameSkillType_jset_REPLENISH = .true.
    if (present(jvalue)) then
      GameSkillType_jcell_REPLENISH => jvalue
    else
      GameSkillType_jcell_REPLENISH => null()
    end if
  end subroutine

  function GameSkillType_jstatic_TIMED() result(jresult)
    class(GameSkillType), pointer :: jresult
    if (.not. GameSkillType_jset_TIMED) then
      GameSkillType_jset_TIMED = .true.
      GameSkillType_jcell_TIMED => GameSkillType_jnew_1('Timed')
    end if
    jresult => GameSkillType_jcell_TIMED
  end function

  subroutine GameSkillType_jsetstatic_TIMED(jvalue)
    class(GameSkillType), target, optional :: jvalue
    GameSkillType_jset_TIMED = .true.
    if (present(jvalue)) then
      GameSkillType_jcell_TIMED => jvalue
    else
      GameSkillType_jcell_TIMED => null()
    end if
  end subroutine

  function GameSkillType_jstatic_ATTACK() result(jresult)
    class(GameSkillType), pointer :: jresult
    if (.not. GameSkillType_jset_ATTACK) then
      GameSkillType_jset_ATTACK = .true.
      GameSkillType_jcell_ATTACK => GameSkillType_jnew_1('Attack')
    end if
    jresult => GameSkillType_jcell_ATTACK
  end function

  subroutine GameSkillType_jsetstatic_ATTACK(jvalue)
    class(GameSkillType), target, optional :: jvalue
    GameSkillType_jset_ATTACK = .true.
    if (present(jvalue)) then
      GameSkillType_jcell_ATTACK => jvalue
    else
      GameSkillType_jcell_ATTACK => null()
    end if
  end subroutine

  function GameSkillType_jstatic_TRANSPORT() result(jresult)
    class(GameSkillType), pointer :: jresult
    if (.not. GameSkillType_jset_TRANSPORT) then
      GameSkillType_jset_TRANSPORT = .true.
      GameSkillType_jcell_TRANSPORT => GameSkillType_jnew_1('Transport')
    end if
    jresult => GameSkillType_jcell_TRANSPORT
  end function

  subroutine GameSkillType_jsetstatic_TRANSPORT(jvalue)
    class(GameSkillType), target, optional :: jvalue
    GameSkillType_jset_TRANSPORT = .true.
    if (present(jvalue)) then
      GameSkillType_jcell_TRANSPORT => jvalue
    else
      GameSkillType_jcell_TRANSPORT => null()
    end if
  end subroutine

  recursive function GameSkillType_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(GameSkillType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GameSkillType'
    this%f_SPELL_GAME_SKILL_TYPE = ''
    this%f_name = ''
    this%f_SPELL_GAME_SKILL_TYPE = 'SpellGameSkillType: '
    
        call this%jm_setName_1(j_name)
  end function

  recursive function GameSkillType_jm_getName_0(this) result(jresult)
    class(GameSkillType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine GameSkillType_jm_setName_1(this, j_name)
    class(GameSkillType), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function GameSkillType_jm_toString_0(this) result(jresult)
    class(GameSkillType), target :: this
    character(len=:), allocatable :: jresult
        jresult = (this%f_SPELL_GAME_SKILL_TYPE // this%jm_getName_0())
        return
  end function
end module GameSkillType_m

