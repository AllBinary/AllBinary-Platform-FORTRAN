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
module EmptyRaceRaceTrackGeographicMapCellTypeFactory_m
  use JR_m
  use CommonStrings_m
  use PathFindingNodeCostInfoData_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use RaceTrackGeographicMapCellType_m
  implicit none

  type, extends(RaceTrackGeographicMapCellTypeFactory) :: EmptyRaceRaceTrackGeographicMapCellTypeFactory
  end type

  class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer, save :: EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
  logical, save :: EmptyRaceRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .false.

contains

  function EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmptyRaceRaceTrackGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  function EmptyRaceRaceTrackGeographicMapCellTypeFactory_jstatic_d99f7f0d() result(jresult)
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    if (.not. EmptyRaceRaceTrackGeographicMapCellTypeFactory_jset_instanceC) then
      EmptyRaceRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
      EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jnew_0()
    end if
    jresult => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcell_instanceC
  end function

  subroutine EmptyRaceRaceTrackGeographicMapCellTypeFactory_jsetsta_d8fd22cf(jvalue)
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), target, optional :: jvalue
    EmptyRaceRaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => jvalue
    else
      EmptyRaceRaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
    end if
  end subroutine

  recursive function EmptyRaceRaceTrackGeographicMapCellTypeFactory_jnew_0() result(this)
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(PathFindingNodeCostInfoData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'EmptyRaceRaceTrackGeographicMapCellTypeFactory'
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp1 => PathFindingNodeCostInfoData_jm_getInstance_0()
        this%f_EMPTY_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4(j_commonStrings%f_EMPTY, 0, jtemp1%f_MAX_NODE_COST, 1)
        this%f_EASY_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Easy', 19, 1, 0)
        this%f_FINISH_LINE_ROAD_CELL_TYPE => this%f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
  end function

  recursive function EmptyRaceRaceTrackGeographicMapCellTypeFactory_jm_getInstance_0() result(jresult)
    class(EmptyRaceRaceTrackGeographicMapCellTypeFactory), pointer :: jresult
        jresult => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jstatic_d99f7f0d()
        return
  end function
end module EmptyRaceRaceTrackGeographicMapCellTypeFactory_m

function EmptyRaceRaceTrackGeographicMapCellTypeFactory_jnew_0_jext() result(this)
  use EmptyRaceRaceTrackGeographicMapCellTypeFactory_m, only: JObject, EmptyRaceRaceTrackGeographicMapCellTypeFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => EmptyRaceRaceTrackGeographicMapCellTypeFactory_jnew_0()
end function

