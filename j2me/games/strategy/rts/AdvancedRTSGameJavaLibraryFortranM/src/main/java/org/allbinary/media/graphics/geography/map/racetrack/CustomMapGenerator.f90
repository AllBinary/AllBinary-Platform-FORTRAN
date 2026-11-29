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
! package org.allbinary.media.graphics.geography.map.racetrack
module CustomMapGenerator_m
  use JR_m
  use AdvancedRTSGameLayer_m
  use WaypointLayer_m
  use CellPosition_m
  use AllBinaryLayer_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellTypeFactory_m
  use DropCellPositionHistory_m
  use CustomMapGeneratorBase_m
  use RaceTrackGeographicMap_m
  use RaceTrackData_m
  implicit none

  type, extends(CustomMapGeneratorBase) :: CustomMapGenerator
    integer(4), allocatable :: f_customMapArray(:,:)
    class(RaceTrackGeographicMap), pointer :: f_raceTrackGeographicMap => null()
    class(GeographicMapCellTypeFactory), pointer :: f_geographicMapCellTypeFactory => null()
    class(DropCellPositionHistory), pointer :: f_dropCellPositionHistory => null()
  contains
    procedure :: jm_copyMapIntoCustomMap_0 => CustomMapGenerator_jm_copyMapIntoCustomMap_0
    procedure :: jm_getCustomType_3 => CustomMapGenerator_jm_getCustomType_3
    procedure :: jm_getCustomMapArray_0 => CustomMapGenerator_jm_getCustomMapArray_0
  end type


contains

  function CustomMapGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomMapGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomMapGenerator)
      jresult => object
    end select
  end function

  recursive function CustomMapGenerator_jnew_1(j_raceTrackGeographicMap) result(this)
    class(RaceTrackGeographicMap), target, optional :: j_raceTrackGeographicMap
    class(CustomMapGenerator), pointer :: this
    integer(4), allocatable :: j_mapArray(:,:)
    integer(4) :: j_size2
    class(RaceTrackData), pointer :: jtemp1
    logical :: jsc_N77141
    allocate(this)
    this%jclass = 'CustomMapGenerator'
    
    
    
    this%f_dropCellPositionHistory => DropCellPositionHistory_jm_getInstance_0()
        this%f_raceTrackGeographicMap => j_raceTrackGeographicMap
        this%f_geographicMapCellTypeFactory => this%f_raceTrackGeographicMap%jm_getGeographicMapCellTypeFactory_0()
        jtemp1 => j_raceTrackGeographicMap%jm_getRaceTrackData_0()
        j_mapArray = jtemp1%jm_getMapArray_0()
        j_size2 = size(j_mapArray((0) + 1, :), 1)
        this%f_customMapArray = JR_newIntArray2(size(j_mapArray, 1), j_size2)
        jsc_N77141 = (size(j_mapArray, 1) /= size(this%f_customMapArray, 1))
        if (.not. jsc_N77141) then
            jsc_N77141 = (size(j_mapArray((0) + 1, :), 1) /= size(this%f_customMapArray((0) + 1, :), 1))
        end if
        if (jsc_N77141) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine CustomMapGenerator_jm_copyMapIntoCustomMap_0(this)
    class(CustomMapGenerator), target :: this
    integer(4), allocatable :: j_mapArray(:,:)
    integer(4) :: j_startIndex2
    integer(4) :: j_index2
    integer(4) :: j_index
    class(RaceTrackData), pointer :: jtemp2
        jtemp2 => this%f_raceTrackGeographicMap%jm_getRaceTrackData_0()
        j_mapArray = jtemp2%jm_getMapArray_0()
        j_startIndex2 = (size(j_mapArray((0) + 1, :), 1) - 1)
        j_index = (size(j_mapArray, 1) - 1)
        do while ((j_index >= 0))
            j_index2 = j_startIndex2
            do while ((j_index2 >= 0))
                this%f_customMapArray((j_index) + 1, (j_index2) + 1) = this%jm_getCustomType_3(j_index2, j_index, j_mapArray((j_index) + 1, (j_index2) + 1))
                j_index2 = j_index2 - 1
            end do
            j_index = j_index - 1
        end do
  end subroutine

  recursive function CustomMapGenerator_jm_getCustomType_3(this, j_column, j_row, j_currentType) result(jresult)
    class(CustomMapGenerator), target :: this
    integer(4), value :: j_column
    integer(4), value :: j_row
    integer(4), value :: j_currentType
    integer(4) :: jresult
    integer(4) :: j_emptyType
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(CellPosition), pointer :: j_cellPosition
    class(AllBinaryLayer), pointer :: j_layer
    class(AdvancedRTSGameLayer), pointer :: j_rtsLayer
        j_emptyType = this%f_geographicMapCellTypeFactory%jm_getEmptyType_0()
        j_geographicMapCellPositionFactory => this%f_raceTrackGeographicMap%jm_getGeographicMapCellPositionFactory_0()
        j_cellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_row)
        if (this%f_dropCellPositionHistory%jm_isCellPositionWithDrop_1(j_cellPosition)) then
            j_layer => this%f_dropCellPositionHistory%jm_getLayerInterface_1(j_cellPosition)
            if (JR_same(j_layer, AllBinaryLayer_jstatic_NULL_ALLBINARY_LAYER())) then
                jresult = j_emptyType
                return
            end if
            j_rtsLayer => AdvancedRTSGameLayer_jcast(j_layer)
            if ((.not. ((j_rtsLayer%jm_getType_0() == WaypointLayer_jm_getStaticType_0())))) then
                jresult = j_emptyType
                return
            end if
        end if
        jresult = j_currentType
        return
  end function

  recursive function CustomMapGenerator_jm_getCustomMapArray_0(this) result(jresult)
    class(CustomMapGenerator), target :: this
    integer(4), allocatable :: jresult(:,:)
        jresult = this%f_customMapArray
        return
  end function
end module CustomMapGenerator_m

