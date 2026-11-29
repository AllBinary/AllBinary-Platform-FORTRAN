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
module RaceTrackAdjacentDropCellPositionGenerator_m
  use JR_m
  use GroupCommonFactory_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Direction_m
  use DirectionFactory_m
  use BasicGroupFactory_m
  use AllBinaryGameLayerManager_m
  use LayerCoveringCellPositionsUtil_m
  use GPoint_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use StdUtil_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use GeographicMapDirectionUtil_m
  use SimpleGeographicMapCellPositionFactory_m
  use DropCellPositionGeneratorInterface_m
  use DropCellPositionHistory_m
  use BaseRaceTrackGeographicMap_m
  use RaceTrackGeographicMapCellType_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use ABHashtable_m
  use RaceTrackDropCellPositionGenerator_m
  use RaceTrackAdjacentDropLayerFactory_m
  use LayerInterfaceFactoryInterface_m
  implicit none

  type, extends(RaceTrackDropCellPositionGenerator) :: RaceTrackAdjacentDropCellPositionGenerator
    class(LayerCoveringCellPositionsUtil), pointer :: f_layerCoveringCellPositionsUtil => null()
    class(GroupCommonFactory), pointer :: f_groupCommonFactory => null()
    type(JRef), allocatable :: f_surroundingCellPositions(:)
    class(ABHashtable), pointer :: f_hashtable => null()
    class(GeographicMapDirectionUtil), pointer :: f_geographicMapDirectionUtil => null()
  contains
    procedure :: jm_getFirstNonRoadAdjacentCellPosition_2 => RaceTrackAdjacentDropCellPositionGenerator_jm_getFirst_76a51ab9
    procedure :: jm_update_2 => RaceTrackAdjacentDropCellPositionGenerator_jm_update_2
    procedure :: jm_drop_2 => RaceTrackAdjacentDropCellPositionGenerator_jm_drop_2
  end type

  class(RaceTrackAdjacentDropCellPositionGenerator), pointer, save :: RaceTrackAdjacentDropCellPositionGenerator_jcell_SINGLETON => null()
  logical, save :: RaceTrackAdjacentDropCellPositionGenerator_jset_SINGLETON = .false.

