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
module KeyUtil_m
  use JR_m
  use KeyEvent_m
  implicit none

  type, extends(JObject) :: KeyUtil
  end type


contains

  function KeyUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyUtil)
      jresult => object
    end select
  end function

  recursive function KeyUtil_jnew_0() result(this)
    class(KeyUtil), pointer :: this
    allocate(this)
    this%jclass = 'KeyUtil'
        continue
  end function

  recursive function KeyUtil_jm_isNormallyDisplayed_1(j_keyCode) result(jresult)
    integer(4), value :: j_keyCode
    logical :: jresult
        associate (jswitch1 => j_keyCode)
        if (jswitch1 == KeyEvent_jstatic_VK_SPACE() .or. jswitch1 == KeyEvent_jstatic_VK_COMMA() .or. jswitch1 == KeyEvent_jstatic_VK_MINUS() .or. jswitch1 == KeyEvent_jstatic_VK_PERIOD() .or. jswitch1 == KeyEvent_jstatic_VK_SLASH() .or. jswitch1 == KeyEvent_jstatic_VK_0() .or. jswitch1 == KeyEvent_jstatic_VK_1() .or. jswitch1 == KeyEvent_jstatic_VK_2() .or. jswitch1 == KeyEvent_jstatic_VK_3() .or. jswitch1 == KeyEvent_jstatic_VK_4() .or. jswitch1 == KeyEvent_jstatic_VK_5() .or. jswitch1 == KeyEvent_jstatic_VK_6() .or. jswitch1 == KeyEvent_jstatic_VK_7() .or. jswitch1 == KeyEvent_jstatic_VK_8() .or. jswitch1 == KeyEvent_jstatic_VK_9() .or. jswitch1 == KeyEvent_jstatic_VK_SEMICOLON() .or. jswitch1 == KeyEvent_jstatic_VK_EQUALS() .or. jswitch1 == KeyEvent_jstatic_VK_A() .or. jswitch1 == KeyEvent_jstatic_VK_B() .or. jswitch1 == KeyEvent_jstatic_VK_C() .or. jswitch1 == KeyEvent_jstatic_VK_D() .or. jswitch1 == KeyEvent_jstatic_VK_E() .or. jswitch1 == KeyEvent_jstatic_VK_F() .or. jswitch1 == KeyEvent_jstatic_VK_G() .or. jswitch1 == KeyEvent_jstatic_VK_H() .or. jswitch1 == KeyEvent_jstatic_VK_I() .or. jswitch1 == KeyEvent_jstatic_VK_J() .or. jswitch1 == KeyEvent_jstatic_VK_K() .or. jswitch1 == KeyEvent_jstatic_VK_L() .or. jswitch1 == KeyEvent_jstatic_VK_M() .or. jswitch1 == KeyEvent_jstatic_VK_N() .or. jswitch1 == KeyEvent_jstatic_VK_O() .or. jswitch1 == KeyEvent_jstatic_VK_P() .or. jswitch1 == KeyEvent_jstatic_VK_Q() .or. jswitch1 == KeyEvent_jstatic_VK_R() .or. jswitch1 == KeyEvent_jstatic_VK_S() .or. jswitch1 == KeyEvent_jstatic_VK_T() .or. jswitch1 == KeyEvent_jstatic_VK_U() .or. jswitch1 == KeyEvent_jstatic_VK_V() .or. jswitch1 == KeyEvent_jstatic_VK_W() .or. jswitch1 == KeyEvent_jstatic_VK_X() .or. jswitch1 == KeyEvent_jstatic_VK_Y() .or. jswitch1 == KeyEvent_jstatic_VK_Z() .or. jswitch1 == KeyEvent_jstatic_VK_OPEN_BRACKET() .or. jswitch1 == KeyEvent_jstatic_VK_BACK_SLASH() .or. jswitch1 == KeyEvent_jstatic_VK_CLOSE_BRACKET() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD0() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD1() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD2() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD3() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD4() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD5() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD6() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD7() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD8() .or. jswitch1 == KeyEvent_jstatic_VK_NUMPAD9() .or. jswitch1 == KeyEvent_jstatic_VK_MULTIPLY() .or. jswitch1 == KeyEvent_jstatic_VK_ADD() .or. jswitch1 == KeyEvent_jstatic_VK_SEPARATER() .or. jswitch1 == KeyEvent_jstatic_VK_SUBTRACT() .or. jswitch1 == KeyEvent_jstatic_VK_DECIMAL() .or. jswitch1 == KeyEvent_jstatic_VK_DIVIDE()) then
                jresult = .true.
                return
        else
                jresult = .false.
                return
        end if
        end associate
  end function
end module KeyUtil_m

