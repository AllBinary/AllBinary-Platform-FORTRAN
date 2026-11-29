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
! package org.allbinary.input.automation
module PointHelper_m
  use JR_m
  use PointFactory_m
  use Point_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: PointHelper
  end type

  real(8), save :: PointHelper_jcell_two
  logical, save :: PointHelper_jset_two = .false.

contains

  function PointHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PointHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PointHelper)
      jresult => object
    end select
  end function

  function PointHelper_jstatic_two() result(jresult)
    real(8) :: jresult
    if (.not. PointHelper_jset_two) then
      PointHelper_jset_two = .true.
      PointHelper_jcell_two = 2.0d0
    end if
    jresult = PointHelper_jcell_two
  end function

  subroutine PointHelper_jsetstatic_two(jvalue)
    real(8), value :: jvalue
    PointHelper_jset_two = .true.
    PointHelper_jcell_two = jvalue
  end subroutine

  recursive function PointHelper_jnew_0() result(this)
    class(PointHelper), pointer :: this
    allocate(this)
    this%jclass = 'PointHelper'
        continue
  end function

  recursive function PointHelper_jm_getCenterPoint_1(j_rectangle) result(jresult)
    class(Rectangle), target, optional :: j_rectangle
    class(Point), pointer :: jresult
    real(8) :: j_x
    real(8) :: j_y
        j_x = (real(j_rectangle%jm_getX_0(), 8) + (real(j_rectangle%jm_getWidth_0(), 8) / PointHelper_jstatic_two()))
        j_y = (real(j_rectangle%jm_getY_0(), 8) + (real(j_rectangle%jm_getHeight_0(), 8) / PointHelper_jstatic_two()))
        jresult => PointFactory_jm_getInstance_2(JR_d2i(real(j_x, 8)), JR_d2i(real(j_y, 8)))
        return
  end function
end module PointHelper_m

