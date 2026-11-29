! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.input.form
module PrimaryWaypointHelper_m
  use JR_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  use WaypointLayer_m
  implicit none

  type, extends(JObject) :: PrimaryWaypointHelper
    class(PathFindingLayerInterface), pointer :: f_waypointLayer => null()
  contains
    procedure :: jm_getWaypointLayer_0 => PrimaryWaypointHelper_jm_getWaypointLayer_0
    procedure :: jm_setWaypointLayer_1 => PrimaryWaypointHelper_jm_setWaypointLayer_1
  end type

  class(PrimaryWaypointHelper), pointer, save :: PrimaryWaypointHelper_jcell_instance => null()
  logical, save :: PrimaryWaypointHelper_jset_instance = .false.

contains

  function PrimaryWaypointHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PrimaryWaypointHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PrimaryWaypointHelper)
      jresult => object
    end select
  end function

  function PrimaryWaypointHelper_jstatic_instance() result(jresult)
    class(PrimaryWaypointHelper), pointer :: jresult
    if (.not. PrimaryWaypointHelper_jset_instance) then
      PrimaryWaypointHelper_jset_instance = .true.
      PrimaryWaypointHelper_jcell_instance => PrimaryWaypointHelper_jnew_0()
    end if
    jresult => PrimaryWaypointHelper_jcell_instance
  end function

  subroutine PrimaryWaypointHelper_jsetstatic_instance(jvalue)
    class(PrimaryWaypointHelper), target, optional :: jvalue
    PrimaryWaypointHelper_jset_instance = .true.
    if (present(jvalue)) then
      PrimaryWaypointHelper_jcell_instance => jvalue
    else
      PrimaryWaypointHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function PrimaryWaypointHelper_jnew_0() result(this)
    class(PrimaryWaypointHelper), pointer :: this
    allocate(this)
    this%jclass = 'PrimaryWaypointHelper'
    this%f_waypointLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
        continue
  end function

  recursive function PrimaryWaypointHelper_jm_getInstance_0() result(jresult)
    class(PrimaryWaypointHelper), pointer :: jresult
        jresult => PrimaryWaypointHelper_jstatic_instance()
        return
  end function

  recursive function PrimaryWaypointHelper_jm_getWaypointLayer_0(this) result(jresult)
    class(PrimaryWaypointHelper), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        jresult => this%f_waypointLayer
        return
  end function

  recursive subroutine PrimaryWaypointHelper_jm_setWaypointLayer_1(this, j_waypointLayer)
    class(PrimaryWaypointHelper), target :: this
    class(WaypointLayer), target, optional :: j_waypointLayer
        this%f_waypointLayer => j_waypointLayer
  end subroutine
end module PrimaryWaypointHelper_m

