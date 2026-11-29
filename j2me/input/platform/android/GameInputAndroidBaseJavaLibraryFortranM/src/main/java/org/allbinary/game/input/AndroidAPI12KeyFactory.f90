! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidAPI12KeyFactory_m
  use JR_m
  use KeyEvent_m
  use NullUtil_m
  use AndroidAPI9KeyFactory_m
  use AndroidGameKey_m
  implicit none

  type, extends(AndroidAPI9KeyFactory) :: AndroidAPI12KeyFactory
  end type

  class(JObject), pointer, save :: AndroidAPI12KeyFactory_jcell_instance12 => null()
  logical, save :: AndroidAPI12KeyFactory_jset_instance12 = .false.

contains

  function AndroidAPI12KeyFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidAPI12KeyFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidAPI12KeyFactory)
      jresult => object
    end select
  end function

  function AndroidAPI12KeyFactory_jstatic_instance12() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. AndroidAPI12KeyFactory_jset_instance12) then
      AndroidAPI12KeyFactory_jset_instance12 = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    AndroidAPI12KeyFactory_jcell_instance12 => jtemp1%f_NULL_OBJECT
    end if
    jresult => AndroidAPI12KeyFactory_jcell_instance12
  end function

  subroutine AndroidAPI12KeyFactory_jsetstatic_instance12(jvalue)
    class(JObject), target, optional :: jvalue
    AndroidAPI12KeyFactory_jset_instance12 = .true.
    if (present(jvalue)) then
      AndroidAPI12KeyFactory_jcell_instance12 => jvalue
    else
      AndroidAPI12KeyFactory_jcell_instance12 => null()
    end if
  end subroutine

  recursive function AndroidAPI12KeyFactory_jnew_0() result(this)
    class(AndroidAPI12KeyFactory), pointer :: this
    allocate(this)
    this%jclass = 'AndroidAPI12KeyFactory'
        this%f_KEYCODE_BUTTON_1 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_1(), 'BUTTON 1')
        this%f_KEYCODE_BUTTON_10 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_10(), 'BUTTON 10')
        this%f_KEYCODE_BUTTON_11 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_11(), 'BUTTON 11')
        this%f_KEYCODE_BUTTON_12 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_12(), 'BUTTON 12')
        this%f_KEYCODE_BUTTON_13 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_13(), 'BUTTON 13')
        this%f_KEYCODE_BUTTON_14 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_14(), 'BUTTON 14')
        this%f_KEYCODE_BUTTON_15 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_15(), 'BUTTON 15')
        this%f_KEYCODE_BUTTON_16 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_16(), 'BUTTON 16')
        this%f_KEYCODE_BUTTON_2 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_2(), 'BUTTON 2')
        this%f_KEYCODE_BUTTON_3 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_3(), 'BUTTON 3')
        this%f_KEYCODE_BUTTON_4 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_4(), 'BUTTON 4')
        this%f_KEYCODE_BUTTON_5 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_5(), 'BUTTON 5')
        this%f_KEYCODE_BUTTON_6 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_6(), 'BUTTON 6')
        this%f_KEYCODE_BUTTON_7 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_7(), 'BUTTON 7')
        this%f_KEYCODE_BUTTON_8 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_8(), 'BUTTON 8')
        this%f_KEYCODE_BUTTON_9 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_9(), 'BUTTON 9')
  end function

  recursive function AndroidAPI12KeyFactory_jm_getAPI12Instance_0() result(jresult)
    class(AndroidAPI12KeyFactory), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(AndroidAPI12KeyFactory_jstatic_instance12(), jtemp2%f_NULL_OBJECT)) then
            call AndroidAPI12KeyFactory_jsetstatic_instance12(AndroidAPI12KeyFactory_jnew_0())
        end if
        jresult => AndroidAPI12KeyFactory_jcast(AndroidAPI12KeyFactory_jstatic_instance12())
        return
  end function
end module AndroidAPI12KeyFactory_m

function AndroidAPI12KeyFactory_jnew_0_jext() result(this)
  use AndroidAPI12KeyFactory_m, only: JObject, AndroidAPI12KeyFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidAPI12KeyFactory_jnew_0()
end function

