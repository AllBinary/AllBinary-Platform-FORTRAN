! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidAPI9KeyFactory_m
  use JR_m
  use KeyEvent_m
  use NullUtil_m
  use AndroidKeyFactory_m
  use AndroidGameKey_m
  implicit none

  type, extends(AndroidKeyFactory) :: AndroidAPI9KeyFactory
  end type

  class(JObject), pointer, save :: AndroidAPI9KeyFactory_jcell_instance => null()
  logical, save :: AndroidAPI9KeyFactory_jset_instance = .false.

contains

  function AndroidAPI9KeyFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidAPI9KeyFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidAPI9KeyFactory)
      jresult => object
    end select
  end function

  function AndroidAPI9KeyFactory_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. AndroidAPI9KeyFactory_jset_instance) then
      AndroidAPI9KeyFactory_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    AndroidAPI9KeyFactory_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => AndroidAPI9KeyFactory_jcell_instance
  end function

  subroutine AndroidAPI9KeyFactory_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    AndroidAPI9KeyFactory_jset_instance = .true.
    if (present(jvalue)) then
      AndroidAPI9KeyFactory_jcell_instance => jvalue
    else
      AndroidAPI9KeyFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function AndroidAPI9KeyFactory_jnew_0() result(this)
    class(AndroidAPI9KeyFactory), pointer :: this
    allocate(this)
    this%jclass = 'AndroidAPI9KeyFactory'
        this%f_KEYCODE_BUTTON_L1 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_L1(), 'BUTTON L1')
        this%f_KEYCODE_BUTTON_R1 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_R1(), 'BUTTON R1')
        this%f_KEYCODE_BUTTON_THUMBR => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_THUMBR(), 'BUTTON THUMBR')
        this%f_KEYCODE_BUTTON_THUMBL => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_THUMBL(), 'BUTTON THUMBL')
        this%f_KEYCODE_BUTTON_START => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_START(), 'BUTTON START')
        this%f_KEYCODE_BUTTON_MODE => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_MODE(), 'BUTTON MODE')
        this%f_KEYCODE_BUTTON_B => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_B(), 'BUTTON B')
        this%f_KEYCODE_BUTTON_A => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_A(), 'BUTTON A')
        this%f_KEYCODE_BUTTON_X => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_X(), 'BUTTON X')
        this%f_KEYCODE_BUTTON_Y => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_Y(), 'BUTTON Y')
        this%f_KEYCODE_BUTTON_L2 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_L2(), 'BUTTON L2')
        this%f_KEYCODE_BUTTON_R2 => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_R2(), 'BUTTON R2')
        this%f_KEYCODE_BUTTON_SELECT => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_SELECT(), 'BUTTON SELECT')
        this%f_KEYCODE_BUTTON_C => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_C(), 'BUTTON C')
        this%f_KEYCODE_BUTTON_Z => AndroidGameKey_jnew_2(KeyEvent_jstatic_KEYCODE_BUTTON_Z(), 'BUTTON Z')
  end function

  recursive function AndroidAPI9KeyFactory_jm_getInstance_0() result(jresult)
    class(AndroidAPI9KeyFactory), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(AndroidAPI9KeyFactory_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call AndroidAPI9KeyFactory_jsetstatic_instance(AndroidAPI9KeyFactory_jnew_0())
        end if
        jresult => AndroidAPI9KeyFactory_jcast(AndroidAPI9KeyFactory_jstatic_instance())
        return
  end function
end module AndroidAPI9KeyFactory_m

function AndroidAPI9KeyFactory_jnew_0_jext() result(this)
  use AndroidAPI9KeyFactory_m, only: JObject, AndroidAPI9KeyFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidAPI9KeyFactory_jnew_0()
end function

