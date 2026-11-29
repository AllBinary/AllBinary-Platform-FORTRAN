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
module GameSkill_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StdUtil_m
  use StringMaker_m
  use CommonSeps_m
  use GameSkillType_m
  use GameSkillPropertyInterface_m
  implicit none

  type, extends(JObject) :: GameSkill
    class(GameSkillType), pointer :: f_gameSkillType => null()
    character(len=:), allocatable :: f_extra
    integer(4) :: f_time = 0
    class(BasicArrayList), pointer :: f_vector => null()
    character(len=:), allocatable :: f_GAME_SKILL_LABEL
    character(len=:), allocatable :: f_EXTRA_LABEL
    character(len=:), allocatable :: f_TIME_LABEL
  contains
    procedure :: jm_getGameSkillType_0 => GameSkill_jm_getGameSkillType_0
    procedure :: jm_setGameSkillType_1 => GameSkill_jm_setGameSkillType_1
    procedure :: jm_getExtra_0 => GameSkill_jm_getExtra_0
    procedure :: jm_setExtra_1 => GameSkill_jm_setExtra_1
    procedure :: jm_getTime_0 => GameSkill_jm_getTime_0
    procedure :: jm_setTime_1 => GameSkill_jm_setTime_1
    procedure :: jm_addProperty_1 => GameSkill_jm_addProperty_1
    procedure :: jm_getProperties_0 => GameSkill_jm_getProperties_0
    procedure :: jm_toString_0 => GameSkill_jm_toString_0
  end type

  class(HashMap), pointer, save :: GameSkill_jcell_hashMap => null()
  logical, save :: GameSkill_jset_hashMap = .false.

contains

  function GameSkill_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameSkill), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameSkill)
      jresult => object
    end select
  end function

  function GameSkill_jstatic_hashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. GameSkill_jset_hashMap) then
      GameSkill_jset_hashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    GameSkill_jcell_hashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => GameSkill_jcell_hashMap
  end function

  subroutine GameSkill_jsetstatic_hashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    GameSkill_jset_hashMap = .true.
    if (present(jvalue)) then
      GameSkill_jcell_hashMap => jvalue
    else
      GameSkill_jcell_hashMap => null()
    end if
  end subroutine

  recursive function GameSkill_jnew_3(j_gameSkillType, j_extra, j_time) result(this)
    class(GameSkillType), target, optional :: j_gameSkillType
    character(len=*), intent(in) :: j_extra
    integer(4), value :: j_time
    class(GameSkill), pointer :: this
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(GameSkillType), pointer :: jtemp6
    class(CommonSeps), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GameSkill'
    this%f_extra = ''
    this%f_GAME_SKILL_LABEL = ''
    this%f_EXTRA_LABEL = ''
    this%f_TIME_LABEL = ''
    
    
    
    
    this%f_GAME_SKILL_LABEL = 'GameSkill: '
    this%f_EXTRA_LABEL = 'Extra: '
    this%f_TIME_LABEL = 'Time: '
        call this%jm_setGameSkillType_1(j_gameSkillType)
        call this%jm_setExtra_1(j_extra)
        call this%jm_setTime_1(j_time)
        this%f_vector => BasicArrayListD_jnew_0()
        jtemp6 => this%jm_getGameSkillType_0()
        jtemp7 => CommonSeps_jm_getInstance_0()
        jtemp5 => StringMaker_jnew_0()
        jtemp4 => jtemp5%jm_append_1(jtemp6%jm_getName_0())
        jtemp3 => jtemp4%jm_append_1(jtemp7%f_SPACE)
        jtemp2 => jtemp3%jm_append_1(j_extra)
        associate (jstaticref1 => GameSkill_jstatic_hashMap())
        jdiscardRef => jstaticref1%jm_put_2(jtemp2%jm_toString_0(), this)
        end associate
  end function

  recursive function GameSkill_jm_getGameSkillType_0(this) result(jresult)
    class(GameSkill), target :: this
    class(GameSkillType), pointer :: jresult
        jresult => this%f_gameSkillType
        return
  end function

  recursive subroutine GameSkill_jm_setGameSkillType_1(this, j_gameSkillType)
    class(GameSkill), target :: this
    class(GameSkillType), target, optional :: j_gameSkillType
        this%f_gameSkillType => j_gameSkillType
  end subroutine

  recursive function GameSkill_jm_getExtra_0(this) result(jresult)
    class(GameSkill), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_extra
        return
  end function

  recursive subroutine GameSkill_jm_setExtra_1(this, j_extra)
    class(GameSkill), target :: this
    character(len=*), intent(in) :: j_extra
        this%f_extra = j_extra
  end subroutine

  recursive function GameSkill_jm_getTime_0(this) result(jresult)
    class(GameSkill), target :: this
    integer(4) :: jresult
        jresult = this%f_time
        return
  end function

  recursive subroutine GameSkill_jm_setTime_1(this, j_time)
    class(GameSkill), target :: this
    integer(4), value :: j_time
        this%f_time = j_time
  end subroutine

  recursive subroutine GameSkill_jm_addProperty_1(this, j_gameSkillPropertyInterface)
    class(GameSkill), target :: this
    class(GameSkillPropertyInterface), target, optional :: j_gameSkillPropertyInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_vector%jm_add_1(j_gameSkillPropertyInterface)
  end subroutine

  recursive function GameSkill_jm_getProperties_0(this) result(jresult)
    class(GameSkill), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_vector
        return
  end function

  recursive function GameSkill_jm_getInstance_2(j_gameSkillType, j_extra) result(jresult)
    class(GameSkillType), target, optional :: j_gameSkillType
    character(len=*), intent(in) :: j_extra
    class(GameSkill), pointer :: jresult
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(CommonSeps), pointer :: jtemp12
        jtemp12 => CommonSeps_jm_getInstance_0()
        jtemp11 => StringMaker_jnew_0()
        jtemp10 => jtemp11%jm_append_1(j_gameSkillType%jm_getName_0())
        jtemp9 => jtemp10%jm_append_1(jtemp12%f_SPACE)
        jtemp8 => jtemp9%jm_append_1(j_extra)
        associate (jstaticref2 => GameSkill_jstatic_hashMap())
        jresult => GameSkill_jcast(jstaticref2%jm_get_1(jtemp8%jm_toString_0()))
        end associate
        return
  end function

  recursive function GameSkill_jm_toString_0(this) result(jresult)
    class(GameSkill), target :: this
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringBuffer
    class(GameSkillType), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_GAME_SKILL_LABEL)
        jtemp13 => this%jm_getGameSkillType_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp13%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_EXTRA_LABEL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getExtra_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_TIME_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendlong_1(int(this%jm_getTime_0(), 8))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module GameSkill_m

