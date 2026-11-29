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
module NormalRaceTrackGeographicMapCellTypeFactory_m
  use JR_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use EmptyRaceRaceTrackGeographicMapCellTypeFactory_m
  implicit none

  type, extends(RaceTrackGeographicMapCellTypeFactory) :: NormalRaceTrackGeographicMapCellTypeFactory
  end type

  class(NormalRaceTrackGeographicMapCellTypeFactory), pointer, save :: NormalRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
  logical, save :: NormalRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .false.

contains

  function NormalRaceTrackGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NormalRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NormalRaceTrackGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  function NormalRaceTrackGeographicMapCellTypeFactory_jstatic_instanceC() result(jresult)
    class(NormalRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    if (.not. NormalRaceTrackGeographicMapCellTypeFactory_jset_instanceC) then
      NormalRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
      NormalRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => NormalRaceTrackGeographicMapCellTypeFactory_jnew_0()
    end if
    jresult => NormalRaceTrackGeographicMapCellTypeFactory_jcell_instanceC
  end function

  subroutine NormalRaceTrackGeographicMapCellTypeFactory_jsetstatic_cc1610f8(jvalue)
    class(NormalRaceTrackGeographicMapCellTypeFactory), target, optional :: jvalue
    NormalRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      NormalRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => jvalue
    else
      NormalRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
    end if
  end subroutine

  recursive function NormalRaceTrackGeographicMapCellTypeFactory_jnew_0() result(this)
    class(NormalRaceTrackGeographicMapCellTypeFactory), pointer :: this
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'NormalRaceTrackGeographicMapCellTypeFactory'
        jtemp1 => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jm_getInstance_0()
        this%f_EMPTY_CELL_TYPE => jtemp1%f_EMPTY_CELL_TYPE
        this%f_EASY_CELL_TYPE => this%f_EMPTY_CELL_TYPE
        this%f_FINISH_LINE_ROAD_CELL_TYPE => this%f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
  end function

  recursive function NormalRaceTrackGeographicMapCellTypeFactory_jm_getInstance_0() result(jresult)
    class(NormalRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
        jresult => NormalRaceTrackGeographicMapCellTypeFactory_jstatic_instanceC()
        return
  end function
end module NormalRaceTrackGeographicMapCellTypeFactory_m

function NormalRaceTrackGeographicMapCellTypeFactory_jnew_0_jext() result(this)
  use NormalRaceTrackGeographicMapCellTypeFactory_m, only: JObject, NormalRaceTrackGeographicMapCellTypeFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NormalRaceTrackGeographicMapCellTypeFactory_jnew_0()
end function

