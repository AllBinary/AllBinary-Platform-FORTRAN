! Generated Code Do Not Modify
! package org.allbinary.animation
module FixedPoint_m
  use JR_m
  implicit none

  type, extends(JObject) :: FixedPoint
    integer(4) :: f_ONE = 0
  contains
    procedure :: jm_toFixed_1 => FixedPoint_jm_toFixed_1
    procedure :: jm_toFixed_1b => FixedPoint_jm_toFixed_1b
    procedure :: jm_mul_2 => FixedPoint_jm_mul_2
    procedure :: jm_div_2 => FixedPoint_jm_div_2
    procedure :: jm_toInt_1 => FixedPoint_jm_toInt_1
  end type

  class(FixedPoint), pointer, save :: FixedPoint_jcell_instance => null()
  logical, save :: FixedPoint_jset_instance = .false.

contains

  function FixedPoint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FixedPoint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FixedPoint)
      jresult => object
    end select
  end function

  function FixedPoint_jstatic_instance() result(jresult)
    class(FixedPoint), pointer :: jresult
    if (.not. FixedPoint_jset_instance) then
      FixedPoint_jset_instance = .true.
      FixedPoint_jcell_instance => FixedPoint_jnew_0()
    end if
    jresult => FixedPoint_jcell_instance
  end function

  subroutine FixedPoint_jsetstatic_instance(jvalue)
    class(FixedPoint), target, optional :: jvalue
    FixedPoint_jset_instance = .true.
    if (present(jvalue)) then
      FixedPoint_jcell_instance => jvalue
    else
      FixedPoint_jcell_instance => null()
    end if
  end subroutine

  function FixedPoint_jnew_0() result(this)
    class(FixedPoint), pointer :: this
    allocate(this)
    this%jclass = 'FixedPoint'
    this%f_ONE = shiftl(1, iand(16, 31))
  end function

  recursive function FixedPoint_jm_getInstance_0() result(jresult)
    class(FixedPoint), pointer :: jresult
        jresult => FixedPoint_jstatic_instance()
        return
  end function

  recursive function FixedPoint_jm_toFixed_1(this, j_val) result(jresult)
    class(FixedPoint), target :: this
    real(8), value :: j_val
    integer(4) :: jresult
        jresult = JR_d2i(real(((j_val * 65536.0d0)), 8))
        return
  end function

  recursive function FixedPoint_jm_toFixed_1b(this, j_val) result(jresult)
    class(FixedPoint), target :: this
    real(4), value :: j_val
    integer(4) :: jresult
        jresult = JR_d2i(real(((j_val * 65536.0)), 8))
        return
  end function

  recursive function FixedPoint_jm_mul_2(this, j_a, j_b) result(jresult)
    class(FixedPoint), target :: this
    integer(4), value :: j_a
    integer(4), value :: j_b
    integer(4) :: jresult
        jresult = JR_l2i((shifta(((int(j_a, 8) * int(j_b, 8))), iand(16, 63))))
        return
  end function

  recursive function FixedPoint_jm_div_2(this, j_a, j_b) result(jresult)
    class(FixedPoint), target :: this
    integer(4), value :: j_a
    integer(4), value :: j_b
    integer(4) :: jresult
        jresult = JR_l2i((((shiftl((int(j_a, 8)), iand(16, 63))) / int(j_b, 8))))
        return
  end function

  recursive function FixedPoint_jm_toInt_1(this, j_fixed) result(jresult)
    class(FixedPoint), target :: this
    integer(4), value :: j_fixed
    integer(4) :: jresult
        jresult = shifta(j_fixed, iand(16, 31))
        return
  end function
end module FixedPoint_m

