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
module RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use JR_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(JObject) :: RaceTrackRoadsGeographicMapCellHistoryFactory
  end type

  class(GeographicMapCellHistory), pointer, save :: RaceTrackRoadsGeographicMapCellHistoryFactory_jcell_ge_e2516f9b => null()
  logical, save :: RaceTrackRoadsGeographicMapCellHistoryFactory_jset_geo_8762fc19 = .false.

contains

  function RaceTrackRoadsGeographicMapCellHistoryFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackRoadsGeographicMapCellHistoryFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackRoadsGeographicMapCellHistoryFactory)
      jresult => object
    end select
  end function

  function RaceTrackRoadsGeographicMapCellHistoryFactory_jstatic__8b57a7cf() result(jresult)
    class(GeographicMapCellHistory), pointer :: jresult
    if (.not. RaceTrackRoadsGeographicMapCellHistoryFactory_jset_geo_8762fc19) then
      RaceTrackRoadsGeographicMapCellHistoryFactory_jset_geo_8762fc19 = .true.
      RaceTrackRoadsGeographicMapCellHistoryFactory_jcell_ge_e2516f9b => GeographicMapCellHistory_jnew_0()
    end if
    jresult => RaceTrackRoadsGeographicMapCellHistoryFactory_jcell_ge_e2516f9b
  end function

  subroutine RaceTrackRoadsGeographicMapCellHistoryFactory_jsetstat_439547ab(jvalue)
    class(GeographicMapCellHistory), target, optional :: jvalue
    RaceTrackRoadsGeographicMapCellHistoryFactory_jset_geo_8762fc19 = .true.
    if (present(jvalue)) then
      RaceTrackRoadsGeographicMapCellHistoryFactory_jcell_ge_e2516f9b => jvalue
    else
      RaceTrackRoadsGeographicMapCellHistoryFactory_jcell_ge_e2516f9b => null()
    end if
  end subroutine

  recursive function RaceTrackRoadsGeographicMapCellHistoryFactory_jnew_0() result(this)
    class(RaceTrackRoadsGeographicMapCellHistoryFactory), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackRoadsGeographicMapCellHistoryFactory'
        continue
  end function

  recursive function RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0() result(jresult)
    class(GeographicMapCellHistory), pointer :: jresult
        jresult => RaceTrackRoadsGeographicMapCellHistoryFactory_jstatic__8b57a7cf()
        return
  end function
end module RaceTrackRoadsGeographicMapCellHistoryFactory_m

