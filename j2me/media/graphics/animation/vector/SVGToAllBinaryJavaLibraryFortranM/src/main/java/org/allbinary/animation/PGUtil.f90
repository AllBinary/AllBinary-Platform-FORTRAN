! Generated Code Do Not Modify
! package org.allbinary.animation
module PGUtil_m
  use JR_m
  use FixedPoint_m
  implicit none

  type, extends(JObject) :: PGUtil
  contains
    procedure :: jm_flattenCubicBezier_12 => PGUtil_jm_flattenCubicBezier_12
  end type

  class(PGUtil), pointer, save :: PGUtil_jcell_instance => null()
  logical, save :: PGUtil_jset_instance = .false.

contains

  function PGUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PGUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PGUtil)
      jresult => object
    end select
  end function

  function PGUtil_jstatic_instance() result(jresult)
    class(PGUtil), pointer :: jresult
    if (.not. PGUtil_jset_instance) then
      PGUtil_jset_instance = .true.
      PGUtil_jcell_instance => PGUtil_jnew_0()
    end if
    jresult => PGUtil_jcell_instance
  end function

  subroutine PGUtil_jsetstatic_instance(jvalue)
    class(PGUtil), target, optional :: jvalue
    PGUtil_jset_instance = .true.
    if (present(jvalue)) then
      PGUtil_jcell_instance => jvalue
    else
      PGUtil_jcell_instance => null()
    end if
  end subroutine

  function PGUtil_jnew_0() result(this)
    class(PGUtil), pointer :: this
    allocate(this)
    this%jclass = 'PGUtil'
  end function

  recursive function PGUtil_jm_getInstance_0() result(jresult)
    class(PGUtil), pointer :: jresult
        jresult => PGUtil_jstatic_instance()
        return
  end function

  recursive subroutine PGUtil_jm_flattenCubicBezier_12(this, j_x0, j_y0, j_x1, j_y1, j_x2, j_y2, j_x3, j_y3, j_outX, j_outY, j_count, j_maxPoints)
    class(PGUtil), target :: this
    integer(4), value :: j_x0
    integer(4), value :: j_y0
    integer(4), value :: j_x1
    integer(4), value :: j_y1
    integer(4), value :: j_x2
    integer(4), value :: j_y2
    integer(4), value :: j_x3
    integer(4), value :: j_y3
    integer(4) :: j_outX(:)
    integer(4) :: j_outY(:)
    integer(4) :: j_count(:)
    integer(4), value :: j_maxPoints
    class(FixedPoint), pointer :: j_fixedPoint
    integer(4) :: j_steps
    integer(4) :: j_t
    integer(4) :: j_mt
    integer(4) :: j_mt3
    integer(4) :: j_mt2t3
    integer(4) :: j_mtt23
    integer(4) :: j_t3
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_i
        j_fixedPoint => FixedPoint_jm_getInstance_0()
        j_steps = 10
        j_i = 1
        do while ((j_i <= j_steps))
            j_t = j_fixedPoint%jm_div_2(j_fixedPoint%jm_toFixed_1(real(j_i, 8)), j_fixedPoint%jm_toFixed_1(real(j_steps, 8)))
            j_mt = (j_fixedPoint%f_ONE - j_t)
            j_mt3 = j_fixedPoint%jm_mul_2(j_fixedPoint%jm_mul_2(j_mt, j_mt), j_mt)
            j_mt2t3 = (3 * j_fixedPoint%jm_mul_2(j_fixedPoint%jm_mul_2(j_mt, j_mt), j_t))
            j_mtt23 = (3 * j_fixedPoint%jm_mul_2(j_fixedPoint%jm_mul_2(j_mt, j_t), j_t))
            j_t3 = j_fixedPoint%jm_mul_2(j_fixedPoint%jm_mul_2(j_t, j_t), j_t)
            j_x = (((j_fixedPoint%jm_mul_2(j_mt3, j_x0) + j_fixedPoint%jm_mul_2(j_mt2t3, j_x1)) + j_fixedPoint%jm_mul_2(j_mtt23, j_x2)) + j_fixedPoint%jm_mul_2(j_t3, j_x3))
            j_y = (((j_fixedPoint%jm_mul_2(j_mt3, j_y0) + j_fixedPoint%jm_mul_2(j_mt2t3, j_y1)) + j_fixedPoint%jm_mul_2(j_mtt23, j_y2)) + j_fixedPoint%jm_mul_2(j_t3, j_y3))
            if ((j_count((0) + 1) < j_maxPoints)) then
                j_outX((j_count((0) + 1)) + 1) = j_x
                j_outY((j_count((0) + 1)) + 1) = j_y
                j_count((0) + 1) = j_count((0) + 1) + 1
            end if
            j_i = j_i + 1
        end do
  end subroutine
end module PGUtil_m

