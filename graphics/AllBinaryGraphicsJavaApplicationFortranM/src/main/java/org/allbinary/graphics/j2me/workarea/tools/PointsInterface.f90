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
module PointsInterface_m
  use JR_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: PointsInterface
  contains
    procedure :: jm_getPoints_0 => PointsInterface_jm_getPoints_0
    procedure :: jm_addPoints_1 => PointsInterface_jm_addPoints_1
  end type


contains

  function PointsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PointsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PointsInterface)
      jresult => object
    end select
  end function

  function PointsInterface_jnew_0() result(this)
    class(PointsInterface), pointer :: this
    allocate(this)
    this%jclass = 'PointsInterface'
  end function

  recursive function PointsInterface_jm_getPoints_0(this) result(jresult)
    class(PointsInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PointsInterface.getPoints'
  end function

  recursive subroutine PointsInterface_jm_addPoints_1(this, j_vector)
    class(PointsInterface), target :: this
    class(BasicArrayList), target, optional :: j_vector
    error stop 'AbstractMethodError: PointsInterface.addPoints'
  end subroutine
end module PointsInterface_m

