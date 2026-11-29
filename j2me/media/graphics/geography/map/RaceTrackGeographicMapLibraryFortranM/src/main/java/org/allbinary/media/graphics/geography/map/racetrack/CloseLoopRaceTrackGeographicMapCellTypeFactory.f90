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
! package org.allbinary.media.graphics.geography.map.racetrack
module CloseLoopRaceTrackGeographicMapCellTypeFactory_m
  use JR_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use EmptyRaceRaceTrackGeographicMapCellTypeFactory_m
  implicit none

  type, extends(RaceTrackGeographicMapCellTypeFactory) :: CloseLoopRaceTrackGeographicMapCellTypeFactory
  end type

  class(CloseLoopRaceTrackGeographicMapCellTypeFactory), pointer, save :: CloseLoopRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
  logical, save :: CloseLoopRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .false.

contains

  function CloseLoopRaceTrackGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CloseLoopRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CloseLoopRaceTrackGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  function CloseLoopRaceTrackGeographicMapCellTypeFactory_jstatic_4348724f() result(jresult)
    class(CloseLoopRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    if (.not. CloseLoopRaceTrackGeographicMapCellTypeFactory_jset_instanceC) then
      CloseLoopRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
      CloseLoopRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => CloseLoopRaceTrackGeographicMapCellTypeFactory_jnew_0()
    end if
    jresult => CloseLoopRaceTrackGeographicMapCellTypeFactory_jcell_instanceC
  end function

  subroutine CloseLoopRaceTrackGeographicMapCellTypeFactory_jsetsta_9ce9504d(jvalue)
    class(CloseLoopRaceTrackGeographicMapCellTypeFactory), target, optional :: jvalue
    CloseLoopRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      CloseLoopRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => jvalue
    else
      CloseLoopRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
    end if
  end subroutine

  recursive function CloseLoopRaceTrackGeographicMapCellTypeFactory_jnew_0() result(this)
    class(CloseLoopRaceTrackGeographicMapCellTypeFactory), pointer :: this
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'CloseLoopRaceTrackGeographicMapCellTypeFactory'
        jtemp1 => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jm_getInstance_0()
        this%f_EMPTY_CELL_TYPE => jtemp1%f_EMPTY_CELL_TYPE
        this%f_EASY_CELL_TYPE => this%f_EMPTY_CELL_TYPE
        this%f_FINISH_LINE_ROAD_CELL_TYPE => this%f_START_LINE_ROAD_CELL_TYPE
  end function

  recursive function CloseLoopRaceTrackGeographicMapCellTypeFactory_jm_getInstance_0() result(jresult)
    class(CloseLoopRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
        jresult => CloseLoopRaceTrackGeographicMapCellTypeFactory_jstatic_4348724f()
        return
  end function
end module CloseLoopRaceTrackGeographicMapCellTypeFactory_m

function CloseLoopRaceTrackGeographicMapCellTypeFactory_jnew_0_jext() result(this)
  use CloseLoopRaceTrackGeographicMapCellTypeFactory_m, only: JObject, CloseLoopRaceTrackGeographicMapCellTypeFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CloseLoopRaceTrackGeographicMapCellTypeFactory_jnew_0()
end function

