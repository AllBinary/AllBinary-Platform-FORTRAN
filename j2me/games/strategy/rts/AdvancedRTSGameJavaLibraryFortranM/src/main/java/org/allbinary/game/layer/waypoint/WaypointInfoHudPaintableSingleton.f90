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
! package org.allbinary.game.layer.waypoint
module WaypointInfoHudPaintableSingleton_m
  use JR_m
  use WaypointInfoHudPaintable_m
  implicit none

  type, extends(JObject) :: WaypointInfoHudPaintableSingleton
  end type

  class(WaypointInfoHudPaintable), pointer, save :: WaypointInfoHudPaintableSingleton_jcell_instance => null()
  logical, save :: WaypointInfoHudPaintableSingleton_jset_instance = .false.

contains

  function WaypointInfoHudPaintableSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointInfoHudPaintableSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointInfoHudPaintableSingleton)
      jresult => object
    end select
  end function

  function WaypointInfoHudPaintableSingleton_jstatic_instance() result(jresult)
    class(WaypointInfoHudPaintable), pointer :: jresult
    if (.not. WaypointInfoHudPaintableSingleton_jset_instance) then
      WaypointInfoHudPaintableSingleton_jset_instance = .true.
      WaypointInfoHudPaintableSingleton_jcell_instance => WaypointInfoHudPaintable_jnew_0()
    end if
    jresult => WaypointInfoHudPaintableSingleton_jcell_instance
  end function

  subroutine WaypointInfoHudPaintableSingleton_jsetstatic_instance(jvalue)
    class(WaypointInfoHudPaintable), target, optional :: jvalue
    WaypointInfoHudPaintableSingleton_jset_instance = .true.
    if (present(jvalue)) then
      WaypointInfoHudPaintableSingleton_jcell_instance => jvalue
    else
      WaypointInfoHudPaintableSingleton_jcell_instance => null()
    end if
  end subroutine

  function WaypointInfoHudPaintableSingleton_jnew_0() result(this)
    class(WaypointInfoHudPaintableSingleton), pointer :: this
    allocate(this)
    this%jclass = 'WaypointInfoHudPaintableSingleton'
  end function

  recursive function WaypointInfoHudPaintableSingleton_jm_getInstance_0() result(jresult)
    class(WaypointInfoHudPaintable), pointer :: jresult
        jresult => WaypointInfoHudPaintableSingleton_jstatic_instance()
        return
  end function
end module WaypointInfoHudPaintableSingleton_m

