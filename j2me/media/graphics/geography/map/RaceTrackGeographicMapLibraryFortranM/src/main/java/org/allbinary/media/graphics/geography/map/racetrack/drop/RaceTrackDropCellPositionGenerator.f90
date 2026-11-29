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
! package org.allbinary.media.graphics.geography.map.racetrack.drop
module RaceTrackDropCellPositionGenerator_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use CommonStrings_m
  use AllBinaryGameLayerManager_m
  use AllBinaryLayerManager_m
  use BasicGeographicMap_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellTypeFactory_m
  use BaseDropCellPositionGenerator_m
  use BaseRaceTrackGeographicMap_m
  use NullRaceTrackGeographicMap_m
  use RaceTrackGeographicMapCellType_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use RaceTrackGeographicMapInterface_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use GameTickTimeDelayHelperFactory_m
  use TimeDelayHelper_m
  use GameTickTimeDelayHelper_m
  implicit none

  type, extends(BaseDropCellPositionGenerator) :: RaceTrackDropCellPositionGenerator
    class(BasicArrayList), pointer :: f_list => null()
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
    integer(4) :: f_STRAIGHTAWAY = 0
    class(RaceTrackGeographicMapInterface), pointer :: f_raceTrackGeographicMap => null()
    class(GeographicMapCellTypeFactory), pointer :: f_raceTrackGeographicMapCellTypeFactory => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
  contains
    procedure :: jm_init_0 => RaceTrackDropCellPositionGenerator_jm_init_0
    procedure :: jm_isDropAllowedAt_1 => RaceTrackDropCellPositionGenerator_jm_isDropAllowedAt_1
    procedure :: jm_update_2 => RaceTrackDropCellPositionGenerator_jm_update_2
    procedure :: jm_processTick_1 => RaceTrackDropCellPositionGenerator_jm_processTick_1
    procedure :: jm_drop_2 => RaceTrackDropCellPositionGenerator_jm_drop_2
  end type


contains

  function RaceTrackDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackDropCellPositionGenerator)
      jresult => object
    end select
  end function

  recursive function RaceTrackDropCellPositionGenerator_jnew_0() result(this)
    class(RaceTrackDropCellPositionGenerator), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackDropCellPositionGenerator'
    this%f_list => BasicArrayListD_jnew_0()
    
    this%f_STRAIGHTAWAY = 4
    this%f_raceTrackGeographicMap => NullRaceTrackGeographicMap_jstatic_NULL_RACE_TRACK_GEO_6bfdcc92()
    this%f_raceTrackGeographicMapCellTypeFactory => GeographicMapCellTypeFactory_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
        this%f_timeDelayHelper => TimeDelayHelper_jnew_1(10000)
  end function

  recursive subroutine RaceTrackDropCellPositionGenerator_jm_init_0(this)
    class(RaceTrackDropCellPositionGenerator), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_list%jm_clear_0()
  end subroutine

  recursive function RaceTrackDropCellPositionGenerator_jm_isDropAllowedAt_1(this, j_geographicMapCellPosition) result(jresult)
    class(RaceTrackDropCellPositionGenerator), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    logical :: jsc_N72392
        j_raceTrackGeographicMapCellType => RaceTrackGeographicMapCellType_jcast(this%f_raceTrackGeographicMap%jm_getCellTypeAt_1(j_geographicMapCellPosition))
        j_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(this%f_raceTrackGeographicMapCellTypeFactory)
        jsc_N72392 = JR_same(j_raceTrackGeographicMapCellType, j_raceTrackGeographicMapCellTypeFactory%f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)
        if (.not. jsc_N72392) then
            jsc_N72392 = JR_same(j_raceTrackGeographicMapCellType, j_raceTrackGeographicMapCellTypeFactory%f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)
        end if
        if (jsc_N72392) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine RaceTrackDropCellPositionGenerator_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(RaceTrackDropCellPositionGenerator), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BaseRaceTrackGeographicMap), pointer :: j_baseRaceTrackGeographicMap
    class(GeographicMapCellHistory), pointer :: j_roadGeographicMapCellHistory
    class(BasicArrayList), pointer :: j_trackedList
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_lastIndex
    integer(4) :: j_total
    integer(4) :: j_ahead
    integer(4) :: j_index
    integer(4) :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_init_0()
        j_baseRaceTrackGeographicMap => BaseRaceTrackGeographicMap_jcast(j_geographicMapInterface)
        this%f_raceTrackGeographicMap => j_baseRaceTrackGeographicMap
        this%f_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(j_baseRaceTrackGeographicMap%jm_getGeographicMapCellTypeFactory_0())
        j_roadGeographicMapCellHistory => RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0()
        j_trackedList => j_roadGeographicMapCellHistory%jm_getTracked_0()
        continue
        j_lastIndex = (j_trackedList%jm_size_0() - 1)
        continue
        continue
        j_index = j_lastIndex
        do while ((j_index > 0))
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_trackedList%jm_get_1(j_index))
            j_total = 0
            j_ahead = j_index
            do while (this%jm_isDropAllowedAt_1(GeographicMapCellPosition_jcast(j_trackedList%jm_get_1(j_ahead))))
                j_total = j_total + 1
                if ((j_total > this%f_STRAIGHTAWAY)) then
                    jdiscardBoolean = this%f_list%jm_add_1(j_geographicMapCellPosition)
                    exit
                end if
                j_ahead = j_ahead + 1
                if ((j_ahead > j_lastIndex)) then
                    exit
                end if
            end do
            j_index = j_index - 1
        end do
        j_size = this%f_list%jm_size_0()
        j_index = (j_size - 1)
        do while ((j_index >= 0))
            call this%jm_drop_2(j_allBinaryGameLayerManager, j_index)
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine RaceTrackDropCellPositionGenerator_jm_processTick_1(this, j_allBinaryLayerManager)
    class(RaceTrackDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4) :: j_index
    class(GameTickTimeDelayHelper), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => GameTickTimeDelayHelperFactory_jm_getInstance_0()
        if (this%f_timeDelayHelper%jm_isTime_1(jtemp1%f_startTime)) then
            j_index = this%f_basicArrayListUtil%jm_getRandomIndex_1(this%f_list)
            call this%jm_drop_2(j_allBinaryLayerManager, j_index)
        end if
  end subroutine

  recursive subroutine RaceTrackDropCellPositionGenerator_jm_drop_2(this, j_allBinaryLayerManager, j_index)
    class(RaceTrackDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4), value :: j_index
    class(CommonStrings), pointer :: jtemp2
        jtemp2 => CommonStrings_jm_getInstance_0()
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine
end module RaceTrackDropCellPositionGenerator_m

function RaceTrackDropCellPositionGenerator_jnew_0_jext() result(this)
  use RaceTrackDropCellPositionGenerator_m, only: JObject, RaceTrackDropCellPositionGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RaceTrackDropCellPositionGenerator_jnew_0()
end function

