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
module RaceTrackRandomDropCellPositionGenerator_m
  use JR_m
  use PickedUpLayerInterfaceFactoryInterface_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use DropLayerFactory_m
  use PickupLayerCircularStaticPool_m
  use RaceTrackPickupLayer_m
  use MyRandomFactory_m
  use GPoint_m
  use AllBinaryLayerManager_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use RaceTrackDropCellPositionGenerator_m
  implicit none

  type, extends(RaceTrackDropCellPositionGenerator) :: RaceTrackRandomDropCellPositionGenerator
    class(MyRandomFactory), pointer :: f_myRandomFactory => null()
    integer(4) :: f_cellsPerRowOrColumn = 0
    integer(4) :: f_totalCells = 0
    integer(4), allocatable :: f_rowArray(:)
    integer(4), allocatable :: f_columnArray(:)
    integer(4) :: f_cellWidth = 0
    integer(4) :: f_cellHeight = 0
  contains
    procedure :: jm_update_2 => RaceTrackRandomDropCellPositionGenerator_jm_update_2
    procedure :: jm_drop_2 => RaceTrackRandomDropCellPositionGenerator_jm_drop_2
  end type

  class(RaceTrackRandomDropCellPositionGenerator), pointer, save :: RaceTrackRandomDropCellPositionGenerator_jcell_SINGLETON => null()
  logical, save :: RaceTrackRandomDropCellPositionGenerator_jset_SINGLETON = .false.

contains

  function RaceTrackRandomDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackRandomDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackRandomDropCellPositionGenerator)
      jresult => object
    end select
  end function

  function RaceTrackRandomDropCellPositionGenerator_jstatic_SINGLETON() result(jresult)
    class(RaceTrackRandomDropCellPositionGenerator), pointer :: jresult
    if (.not. RaceTrackRandomDropCellPositionGenerator_jset_SINGLETON) then
      RaceTrackRandomDropCellPositionGenerator_jset_SINGLETON = .true.
      RaceTrackRandomDropCellPositionGenerator_jcell_SINGLETON => RaceTrackRandomDropCellPositionGenerator_jnew_0()
    end if
    jresult => RaceTrackRandomDropCellPositionGenerator_jcell_SINGLETON
  end function

  subroutine RaceTrackRandomDropCellPositionGenerator_jsetstatic_SINGLETON(jvalue)
    class(RaceTrackRandomDropCellPositionGenerator), target, optional :: jvalue
    RaceTrackRandomDropCellPositionGenerator_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RaceTrackRandomDropCellPositionGenerator_jcell_SINGLETON => jvalue
    else
      RaceTrackRandomDropCellPositionGenerator_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function RaceTrackRandomDropCellPositionGenerator_jnew_0() result(this)
    class(RaceTrackRandomDropCellPositionGenerator), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackRandomDropCellPositionGenerator'
    this%f_myRandomFactory => MyRandomFactory_jm_getInstance_0()
    this%f_cellsPerRowOrColumn = 3
    this%f_totalCells = (this%f_cellsPerRowOrColumn * this%f_cellsPerRowOrColumn)
    this%f_rowArray = [integer(4) :: 0, 1, 2, 0, 1, 2, 0, 1, 2]
    this%f_columnArray = [integer(4) :: 0, 0, 0, 1, 1, 1, 2, 2, 2]
    
    
        continue
  end function

  recursive function RaceTrackRandomDropCellPositionGenerator_jm_getInstance_0() result(jresult)
    class(RaceTrackRandomDropCellPositionGenerator), pointer :: jresult
        jresult => RaceTrackRandomDropCellPositionGenerator_jstatic_SINGLETON()
        return
  end function

  recursive subroutine RaceTrackRandomDropCellPositionGenerator_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(RaceTrackRandomDropCellPositionGenerator), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RaceTrackDropCellPositionGenerator%jm_update_2(j_allBinaryGameLayerManager, j_geographicMapInterface)
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        this%f_cellWidth = (j_tiledLayer%jm_getCellWidth_0() / this%f_cellsPerRowOrColumn)
        this%f_cellHeight = (j_tiledLayer%jm_getCellHeight_0() / this%f_cellsPerRowOrColumn)
  end subroutine

  recursive subroutine RaceTrackRandomDropCellPositionGenerator_jm_drop_2(this, j_allBinaryLayerManager, j_index)
    class(RaceTrackRandomDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    integer(4), value :: j_index
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_point
    integer(4) :: j_randomCell
    integer(4) :: j_row
    integer(4) :: j_column
    integer(4) :: j_x
    integer(4) :: j_y
    class(PickedUpLayerInterfaceFactoryInterface), pointer :: j_pickedUpLayerInterfaceFactory
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(RaceTrackPickupLayer), pointer :: j_pickupLayer
    class(DropLayerFactory), pointer :: jtemp1
    class(PickupLayerCircularStaticPool), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_list%jm_get_1(j_index))
        j_point => j_geographicMapCellPosition%jm_getPoint_0()
        j_randomCell = this%f_myRandomFactory%jm_getAbsoluteNextInt_1(this%f_totalCells)
        j_row = this%f_rowArray((j_randomCell) + 1)
        j_column = this%f_columnArray((j_randomCell) + 1)
        j_x = (j_point%jm_getX_0() + ((j_row * this%f_cellWidth)))
        j_y = (j_point%jm_getY_0() + ((j_column * this%f_cellHeight)))
        jtemp1 => DropLayerFactory_jm_getInstance_0()
        j_pickedUpLayerInterfaceFactory => jtemp1%jm_getRandomInstance_0()
        j_tiledLayer => this%f_raceTrackGeographicMap%jm_getAllBinaryTiledLayer_0()
        jtemp2 => PickupLayerCircularStaticPool_jm_getInstance_0()
        j_pickupLayer => RaceTrackPickupLayer_jcast(jtemp2%jm_getInstanceXYZ_4(j_pickedUpLayerInterfaceFactory, j_x, j_y, (j_tiledLayer%jm_getZP_0() + 3)))
        call j_pickupLayer%jm_setTiledLayer_1(j_tiledLayer)
        call j_allBinaryLayerManager%jm_append_1(j_pickupLayer)
  end subroutine
end module RaceTrackRandomDropCellPositionGenerator_m

function RaceTrackRandomDropCellPositionGenerator_jnew_0_jext() result(this)
  use RaceTrackRandomDropCellPositionGenerator_m, only: JObject, RaceTrackRandomDropCellPositionGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RaceTrackRandomDropCellPositionGenerator_jnew_0()
end function

