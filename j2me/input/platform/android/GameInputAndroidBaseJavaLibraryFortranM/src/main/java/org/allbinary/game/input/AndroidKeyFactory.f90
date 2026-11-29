! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidKeyFactory_m
  use JR_m
  use KeyEvent_m
  use ActivityFractureUtil_m
  use CommonPhoneStrings_m
  use AbPathData_m
  use CommonStrings_m
  use LogUtil_m
  use AndroidGameKey_m
  use Input_m
  implicit none

  type, extends(ActivityFractureUtil) :: AndroidKeyFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(AndroidGameKey), pointer :: f_UNKNOWN => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_L1 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_R1 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_THUMBR => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_THUMBL => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_START => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_MODE => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_B => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_A => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_X => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_Y => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_L2 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_R2 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_SELECT => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_C => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_Z => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_1 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_10 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_11 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_12 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_13 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_14 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_15 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_16 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_2 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_3 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_4 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_5 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_6 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_7 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_8 => null()
    class(AndroidGameKey), pointer :: f_KEYCODE_BUTTON_9 => null()
    class(AndroidGameKey), pointer :: f_SOFT_LEFT => null()
    class(AndroidGameKey), pointer :: f_SOFT_RIGHT => null()
    class(AndroidGameKey), pointer :: f_HOME => null()
    class(AndroidGameKey), pointer :: f_BACK => null()
    class(AndroidGameKey), pointer :: f_CALL => null()
    class(AndroidGameKey), pointer :: f_ENDCALL => null()
    class(AndroidGameKey), pointer :: f_ZERO => null()
    class(AndroidGameKey), pointer :: f_ONE => null()
    class(AndroidGameKey), pointer :: f_TWO => null()
    class(AndroidGameKey), pointer :: f_THREE => null()
    class(AndroidGameKey), pointer :: f_FOUR => null()
    class(AndroidGameKey), pointer :: f_FIVE => null()
    class(AndroidGameKey), pointer :: f_SIX => null()
    class(AndroidGameKey), pointer :: f_SEVEN => null()
    class(AndroidGameKey), pointer :: f_EIGHT => null()
    class(AndroidGameKey), pointer :: f_NINE => null()
    class(AndroidGameKey), pointer :: f_STAR => null()
    class(AndroidGameKey), pointer :: f_POUND => null()
    class(AndroidGameKey), pointer :: f_DPAD_UP => null()
    class(AndroidGameKey), pointer :: f_DPAD_DOWN => null()
    class(AndroidGameKey), pointer :: f_DPAD_LEFT => null()
    class(AndroidGameKey), pointer :: f_DPAD_RIGHT => null()
    class(AndroidGameKey), pointer :: f_DPAD_CENTER => null()
    class(AndroidGameKey), pointer :: f_VOLUME_UP => null()
    class(AndroidGameKey), pointer :: f_VOLUME_DOWN => null()
    class(AndroidGameKey), pointer :: f_POWER => null()
    class(AndroidGameKey), pointer :: f_CAMERA => null()
    class(AndroidGameKey), pointer :: f_CLEAR => null()
    class(AndroidGameKey), pointer :: f_A => null()
    class(AndroidGameKey), pointer :: f_B => null()
    class(AndroidGameKey), pointer :: f_C => null()
    class(AndroidGameKey), pointer :: f_D => null()
    class(AndroidGameKey), pointer :: f_E => null()
    class(AndroidGameKey), pointer :: f_F => null()
    class(AndroidGameKey), pointer :: f_G => null()
    class(AndroidGameKey), pointer :: f_H => null()
    class(AndroidGameKey), pointer :: f_I => null()
    class(AndroidGameKey), pointer :: f_J => null()
    class(AndroidGameKey), pointer :: f_K => null()
    class(AndroidGameKey), pointer :: f_L => null()
    class(AndroidGameKey), pointer :: f_M => null()
    class(AndroidGameKey), pointer :: f_N => null()
    class(AndroidGameKey), pointer :: f_O => null()
    class(AndroidGameKey), pointer :: f_P => null()
    class(AndroidGameKey), pointer :: f_Q => null()
    class(AndroidGameKey), pointer :: f_R => null()
    class(AndroidGameKey), pointer :: f_S => null()
    class(AndroidGameKey), pointer :: f_T => null()
    class(AndroidGameKey), pointer :: f_U => null()
    class(AndroidGameKey), pointer :: f_V => null()
    class(AndroidGameKey), pointer :: f_W => null()
    class(AndroidGameKey), pointer :: f_X => null()
    class(AndroidGameKey), pointer :: f_Y => null()
    class(AndroidGameKey), pointer :: f_Z => null()
    class(AndroidGameKey), pointer :: f_COMMA => null()
    class(AndroidGameKey), pointer :: f_PERIOD => null()
    class(AndroidGameKey), pointer :: f_ALT_LEFT => null()
    class(AndroidGameKey), pointer :: f_ALT_RIGHT => null()
    class(AndroidGameKey), pointer :: f_SHIFT_LEFT => null()
    class(AndroidGameKey), pointer :: f_SHIFT_RIGHT => null()
    class(AndroidGameKey), pointer :: f_TAB => null()
    class(AndroidGameKey), pointer :: f_SPACE => null()
    class(AndroidGameKey), pointer :: f_SYM => null()
    class(AndroidGameKey), pointer :: f_EXPLORER => null()
    class(AndroidGameKey), pointer :: f_ENVELOPE => null()
    class(AndroidGameKey), pointer :: f_ENTER => null()
    class(AndroidGameKey), pointer :: f_DEL => null()
    class(AndroidGameKey), pointer :: f_GRAVE => null()
    class(AndroidGameKey), pointer :: f_MINUS => null()
    class(AndroidGameKey), pointer :: f_EQUALS => null()
    class(AndroidGameKey), pointer :: f_LEFT_BRACKET => null()
    class(AndroidGameKey), pointer :: f_RIGHT_BRACKET => null()
    class(AndroidGameKey), pointer :: f_BACKSLASH => null()
    class(AndroidGameKey), pointer :: f_SEMICOLON => null()
    class(AndroidGameKey), pointer :: f_APOSTROPHE => null()
    class(AndroidGameKey), pointer :: f_SLASH => null()
    class(AndroidGameKey), pointer :: f_AT => null()
    class(AndroidGameKey), pointer :: f_NUM => null()
    class(AndroidGameKey), pointer :: f_HEADSETHOOK => null()
    class(AndroidGameKey), pointer :: f_FOCUS => null()
    class(AndroidGameKey), pointer :: f_PLUS => null()
    class(AndroidGameKey), pointer :: f_MENU => null()
    class(AndroidGameKey), pointer :: f_NOTIFICATION => null()
    class(AndroidGameKey), pointer :: f_SEARCH => null()
  contains
    procedure :: jm_init_0 => AndroidKeyFactory_jm_init_0
    procedure :: jm_isSubmission_1 => AndroidKeyFactory_jm_isSubmission_1
    procedure :: jm_isDelete_1 => AndroidKeyFactory_jm_isDelete_1
    procedure :: jm_isBackSpace_1 => AndroidKeyFactory_jm_isBackSpace_1
    procedure :: jm_isLeft_1 => AndroidKeyFactory_jm_isLeft_1
    procedure :: jm_isRight_1 => AndroidKeyFactory_jm_isRight_1
    procedure :: jm_isUp_1 => AndroidKeyFactory_jm_isUp_1
    procedure :: jm_isDown_1 => AndroidKeyFactory_jm_isDown_1
    procedure :: jm_isEnter_1 => AndroidKeyFactory_jm_isEnter_1
  end type


