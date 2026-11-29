! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.game.layer.waypoint
module WaypointRunnableLogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(JObject) :: WaypointRunnableLogHelper
  contains
    procedure :: jm_start_1 => WaypointRunnableLogHelper_jm_start_1
    procedure :: jm_end_1 => WaypointRunnableLogHelper_jm_end_1
  end type

  class(WaypointRunnableLogHelper), pointer, save :: WaypointRunnableLogHelper_jcell_instance => null()
  logical, save :: WaypointRunnableLogHelper_jset_instance = .false.

contains

  function WaypointRunnableLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointRunnableLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointRunnableLogHelper)
      jresult => object
    end select
  end function

  function WaypointRunnableLogHelper_jstatic_instance() result(jresult)
    class(WaypointRunnableLogHelper), pointer :: jresult
    if (.not. WaypointRunnableLogHelper_jset_instance) then
      WaypointRunnableLogHelper_jset_instance = .true.
      WaypointRunnableLogHelper_jcell_instance => WaypointRunnableLogHelper_jnew_0()
    end if
    jresult => WaypointRunnableLogHelper_jcell_instance
  end function

  subroutine WaypointRunnableLogHelper_jsetstatic_instance(jvalue)
    class(WaypointRunnableLogHelper), target, optional :: jvalue
    WaypointRunnableLogHelper_jset_instance = .true.
    if (present(jvalue)) then
      WaypointRunnableLogHelper_jcell_instance => jvalue
    else
      WaypointRunnableLogHelper_jcell_instance => null()
    end if
  end subroutine

  function WaypointRunnableLogHelper_jnew_0() result(this)
    class(WaypointRunnableLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'WaypointRunnableLogHelper'
  end function

  recursive function WaypointRunnableLogHelper_jm_getInstance_0() result(jresult)
    class(WaypointRunnableLogHelper), pointer :: jresult
        jresult => WaypointRunnableLogHelper_jstatic_instance()
        return
  end function

  recursive subroutine WaypointRunnableLogHelper_jm_start_1(this, j_pathFindingLayerInterface)
    class(WaypointRunnableLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine

  recursive subroutine WaypointRunnableLogHelper_jm_end_1(this, j_pathFindingLayerInterface)
    class(WaypointRunnableLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine
end module WaypointRunnableLogHelper_m

