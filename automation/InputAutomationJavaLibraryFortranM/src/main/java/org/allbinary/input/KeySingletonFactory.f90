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
! package org.allbinary.input
module KeySingletonFactory_m
  use JR_m
  use KeyEvent_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use ABHashtable_m
  use Integer_m
  implicit none

  type, extends(JObject) :: KeySingletonFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(ABHashtable), pointer, save :: KeySingletonFactory_jcell_keyStringHashtable => null()
  logical, save :: KeySingletonFactory_jset_keyStringHashtable = .false.
  integer(4), allocatable, save :: KeySingletonFactory_jcell_keyArray(:)
  logical, save :: KeySingletonFactory_jset_keyArray = .false.

contains

  function KeySingletonFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeySingletonFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeySingletonFactory)
      jresult => object
    end select
  end function

  function KeySingletonFactory_jstatic_keyStringHashtable() result(jresult)
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. KeySingletonFactory_jset_keyStringHashtable) then
      KeySingletonFactory_jset_keyStringHashtable = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    KeySingletonFactory_jcell_keyStringHashtable => jtemp1%jm_createHashtable_0()
    end if
    jresult => KeySingletonFactory_jcell_keyStringHashtable
  end function

  subroutine KeySingletonFactory_jsetstatic_keyStringHashtable(jvalue)
    class(ABHashtable), target, optional :: jvalue
    KeySingletonFactory_jset_keyStringHashtable = .true.
    if (present(jvalue)) then
      KeySingletonFactory_jcell_keyStringHashtable => jvalue
    else
      KeySingletonFactory_jcell_keyStringHashtable => null()
    end if
  end subroutine

  function KeySingletonFactory_jstatic_keyArray() result(jresult)
    integer(4), allocatable :: jresult(:)
    if (.not. KeySingletonFactory_jset_keyArray) then
      KeySingletonFactory_jset_keyArray = .true.
      KeySingletonFactory_jcell_keyArray = [integer(4) :: KeyEvent_jstatic_VK_0(), KeyEvent_jstatic_VK_1(), KeyEvent_jstatic_VK_2(), KeyEvent_jstatic_VK_3(), KeyEvent_jstatic_VK_4(), KeyEvent_jstatic_VK_5(), KeyEvent_jstatic_VK_6(), KeyEvent_jstatic_VK_7(), KeyEvent_jstatic_VK_8(), KeyEvent_jstatic_VK_9(), KeyEvent_jstatic_VK_A(), KeyEvent_jstatic_VK_B(), KeyEvent_jstatic_VK_C(), KeyEvent_jstatic_VK_D(), KeyEvent_jstatic_VK_E(), KeyEvent_jstatic_VK_F(), KeyEvent_jstatic_VK_G(), KeyEvent_jstatic_VK_H(), KeyEvent_jstatic_VK_I(), KeyEvent_jstatic_VK_J(), KeyEvent_jstatic_VK_K(), KeyEvent_jstatic_VK_L(), KeyEvent_jstatic_VK_M(), KeyEvent_jstatic_VK_N(), KeyEvent_jstatic_VK_O(), KeyEvent_jstatic_VK_Q(), KeyEvent_jstatic_VK_R(), KeyEvent_jstatic_VK_S(), KeyEvent_jstatic_VK_T(), KeyEvent_jstatic_VK_U(), KeyEvent_jstatic_VK_V(), KeyEvent_jstatic_VK_W(), KeyEvent_jstatic_VK_X(), KeyEvent_jstatic_VK_Y(), KeyEvent_jstatic_VK_Z(), KeyEvent_jstatic_VK_NUMPAD0(), KeyEvent_jstatic_VK_NUMPAD1(), KeyEvent_jstatic_VK_NUMPAD2(), KeyEvent_jstatic_VK_NUMPAD3(), KeyEvent_jstatic_VK_NUMPAD4(), KeyEvent_jstatic_VK_NUMPAD5(), KeyEvent_jstatic_VK_NUMPAD6(), KeyEvent_jstatic_VK_NUMPAD7(), KeyEvent_jstatic_VK_NUMPAD8(), KeyEvent_jstatic_VK_NUMPAD9(), KeyEvent_jstatic_VK_NUM_LOCK(), KeyEvent_jstatic_VK_F1(), KeyEvent_jstatic_VK_F2(), KeyEvent_jstatic_VK_F3(), KeyEvent_jstatic_VK_F4(), KeyEvent_jstatic_VK_F5(), KeyEvent_jstatic_VK_F6(), KeyEvent_jstatic_VK_F7(), KeyEvent_jstatic_VK_F8(), KeyEvent_jstatic_VK_F9(), KeyEvent_jstatic_VK_F10(), KeyEvent_jstatic_VK_F11(), KeyEvent_jstatic_VK_F12(), KeyEvent_jstatic_VK_F13(), KeyEvent_jstatic_VK_F14(), KeyEvent_jstatic_VK_F15(), KeyEvent_jstatic_VK_F16(), KeyEvent_jstatic_VK_F17(), KeyEvent_jstatic_VK_F18(), KeyEvent_jstatic_VK_F19(), KeyEvent_jstatic_VK_F20(), KeyEvent_jstatic_VK_F21(), KeyEvent_jstatic_VK_F22(), KeyEvent_jstatic_VK_F23(), KeyEvent_jstatic_VK_F24(), KeyEvent_jstatic_VK_ACCEPT(), KeyEvent_jstatic_VK_ADD(), KeyEvent_jstatic_VK_AGAIN(), KeyEvent_jstatic_VK_ALL_CANDIDATES(), KeyEvent_jstatic_VK_ALPHANUMERIC(), KeyEvent_jstatic_VK_ALT(), KeyEvent_jstatic_VK_ALT_GRAPH(), KeyEvent_jstatic_VK_AMPERSAND(), KeyEvent_jstatic_VK_ASTERISK(), KeyEvent_jstatic_VK_AT(), KeyEvent_jstatic_VK_BACK_QUOTE(), KeyEvent_jstatic_VK_BACK_SLASH(), KeyEvent_jstatic_VK_BACK_SPACE(), KeyEvent_jstatic_VK_BEGIN(), KeyEvent_jstatic_VK_BRACELEFT(), KeyEvent_jstatic_VK_BRACERIGHT(), KeyEvent_jstatic_VK_CANCEL(), KeyEvent_jstatic_VK_CAPS_LOCK(), KeyEvent_jstatic_VK_CIRCUMFLEX(), KeyEvent_jstatic_VK_CLEAR(), KeyEvent_jstatic_VK_CLOSE_BRACKET(), KeyEvent_jstatic_VK_CODE_INPUT(), KeyEvent_jstatic_VK_COLON(), KeyEvent_jstatic_VK_COMMA(), KeyEvent_jstatic_VK_COMPOSE(), KeyEvent_jstatic_VK_CONTEXT_MENU(), KeyEvent_jstatic_VK_CONTROL(), KeyEvent_jstatic_VK_CONVERT(), KeyEvent_jstatic_VK_COPY(), KeyEvent_jstatic_VK_CUT(), KeyEvent_jstatic_VK_DEAD_ABOVEDOT(), KeyEvent_jstatic_VK_DEAD_ABOVERING(), KeyEvent_jstatic_VK_DEAD_ACUTE(), KeyEvent_jstatic_VK_DEAD_BREVE(), KeyEvent_jstatic_VK_DEAD_CARON(), KeyEvent_jstatic_VK_DEAD_CEDILLA(), KeyEvent_jstatic_VK_DEAD_CIRCUMFLEX(), KeyEvent_jstatic_VK_DEAD_DIAERESIS(), KeyEvent_jstatic_VK_DEAD_DOUBLEACUTE(), KeyEvent_jstatic_VK_DEAD_GRAVE(), KeyEvent_jstatic_VK_DEAD_IOTA(), KeyEvent_jstatic_VK_DEAD_MACRON(), KeyEvent_jstatic_VK_DEAD_OGONEK(), KeyEvent_jstatic_VK_DEAD_SEMIVOICED_SOUND(), KeyEvent_jstatic_VK_DEAD_TILDE(), KeyEvent_jstatic_VK_DEAD_VOICED_SOUND(), KeyEvent_jstatic_VK_DECIMAL(), KeyEvent_jstatic_VK_DELETE(), KeyEvent_jstatic_VK_DIVIDE(), KeyEvent_jstatic_VK_DOLLAR(), KeyEvent_jstatic_VK_DOWN(), KeyEvent_jstatic_VK_END(), KeyEvent_jstatic_VK_ENTER(), KeyEvent_jstatic_VK_EQUALS(), KeyEvent_jstatic_VK_ESCAPE(), KeyEvent_jstatic_VK_EURO_SIGN(), KeyEvent_jstatic_VK_EXCLAMATION_MARK(), KeyEvent_jstatic_VK_FINAL(), KeyEvent_jstatic_VK_FIND(), KeyEvent_jstatic_VK_FULL_WIDTH(), KeyEvent_jstatic_VK_GREATER(), KeyEvent_jstatic_VK_HALF_WIDTH(), KeyEvent_jstatic_VK_HELP(), KeyEvent_jstatic_VK_HIRAGANA(), KeyEvent_jstatic_VK_HOME(), KeyEvent_jstatic_VK_INPUT_METHOD_ON_OFF(), KeyEvent_jstatic_VK_INSERT(), KeyEvent_jstatic_VK_INVERTED_EXCLAMATION_MARK(), KeyEvent_jstatic_VK_JAPANESE_HIRAGANA(), KeyEvent_jstatic_VK_JAPANESE_KATAKANA(), KeyEvent_jstatic_VK_JAPANESE_ROMAN(), KeyEvent_jstatic_VK_KANA(), KeyEvent_jstatic_VK_KANA_LOCK(), KeyEvent_jstatic_VK_KANJI(), KeyEvent_jstatic_VK_KATAKANA(), KeyEvent_jstatic_VK_KP_DOWN(), KeyEvent_jstatic_VK_KP_LEFT(), KeyEvent_jstatic_VK_KP_RIGHT(), KeyEvent_jstatic_VK_KP_UP(), KeyEvent_jstatic_VK_LEFT(), KeyEvent_jstatic_VK_LEFT_PARENTHESIS(), KeyEvent_jstatic_VK_LESS(), KeyEvent_jstatic_VK_META(), KeyEvent_jstatic_VK_MINUS(), KeyEvent_jstatic_VK_MODECHANGE(), KeyEvent_jstatic_VK_MULTIPLY(), KeyEvent_jstatic_VK_NONCONVERT(), KeyEvent_jstatic_VK_NUMBER_SIGN(), KeyEvent_jstatic_VK_OPEN_BRACKET(), KeyEvent_jstatic_VK_PAGE_DOWN(), KeyEvent_jstatic_VK_PAGE_UP(), KeyEvent_jstatic_VK_PASTE(), KeyEvent_jstatic_VK_PAUSE(), KeyEvent_jstatic_VK_PERIOD(), KeyEvent_jstatic_VK_PLUS(), KeyEvent_jstatic_VK_PREVIOUS_CANDIDATE(), KeyEvent_jstatic_VK_PRINTSCREEN(), KeyEvent_jstatic_VK_PROPS(), KeyEvent_jstatic_VK_QUOTE(), KeyEvent_jstatic_VK_QUOTEDBL(), KeyEvent_jstatic_VK_RIGHT(), KeyEvent_jstatic_VK_RIGHT_PARENTHESIS(), KeyEvent_jstatic_VK_SCROLL_LOCK(), KeyEvent_jstatic_VK_SEMICOLON(), KeyEvent_jstatic_VK_SEPARATER(), KeyEvent_jstatic_VK_SEPARATOR(), KeyEvent_jstatic_VK_SHIFT(), KeyEvent_jstatic_VK_SLASH(), KeyEvent_jstatic_VK_SPACE(), KeyEvent_jstatic_VK_STOP(), KeyEvent_jstatic_VK_SUBTRACT(), KeyEvent_jstatic_VK_TAB(), KeyEvent_jstatic_VK_UNDEFINED(), KeyEvent_jstatic_VK_UNDERSCORE(), KeyEvent_jstatic_VK_UNDO(), KeyEvent_jstatic_VK_UP(), KeyEvent_jstatic_VK_WINDOWS()]
    end if
    jresult = KeySingletonFactory_jcell_keyArray
  end function

  subroutine KeySingletonFactory_jsetstatic_keyArray(jvalue)
    integer(4) :: jvalue(:)
    KeySingletonFactory_jset_keyArray = .true.
    KeySingletonFactory_jcell_keyArray = jvalue
  end subroutine

  recursive function KeySingletonFactory_jnew_0() result(this)
    class(KeySingletonFactory), pointer :: this
    allocate(this)
    this%jclass = 'KeySingletonFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function KeySingletonFactory_jm_getHashtable_0() result(jresult)
    class(ABHashtable), pointer :: jresult
        jresult => KeySingletonFactory_jstatic_keyStringHashtable()
        return
  end function

  recursive function KeySingletonFactory_jm_getInstance_1(j_index) result(jresult)
    integer(4), value :: j_index
    integer(4) :: jresult
        jresult = JR_intString(j_index)
        return
  end function

  recursive function KeySingletonFactory_jm_getArray_0() result(jresult)
    integer(4), allocatable :: jresult(:)
        jresult = KeySingletonFactory_jstatic_keyArray()
        return
  end function
end module KeySingletonFactory_m

