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
! package org.allbinary.graphics.j2me.workarea.tools
module PointsUtil_m
  use JR_m
  use VectorRotationGenerator_m
  use GPoint_m
  use AngleFactory_m
  use BasicArrayList_m
  use Double_m
  implicit none

  type, extends(JObject) :: PointsUtil
  contains
    procedure :: jm_doTransforms_3 => PointsUtil_jm_doTransforms_3
  end type

  class(PointsUtil), pointer, save :: PointsUtil_jcell_instance => null()
  logical, save :: PointsUtil_jset_instance = .false.

contains

  function PointsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PointsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PointsUtil)
      jresult => object
    end select
  end function

  function PointsUtil_jstatic_instance() result(jresult)
    class(PointsUtil), pointer :: jresult
    if (.not. PointsUtil_jset_instance) then
      PointsUtil_jset_instance = .true.
      PointsUtil_jcell_instance => PointsUtil_jnew_0()
    end if
    jresult => PointsUtil_jcell_instance
  end function

  subroutine PointsUtil_jsetstatic_instance(jvalue)
    class(PointsUtil), target, optional :: jvalue
    PointsUtil_jset_instance = .true.
    if (present(jvalue)) then
      PointsUtil_jcell_instance => jvalue
    else
      PointsUtil_jcell_instance => null()
    end if
  end subroutine

  function PointsUtil_jnew_0() result(this)
    class(PointsUtil), pointer :: this
    allocate(this)
    this%jclass = 'PointsUtil'
  end function

  recursive function PointsUtil_jm_getInstance_0() result(jresult)
    class(PointsUtil), pointer :: jresult
        jresult => PointsUtil_jstatic_instance()
        return
  end function

  recursive function PointsUtil_jm_doTransforms_3(this, j_pointVector, j_angle, j_fulcrumPoint) result(jresult)
    class(PointsUtil), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    real(8), value :: j_angle
    class(GPoint), target, optional :: j_fulcrumPoint
    class(BasicArrayList), pointer :: jresult
    class(VectorRotationGenerator), pointer :: jtemp1
    class(AngleFactory), pointer :: jtemp2
        jtemp2 => AngleFactory_jm_getInstance_0()
        jtemp1 => VectorRotationGenerator_jm_getInstance_0()
        jresult => jtemp1%jm_getListAtAngle_4(j_fulcrumPoint%jm_getX_0(), j_fulcrumPoint%jm_getY_0(), j_pointVector, jtemp2%jm_getAt_1(int(j_angle, 4)))
        return
  end function
end module PointsUtil_m