contains

  function AndroidKeyFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidKeyFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidKeyFactory)
      jresult => object
    end select
  end function

  function AndroidKeyFactory_jnew_0() result(this)
    class(AndroidKeyFactory), pointer :: this
    class(CommonPhoneStrings), pointer :: jtemp1
    class(CommonPhoneStrings), pointer :: jtemp2
    class(CommonPhoneStrings), pointer :: jtemp3
    class(CommonPhoneStrings), pointer :: jtemp4
    class(CommonPhoneStrings), pointer :: jtemp5
    class(CommonPhoneStrings), pointer :: jtemp6
    class(CommonPhoneStrings), pointer :: jtemp7
    class(CommonPhoneStrings), pointer :: jtemp8
    class(CommonPhoneStrings), pointer :: jtemp9
    class(CommonPhoneStrings), pointer :: jtemp10
    class(CommonPhoneStrings), pointer :: jtemp11
    class(CommonPhoneStrings), pointer :: jtemp12
    class(AbPathData), pointer :: jtemp13
    allocate(this)
    this%jclass = 'AndroidKeyFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_UNKNOWN => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_UNKNOWN(), 'UNKNOWN')
    this%f_KEYCODE_BUTTON_L1 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_R1 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_THUMBR => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_THUMBL => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_START => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_MODE => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_B => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_A => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_X => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_Y => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_L2 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_R2 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_SELECT => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_C => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_Z => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_1 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_10 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_11 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_12 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_13 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_14 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_15 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_16 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_2 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_3 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_4 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_5 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_6 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_7 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_8 => this%f_UNKNOWN
    this%f_KEYCODE_BUTTON_9 => this%f_UNKNOWN
    this%f_SOFT_LEFT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SOFT_LEFT(), 'SOFT_LEFT')
    this%f_SOFT_RIGHT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SOFT_RIGHT(), 'SOFT_RIGHT')
    this%f_HOME => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_HOME(), 'HOME')
    this%f_BACK => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BACK(), 'BACK')
    this%f_CALL => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_CALL(), 'CALL')
    this%f_ENDCALL => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_ENDCALL(), 'ENDCALL')
    jtemp1 => CommonPhoneStrings_jm_getInstance_0()
    this%f_ZERO => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_0(), jtemp1%f_ZERO)
    jtemp2 => CommonPhoneStrings_jm_getInstance_0()
    this%f_ONE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_1(), jtemp2%f_ONE)
    jtemp3 => CommonPhoneStrings_jm_getInstance_0()
    this%f_TWO => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_2(), jtemp3%f_TWO)
    jtemp4 => CommonPhoneStrings_jm_getInstance_0()
    this%f_THREE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_3(), jtemp4%f_THREE)
    jtemp5 => CommonPhoneStrings_jm_getInstance_0()
    this%f_FOUR => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_4(), jtemp5%f_FOUR)
    jtemp6 => CommonPhoneStrings_jm_getInstance_0()
    this%f_FIVE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_5(), jtemp6%f_FIVE)
    jtemp7 => CommonPhoneStrings_jm_getInstance_0()
    this%f_SIX => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_6(), jtemp7%f_SIX)
    jtemp8 => CommonPhoneStrings_jm_getInstance_0()
    this%f_SEVEN => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_7(), jtemp8%f_SEVEN)
    jtemp9 => CommonPhoneStrings_jm_getInstance_0()
    this%f_EIGHT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_8(), jtemp9%f_EIGHT)
    jtemp10 => CommonPhoneStrings_jm_getInstance_0()
    this%f_NINE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_9(), jtemp10%f_NINE)
    jtemp11 => CommonPhoneStrings_jm_getInstance_0()
    this%f_STAR => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_STAR(), jtemp11%f_STAR)
    jtemp12 => CommonPhoneStrings_jm_getInstance_0()
    this%f_POUND => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_POUND(), jtemp12%f_POUND)
    this%f_DPAD_UP => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DPAD_UP(), 'UP')
    this%f_DPAD_DOWN => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DPAD_DOWN(), 'DOWN')
    this%f_DPAD_LEFT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DPAD_LEFT(), 'LEFT')
    this%f_DPAD_RIGHT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DPAD_RIGHT(), 'RIGHT')
    this%f_DPAD_CENTER => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DPAD_CENTER(), 'CENTER')
    this%f_VOLUME_UP => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_VOLUME_UP(), 'VOLUME_UP')
    this%f_VOLUME_DOWN => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_VOLUME_DOWN(), 'VOLUME_DOWN')
    this%f_POWER => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_POWER(), 'POWER')
    this%f_CAMERA => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_CAMERA(), 'CAMERA')
    this%f_CLEAR => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_CLEAR(), 'CLEAR')
    this%f_A => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_A(), 'A')
    this%f_B => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_B(), 'B')
    this%f_C => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_C(), 'C')
    this%f_D => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_D(), 'D')
    this%f_E => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_E(), 'E')
    this%f_F => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_F(), 'F')
    this%f_G => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_G(), 'G')
    this%f_H => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_H(), 'H')
    this%f_I => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_I(), 'I')
    this%f_J => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_J(), 'J')
    this%f_K => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_K(), 'K')
    this%f_L => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_L(), 'L')
    this%f_M => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_M(), 'M')
    this%f_N => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_N(), 'N')
    this%f_O => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_O(), 'O')
    this%f_P => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_P(), 'P')
    this%f_Q => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_Q(), 'Q')
    this%f_R => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_R(), 'R')
    this%f_S => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_S(), 'S')
    this%f_T => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_T(), 'T')
    this%f_U => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_U(), 'U')
    this%f_V => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_V(), 'V')
    this%f_W => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_W(), 'W')
    this%f_X => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_X(), 'X')
    this%f_Y => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_Y(), 'Y')
    this%f_Z => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_Z(), 'Z')
    this%f_COMMA => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_COMMA(), 'COMMA')
    jtemp13 => AbPathData_jm_getInstance_0()
    this%f_PERIOD => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_PERIOD(), jtemp13%f_EXTENSION_SEP)
    this%f_ALT_LEFT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_ALT_LEFT(), 'ALT_LEFT')
    this%f_ALT_RIGHT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_ALT_RIGHT(), 'ALT_RIGHT')
    this%f_SHIFT_LEFT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SHIFT_LEFT(), 'SHIFT_LEFT')
    this%f_SHIFT_RIGHT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SHIFT_RIGHT(), 'SHIFT_RIGHT')
    this%f_TAB => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_TAB(), 'TAB')
    this%f_SPACE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SPACE(), 'SPACE')
    this%f_SYM => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SYM(), 'SYM')
    this%f_EXPLORER => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_EXPLORER(), 'EXPLORER')
    this%f_ENVELOPE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_ENVELOPE(), 'ENVELOPE')
    this%f_ENTER => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_ENTER(), 'ENTER')
    this%f_DEL => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_DEL(), 'DEL')
    this%f_GRAVE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_GRAVE(), 'GRAVE')
    this%f_MINUS => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_MINUS(), 'MINUS')
    this%f_EQUALS => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_EQUALS(), 'EQUALS')
    this%f_LEFT_BRACKET => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_LEFT_BRACKET(), 'LEFT_BRACKET')
    this%f_RIGHT_BRACKET => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_RIGHT_BRACKET(), 'RIGHT_BRACKET')
    this%f_BACKSLASH => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BACKSLASH(), 'BACKSLASH')
    this%f_SEMICOLON => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SEMICOLON(), 'SEMICOLON')
    this%f_APOSTROPHE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_APOSTROPHE(), 'APOSTROPHE')
    this%f_SLASH => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SLASH(), 'SLASH')
    this%f_AT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_AT(), 'AT')
    this%f_NUM => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_NUM(), 'NUM')
    this%f_HEADSETHOOK => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_HEADSETHOOK(), 'HEADSETHOOK')
    this%f_FOCUS => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_FOCUS(), 'FOCUS')
    this%f_PLUS => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_PLUS(), 'PLUS')
    this%f_MENU => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_MENU(), 'MENU')
    this%f_NOTIFICATION => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_NOTIFICATION(), 'NOTIFICATION')
    this%f_SEARCH => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_SEARCH(), 'SEARCH')
  end function

  recursive subroutine AndroidKeyFactory_jm_init_0(this)
    class(AndroidKeyFactory), target :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3('Start/End', this, j_commonStrings%f_INIT)
  end subroutine

  recursive function AndroidKeyFactory_jm_isSubmission_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_ENTER)) then
            jresult = .true.
            return
        else if (JR_same(j_input, this%f_DPAD_CENTER)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isDelete_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isBackSpace_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DEL)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isLeft_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DPAD_LEFT)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isRight_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DPAD_RIGHT)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isUp_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DPAD_UP)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isDown_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DPAD_DOWN)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidKeyFactory_jm_isEnter_1(this, j_input) result(jresult)
    class(AndroidKeyFactory), target :: this
    class(Input), target, optional :: j_input
    logical :: jresult
        if (JR_same(j_input, this%f_DPAD_CENTER)) then
            jresult = .true.
            return
        else if (JR_same(j_input, this%f_ENTER)) then
            jresult = .true.
            return
        else if (JR_same(j_input, this%f_CALL)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module AndroidKeyFactory_m

function AndroidKeyFactory_jnew_0_jext() result(this)
  use AndroidKeyFactory_m, only: JObject, AndroidKeyFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidKeyFactory_jnew_0()
end function

