! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidNumberKeyToJ2MECanvasNumberKey_m
  use JR_m
  use Canvas_m
  use KeyEvent_m
  implicit none

  type, extends(JObject) :: AndroidNumberKeyToJ2MECanvasNumberKey
  end type

  integer(4), allocatable, save :: AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad(:)
  logical, save :: AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf = .false.

contains

  function AndroidNumberKeyToJ2MECanvasNumberKey_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidNumberKeyToJ2MECanvasNumberKey), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidNumberKeyToJ2MECanvasNumberKey)
      jresult => object
    end select
  end function

  function AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9() result(jresult)
    integer(4), allocatable :: jresult(:)
    if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) then
      AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf = .true.
      AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = JR_newIntArray(17)
    end if
    jresult = AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad
  end function

  subroutine AndroidNumberKeyToJ2MECanvasNumberKey_jsetstatic_andro_901d0eed(jvalue)
    integer(4) :: jvalue(:)
    AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf = .true.
    AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = jvalue
  end subroutine

  recursive function AndroidNumberKeyToJ2MECanvasNumberKey_jnew_0() result(this)
    class(AndroidNumberKeyToJ2MECanvasNumberKey), pointer :: this
    allocate(this)
    this%jclass = 'AndroidNumberKeyToJ2MECanvasNumberKey'
        continue
  end function

  recursive subroutine AndroidNumberKeyToJ2MECanvasNumberKey_jm_init_0()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_0()) + 1) = Canvas_jstatic_KEY_NUM0()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_1()) + 1) = Canvas_jstatic_KEY_NUM1()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_2()) + 1) = Canvas_jstatic_KEY_NUM2()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_3()) + 1) = Canvas_jstatic_KEY_NUM3()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_4()) + 1) = Canvas_jstatic_KEY_NUM4()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_5()) + 1) = Canvas_jstatic_KEY_NUM5()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_6()) + 1) = Canvas_jstatic_KEY_NUM6()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_7()) + 1) = Canvas_jstatic_KEY_NUM7()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_8()) + 1) = Canvas_jstatic_KEY_NUM8()
        if (.not. AndroidNumberKeyToJ2MECanvasNumberKey_jset_androidtoJa_7d54a0bf) AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad = AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9()
        AndroidNumberKeyToJ2MECanvasNumberKey_jcell_androidtoJ_e706f1ad((KeyEvent_jstatic_KEYCODE_9()) + 1) = Canvas_jstatic_KEY_NUM9()
  end subroutine

  recursive function AndroidNumberKeyToJ2MECanvasNumberKey_jm_getKey_1(j_key) result(jresult)
    integer(4), value :: j_key
    integer(4) :: jresult
    integer(4) :: j_value
        if ((j_key < size(AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9(), 1))) then
            associate (jstaticref1 => AndroidNumberKeyToJ2MECanvasNumberKey_jstatic_androidt_684e40f9())
            j_value = jstaticref1((j_key) + 1)
            end associate
            if ((j_value /= 0)) then
                jresult = j_value
                return
            end if
        end if
        jresult = j_key
        return
  end function
end module AndroidNumberKeyToJ2MECanvasNumberKey_m

