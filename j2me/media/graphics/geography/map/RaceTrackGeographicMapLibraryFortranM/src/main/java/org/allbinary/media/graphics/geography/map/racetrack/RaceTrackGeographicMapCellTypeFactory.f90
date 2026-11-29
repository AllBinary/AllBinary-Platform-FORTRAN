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
module RaceTrackGeographicMapCellTypeFactory_m
  use JR_m
  use GeographicMapCellType_m
  use GeographicMapCellTypeFactory_m
  use RaceTrackGeographicMapCellType_m
  use RaceTrackGeographicMapCellTypes_m
  implicit none

  type, extends(GeographicMapCellTypeFactory) :: RaceTrackGeographicMapCellTypeFactory
    class(GeographicMapCellType), pointer :: f_EMPTY_CELL_TYPE => null()
    class(GeographicMapCellType), pointer :: f_EASY_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_TOP_LEFT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_TOP_RIGHT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_START_LINE_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE => null()
    class(GeographicMapCellType), pointer :: f_FINISH_LINE_ROAD_CELL_TYPE => null()
  contains
    procedure :: jm_getStartType_0 => RaceTrackGeographicMapCellTypeFactory_jm_getStartType_0
    procedure :: jm_getEndType_0 => RaceTrackGeographicMapCellTypeFactory_jm_getEndType_0
    procedure :: jm_getEmptyType_0 => RaceTrackGeographicMapCellTypeFactory_jm_getEmptyType_0
    procedure :: jm_isPath_1 => RaceTrackGeographicMapCellTypeFactory_jm_isPath_1
  end type

  class(RaceTrackGeographicMapCellTypeFactory), pointer, save :: RaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
  logical, save :: RaceTrackGeographicMapCellTypeFactory_jset_instanceC = .false.

contains

  function RaceTrackGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  function RaceTrackGeographicMapCellTypeFactory_jstatic_instanceC() result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: jresult
    if (.not. RaceTrackGeographicMapCellTypeFactory_jset_instanceC) then
      RaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
      RaceTrackGeographicMapCellTypeFactory_jcell_instanceC => RaceTrackGeographicMapCellTypeFactory_jnew_0()
    end if
    jresult => RaceTrackGeographicMapCellTypeFactory_jcell_instanceC
  end function

  subroutine RaceTrackGeographicMapCellTypeFactory_jsetstatic_instanceC(jvalue)
    class(RaceTrackGeographicMapCellTypeFactory), target, optional :: jvalue
    RaceTrackGeographicMapCellTypeFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      RaceTrackGeographicMapCellTypeFactory_jcell_instanceC => jvalue
    else
      RaceTrackGeographicMapCellTypeFactory_jcell_instanceC => null()
    end if
  end subroutine

  recursive function RaceTrackGeographicMapCellTypeFactory_jnew_0() result(this)
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: this
    class(RaceTrackGeographicMapCellTypes), pointer :: j_raceTrackGeographicMapCellTypes
    allocate(this)
    this%jclass = 'RaceTrackGeographicMapCellTypeFactory'
    this%f_EMPTY_CELL_TYPE => GeographicMapCellType_jnew_2(0, (-1))
    this%f_EASY_CELL_TYPE => this%f_EMPTY_CELL_TYPE
    
    
    
    
    
    
    
    
    this%f_FINISH_LINE_ROAD_CELL_TYPE => GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
        j_raceTrackGeographicMapCellTypes => RaceTrackGeographicMapCellTypes_jm_getInstance_0()
        this%f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        this%f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        this%f_TOP_LEFT_TURN_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_TOP_LEFT_TURN_ROAD_CELL_TYPE
        this%f_TOP_RIGHT_TURN_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_TOP_RIGHT_TURN_ROAD_CELL_TYPE
        this%f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        this%f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        this%f_START_LINE_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_START_LINE_ROAD_CELL_TYPE
        this%f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE => j_raceTrackGeographicMapCellTypes%f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
  end function

  recursive function RaceTrackGeographicMapCellTypeFactory_jm_getInstance_0() result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: jresult
        jresult => RaceTrackGeographicMapCellTypeFactory_jstatic_instanceC()
        return
  end function

  recursive function RaceTrackGeographicMapCellTypeFactory_jm_getStartType_0(this) result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_START_LINE_ROAD_CELL_TYPE%jm_getType_0()
        return
  end function

  recursive function RaceTrackGeographicMapCellTypeFactory_jm_getEndType_0(this) result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_FINISH_LINE_ROAD_CELL_TYPE%jm_getType_0()
        return
  end function

  recursive function RaceTrackGeographicMapCellTypeFactory_jm_getEmptyType_0(this) result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_EMPTY_CELL_TYPE%jm_getType_0()
        return
  end function

  recursive function RaceTrackGeographicMapCellTypeFactory_jm_isPath_1(this, j_cellType) result(jresult)
    class(RaceTrackGeographicMapCellTypeFactory), target :: this
    class(GeographicMapCellType), target, optional :: j_cellType
    logical :: jresult
        if (((.not. JR_same(j_cellType, this%f_EMPTY_CELL_TYPE)) .and. (.not. JR_same(j_cellType, this%f_EASY_CELL_TYPE)))) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module RaceTrackGeographicMapCellTypeFactory_m

function RaceTrackGeographicMapCellTypeFactory_jnew_0_jext() result(this)
  use RaceTrackGeographicMapCellTypeFactory_m, only: JObject, RaceTrackGeographicMapCellTypeFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RaceTrackGeographicMapCellTypeFactory_jnew_0()
end function

