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
module RaceTrackGeographicMapCellTypes_m
  use JR_m
  use RaceTrackGeographicMapCellType_m
  implicit none

  type, extends(JObject) :: RaceTrackGeographicMapCellTypes
    class(RaceTrackGeographicMapCellType), pointer :: f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_TOP_LEFT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_TOP_RIGHT_TURN_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_START_LINE_ROAD_CELL_TYPE => null()
    class(RaceTrackGeographicMapCellType), pointer :: f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE => null()
  end type

  class(RaceTrackGeographicMapCellTypes), pointer, save :: RaceTrackGeographicMapCellTypes_jcell_instance => null()
  logical, save :: RaceTrackGeographicMapCellTypes_jset_instance = .false.

contains

  function RaceTrackGeographicMapCellTypes_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapCellTypes), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapCellTypes)
      jresult => object
    end select
  end function

  function RaceTrackGeographicMapCellTypes_jstatic_instance() result(jresult)
    class(RaceTrackGeographicMapCellTypes), pointer :: jresult
    if (.not. RaceTrackGeographicMapCellTypes_jset_instance) then
      RaceTrackGeographicMapCellTypes_jset_instance = .true.
      RaceTrackGeographicMapCellTypes_jcell_instance => RaceTrackGeographicMapCellTypes_jnew_0()
    end if
    jresult => RaceTrackGeographicMapCellTypes_jcell_instance
  end function

  subroutine RaceTrackGeographicMapCellTypes_jsetstatic_instance(jvalue)
    class(RaceTrackGeographicMapCellTypes), target, optional :: jvalue
    RaceTrackGeographicMapCellTypes_jset_instance = .true.
    if (present(jvalue)) then
      RaceTrackGeographicMapCellTypes_jcell_instance => jvalue
    else
      RaceTrackGeographicMapCellTypes_jcell_instance => null()
    end if
  end subroutine

  recursive function RaceTrackGeographicMapCellTypes_jnew_0() result(this)
    class(RaceTrackGeographicMapCellTypes), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackGeographicMapCellTypes'
    
    
    
    
    
    
    
    
        this%f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Bottom Left Turn', 1, 1, 0)
        this%f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Bottom Right Turn', 2, 1, 0)
        this%f_TOP_LEFT_TURN_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Top Left Turn', 3, 1, 0)
        this%f_TOP_RIGHT_TURN_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Top Right Turne', 4, 1, 0)
        this%f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Horizontal Straight', 5, 1, 0)
        this%f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Vertical Straight', 6, 1, 0)
        this%f_START_LINE_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Start Line', 7, 1, 0)
        this%f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE => RaceTrackGeographicMapCellType_jnew_4('Finish Line', 8, 1, 0)
  end function

  recursive function RaceTrackGeographicMapCellTypes_jm_getInstance_0() result(jresult)
    class(RaceTrackGeographicMapCellTypes), pointer :: jresult
        jresult => RaceTrackGeographicMapCellTypes_jstatic_instance()
        return
  end function
end module RaceTrackGeographicMapCellTypes_m