contains

  function RaceTrackAdjacentDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackAdjacentDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackAdjacentDropCellPositionGenerator)
      jresult => object
    end select
  end function

  function RaceTrackAdjacentDropCellPositionGenerator_jstatic_SINGLETON() result(jresult)
    class(RaceTrackAdjacentDropCellPositionGenerator), pointer :: jresult
    if (.not. RaceTrackAdjacentDropCellPositionGenerator_jset_SINGLETON) then
      RaceTrackAdjacentDropCellPositionGenerator_jset_SINGLETON = .true.
      RaceTrackAdjacentDropCellPositionGenerator_jcell_SINGLETON => RaceTrackAdjacentDropCellPositionGenerator_jnew_0()
    end if
    jresult => RaceTrackAdjacentDropCellPositionGenerator_jcell_SINGLETON
  end function

  subroutine RaceTrackAdjacentDropCellPositionGenerator_jsetstatic_SINGLETON(jvalue)
    class(RaceTrackAdjacentDropCellPositionGenerator), target, optional :: jvalue
    RaceTrackAdjacentDropCellPositionGenerator_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RaceTrackAdjacentDropCellPositionGenerator_jcell_SINGLETON => jvalue
    else
      RaceTrackAdjacentDropCellPositionGenerator_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function RaceTrackAdjacentDropCellPositionGenerator_jnew_0() result(this)
    class(RaceTrackAdjacentDropCellPositionGenerator), pointer :: this
    class(StdUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'RaceTrackAdjacentDropCellPositionGenerator'
    this%f_layerCoveringCellPositionsUtil => LayerCoveringCellPositionsUtil_jm_getInstance_0()
    this%f_groupCommonFactory => GroupCommonFactory_jm_getInstance_0()
    this%f_surroundingCellPositions = JR_newRefArray(4)
    jtemp2 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp2%jm_createHashtable_0()
    this%f_geographicMapDirectionUtil => GeographicMapDirectionUtil_jm_getInstance_0()
        continue
  end function

  recursive function RaceTrackAdjacentDropCellPositionGenerator_jm_getInstance_0() result(jresult)
    class(DropCellPositionGeneratorInterface), pointer :: jresult
        jresult => RaceTrackAdjacentDropCellPositionGenerator_jstatic_SINGLETON()
        return
  end function

  recursive function RaceTrackAdjacentDropCellPositionGenerator_jm_getFirst_76a51ab9(this, j_column, j_row) result(jresult)
    class(RaceTrackAdjacentDropCellPositionGenerator), target :: this
    integer(4), value :: j_column
    integer(4), value :: j_row
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_nonRoadGeographicMapCellPosition
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(BaseRaceTrackGeographicMap), pointer :: j_baseRaceTrackGeographicMap
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(RaceTrackGeographicMapCellType), pointer :: j_raceTrackGeographicMapCellType
    integer(4) :: j_index
    integer(4) :: jtemp1
        j_nonRoadGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        j_geographicMapCellPositionFactory => this%f_raceTrackGeographicMap%jm_getGeographicMapCellPositionFactory_0()
        this%f_surroundingCellPositions((0) + 1)%v => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, (j_row - 1))
        this%f_surroundingCellPositions((1) + 1)%v => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, (j_row + 1))
        this%f_surroundingCellPositions((2) + 1)%v => j_geographicMapCellPositionFactory%jm_getAt_2((j_column - 1), j_row)
        this%f_surroundingCellPositions((3) + 1)%v => j_geographicMapCellPositionFactory%jm_getAt_2((j_column + 1), j_row)
        j_baseRaceTrackGeographicMap => BaseRaceTrackGeographicMap_jcast(this%f_raceTrackGeographicMap)
        j_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(j_baseRaceTrackGeographicMap%jm_getGeographicMapCellTypeFactory_0())
        continue
        continue
        j_index = size(this%f_surroundingCellPositions, 1)
        do
            j_index = j_index - 1
        jtemp1 = j_index
            if (.not. ((jtemp1 >= 0))) exit
            j_geographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_surroundingCellPositions((j_index) + 1)%v)
            j_raceTrackGeographicMapCellType => RaceTrackGeographicMapCellType_jcast(this%f_raceTrackGeographicMap%jm_getCellTypeAt_1(j_geographicMapCellPosition))
            if ((.not. j_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_raceTrackGeographicMapCellType))) then
                j_nonRoadGeographicMapCellPosition => j_geographicMapCellPosition
                exit
            end if
        end do
        jresult => j_nonRoadGeographicMapCellPosition
        return
  end function

  recursive subroutine RaceTrackAdjacentDropCellPositionGenerator_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(RaceTrackAdjacentDropCellPositionGenerator), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashtable%jm_put_2(AllBinaryGameLayerManager_jstatic_ID(), j_allBinaryGameLayerManager)
        call this%RaceTrackDropCellPositionGenerator%jm_update_2(j_allBinaryGameLayerManager, j_geographicMapInterface)
  end subroutine

  recursive subroutine RaceTrackAdjacentDropCellPositionGenerator_jm_drop_2(this, j_allBinaryLayerManager, j_index)
    class(RaceTrackAdjacentDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4), value :: j_index
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_randomGeographicMapCellPosition
    class(DropCellPositionHistory), pointer :: j_dropCellPositionHistory
    class(Direction), pointer :: j_direction
    class(JObject), pointer :: j_objectCanBeNull
    class(GPoint), pointer :: j_point
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_z
    class(AllBinaryLayer), pointer :: j_layerInterface
    class(BaseRaceTrackGeographicMap), pointer :: j_baseRaceTrackGeographicMap
    class(BasicArrayList), pointer :: j_list
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    integer(4) :: j_index2
    class(BasicGroupFactory), pointer :: jtemp3
    class(DirectionFactory), pointer :: jtemp4
    class(LayerInterfaceFactoryInterface), pointer :: jtemp5
    class(RaceTrackAdjacentDropLayerFactory), pointer :: jtemp6
    integer(4) :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_list%jm_get_1(j_index))
        j_randomGeographicMapCellPosition => this%jm_getFirstNonRoadAdjacentCellPosition_2(j_geographicMapCellPosition%jm_getColumn_0(), j_geographicMapCellPosition%jm_getRow_0())
        if ((.not. associated(j_randomGeographicMapCellPosition))) then
            return
        end if
        j_dropCellPositionHistory => DropCellPositionHistory_jm_getInstance_0()
        if ((.not. j_dropCellPositionHistory%jm_isCellPositionWithDrop_1(j_geographicMapCellPosition))) then
            j_direction => this%f_geographicMapDirectionUtil%jm_getDirectionFromCellPositionToAdjacentCellPosition_2(j_randomGeographicMapCellPosition, j_geographicMapCellPosition)
            j_objectCanBeNull => this%f_hashtable%jm_get_1(this%f_groupCommonFactory%f_ID)
            if (associated(j_objectCanBeNull)) then
                continue
            else
                jtemp3 => BasicGroupFactory_jm_getInstance_0()
                jdiscardRef => this%f_hashtable%jm_put_2(this%f_groupCommonFactory%f_ID, jtemp3%f_NONE_ARRAY)
            end if
            jtemp4 => DirectionFactory_jm_getInstance_0()
            jdiscardRef => this%f_hashtable%jm_put_2(jtemp4%f_NAME, j_direction)
            j_point => j_randomGeographicMapCellPosition%jm_getPoint_0()
            j_x = j_point%jm_getX_0()
            j_y = j_point%jm_getY_0()
            j_z = j_point%jm_getZ_0()
            jtemp6 => RaceTrackAdjacentDropLayerFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getRandomInstance_0()
            j_layerInterface => jtemp5%jm_getNextInstance_4(this%f_hashtable, j_x, j_y, j_z)
            j_baseRaceTrackGeographicMap => BaseRaceTrackGeographicMap_jcast(this%f_raceTrackGeographicMap)
            j_list => this%f_layerCoveringCellPositionsUtil%jm_getAll_4(j_baseRaceTrackGeographicMap, j_randomGeographicMapCellPosition, j_layerInterface, BasicArrayListD_jnew_0())
            if (j_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_list)) then
                return
            end if
            continue
            j_index2 = j_list%jm_size_0()
            do
                j_index2 = j_index2 - 1
            jtemp7 = j_index2
                if (.not. ((jtemp7 >= 0))) exit
                j_geographicMapCellType => this%f_raceTrackGeographicMap%jm_getCellTypeAt_1(GeographicMapCellPosition_jcast(j_list%jm_get_1(j_index2)))
                if (this%f_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_geographicMapCellType)) then
                    return
                end if
            end do
            call j_dropCellPositionHistory%jm_addAll_2(j_list, j_layerInterface)
            call j_allBinaryLayerManager%jm_append_1(j_layerInterface)
        end if
  end subroutine
end module RaceTrackAdjacentDropCellPositionGenerator_m

function RaceTrackAdjacentDropCellPositionGenerator_jnew_0_jext() result(this)
  use RaceTrackAdjacentDropCellPositionGenerator_m, only: JObject, RaceTrackAdjacentDropCellPositionGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RaceTrackAdjacentDropCellPositionGenerator_jnew_0()
end function

