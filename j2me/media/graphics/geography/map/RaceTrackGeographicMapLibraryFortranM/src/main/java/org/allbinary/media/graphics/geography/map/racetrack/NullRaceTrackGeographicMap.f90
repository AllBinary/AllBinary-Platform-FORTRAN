! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module NullRaceTrackGeographicMap_m
  use JR_m
  use AllBinaryTiledLayer_m
  use BasicColor_m
  use ABLayer_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellType_m
  use Integer_m
  use RaceTrackGeographicMapInterface_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  implicit none

  type, extends(RaceTrackGeographicMapInterface) :: NullRaceTrackGeographicMap
  contains
    procedure :: jm_getId_0 => NullRaceTrackGeographicMap_jm_getId_0
    procedure :: jm_getName_0 => NullRaceTrackGeographicMap_jm_getName_0
    procedure :: jm_reset_0 => NullRaceTrackGeographicMap_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => NullRaceTrackGeographicMap_jm_getAllBinaryTiledLayer_0
    procedure :: jm_getCellPositionsAt_3 => NullRaceTrackGeographicMap_jm_getCellPositionsAt_3
    procedure :: jm_getCellPositionAtXY_2 => NullRaceTrackGeographicMap_jm_getCellPositionAtXY_2
    procedure :: jm_getCellPositionAtXYNoThrow_2 => NullRaceTrackGeographicMap_jm_getCellPositionAtXYNoThrow_2
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => NullRaceTrackGeographicMap_jm_getCellTypeFromMapCellTypeInt_1
    procedure :: jm_getCellTypeAtXY_2 => NullRaceTrackGeographicMap_jm_getCellTypeAtXY_2
    procedure :: jm_getCellTypeAt_1 => NullRaceTrackGeographicMap_jm_getCellTypeAt_1
    procedure :: jm_getGeographicMapCellPositionFactory_0 => NullRaceTrackGeographicMap_jm_getGeographicMapCellPosi_7f4305f2
    procedure :: jm_getGeographicMapCellPositionFactoryInterface_0 => NullRaceTrackGeographicMap_jm_getGeographicMapCellPosi_23d4b569
    procedure :: jm_getForegroundBasicColor_0 => NullRaceTrackGeographicMap_jm_getForegroundBasicColor_0
    procedure :: jm_getBackgroundBasicColor_0 => NullRaceTrackGeographicMap_jm_getBackgroundBasicColor_0
    procedure :: jm_getRaceTrackInfo_0 => NullRaceTrackGeographicMap_jm_getRaceTrackInfo_0
    procedure :: jm_setRaceTrackInfo_1 => NullRaceTrackGeographicMap_jm_setRaceTrackInfo_1
    procedure :: jm_getRaceTrackData_0 => NullRaceTrackGeographicMap_jm_getRaceTrackData_0
    procedure :: jm_setRaceTrackData_1 => NullRaceTrackGeographicMap_jm_setRaceTrackData_1
  end type

  class(NullRaceTrackGeographicMap), pointer, save :: NullRaceTrackGeographicMap_jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP => null()
  logical, save :: NullRaceTrackGeographicMap_jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP = .false.

contains

  function NullRaceTrackGeographicMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullRaceTrackGeographicMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullRaceTrackGeographicMap)
      jresult => object
    end select
  end function

  function NullRaceTrackGeographicMap_jstatic_NULL_RACE_TRACK_GEO_6bfdcc92() result(jresult)
    class(NullRaceTrackGeographicMap), pointer :: jresult
    if (.not. NullRaceTrackGeographicMap_jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP) then
      NullRaceTrackGeographicMap_jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP = .true.
      NullRaceTrackGeographicMap_jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP => NullRaceTrackGeographicMap_jnew_0()
    end if
    jresult => NullRaceTrackGeographicMap_jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP
  end function

  subroutine NullRaceTrackGeographicMap_jsetstatic_NULL_RACE_TRACK__53e4cf4a(jvalue)
    class(NullRaceTrackGeographicMap), target, optional :: jvalue
    NullRaceTrackGeographicMap_jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP = .true.
    if (present(jvalue)) then
      NullRaceTrackGeographicMap_jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP => jvalue
    else
      NullRaceTrackGeographicMap_jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP => null()
    end if
  end subroutine

  function NullRaceTrackGeographicMap_jnew_0() result(this)
    class(NullRaceTrackGeographicMap), pointer :: this
    allocate(this)
    this%jclass = 'NullRaceTrackGeographicMap'
  end function

  recursive function NullRaceTrackGeographicMap_jm_getId_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getName_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRaceTrackGeographicMap_jm_reset_0(this)
    class(NullRaceTrackGeographicMap), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRaceTrackGeographicMap_jm_getAllBinaryTiledLayer_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellPositionsAt_3(this, j_layer, j_currentCellPositionArray, j_cellPositionArray) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(ABLayer), target, optional :: j_layer
    type(JRef) :: j_currentCellPositionArray(:,:)
    type(JRef) :: j_cellPositionArray(:,:)
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellPositionAtXY_2(this, j_x, j_y) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellPositionAtXYNoThrow_2(this, j_x, j_y) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellTypeFromMapCellTypeInt_1(this, j_cellTypeId) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellTypeAtXY_2(this, j_x, j_y) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellType), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getCellTypeAt_1(this, j_geographicMapCellPosition) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(GeographicMapCellType), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getGeographicMapCellPosi_7f4305f2(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getGeographicMapCellPosi_23d4b569(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(GeographicMapCellPositionFactoryInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getForegroundBasicColor_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRaceTrackGeographicMap_jm_getRaceTrackInfo_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(RaceTrackInfo), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRaceTrackGeographicMap_jm_setRaceTrackInfo_1(this, j_aRaceTrackInfo)
    class(NullRaceTrackGeographicMap), target :: this
    class(RaceTrackInfo), target, optional :: j_aRaceTrackInfo
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRaceTrackGeographicMap_jm_getRaceTrackData_0(this) result(jresult)
    class(NullRaceTrackGeographicMap), target :: this
    class(RaceTrackData), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRaceTrackGeographicMap_jm_setRaceTrackData_1(this, j_raceTrackData)
    class(NullRaceTrackGeographicMap), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module NullRaceTrackGeographicMap_m

