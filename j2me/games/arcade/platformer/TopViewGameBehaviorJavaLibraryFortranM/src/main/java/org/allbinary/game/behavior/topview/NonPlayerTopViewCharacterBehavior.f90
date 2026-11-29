! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.game.behavior.topview
module NonPlayerTopViewCharacterBehavior_m
  use JR_m
  use MultiGeographicMapBehavior_m
  use Direction_m
  use DirectionFactory_m
  use BasicTerrainInfo_m
  use TerrainEvent_m
  use TerrainEventCircularStaticPool_m
  use TerrainEventHandler_m
  use AllBinaryLayer_m
  use AngleFactory_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use SimpleGeographicMapCellPositionFactory_m
  use TopViewCharacterBehavior_m
  implicit none

  type, extends(TopViewCharacterBehavior) :: NonPlayerTopViewCharacterBehavior
    class(MultiGeographicMapBehavior), pointer :: f_geographicMapBehavior => null()
    class(BasicTerrainInfo), pointer :: f_CLIFF => null()
  contains
    procedure :: jm_terrainEvent_7 => NonPlayerTopViewCharacterBehavior_jm_terrainEvent_7
    procedure :: jm_terrainMove_4 => NonPlayerTopViewCharacterBehavior_jm_terrainMove_4
  end type


contains

  function NonPlayerTopViewCharacterBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NonPlayerTopViewCharacterBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NonPlayerTopViewCharacterBehavior)
      jresult => object
    end select
  end function

  function NonPlayerTopViewCharacterBehavior_jnew_0() result(this)
    class(NonPlayerTopViewCharacterBehavior), pointer :: this
    class(AngleFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'NonPlayerTopViewCharacterBehavior'
    this%f_geographicMapBehavior => MultiGeographicMapBehavior_jnew_0()
    jtemp1 => AngleFactory_jm_getInstance_0()
    this%f_CLIFF => BasicTerrainInfo_jnew_1(jtemp1%f_DOWN)
  end function

  recursive subroutine NonPlayerTopViewCharacterBehavior_jm_terrainEvent_7(this, j_layer, j_direction, j_x, j_y, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition)
    class(NonPlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    class(Direction), target, optional :: j_direction
    integer(4), value :: j_x
    integer(4), value :: j_y
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(4) :: j_maxColumns
    class(GeographicMapCellPosition), pointer :: j_nextTerrainGeographicMapCellPosition
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    logical :: j_hasSolidBlock
    class(TerrainEvent), pointer :: j_terrainEvent
    class(JObject), pointer :: jtemp2
    class(DirectionFactory), pointer :: jtemp3
    class(DirectionFactory), pointer :: jtemp4
    class(TerrainEventCircularStaticPool), pointer :: jtemp5
    class(TerrainEventHandler), pointer :: jtemp6
    logical :: jsc_N71466
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jtemp2 => jstaticref1%jm_getAllBinaryTiledLayer_0()
        end associate
        j_maxColumns = jtemp2%jm_getColumns_0()
        jsc_N71466 = (j_geographicMapCellPosition%jm_getColumn_0() > 0)
        if (jsc_N71466) then
            jsc_N71466 = (j_geographicMapCellPosition%jm_getColumn_0() < j_maxColumns)
        end if
        if (jsc_N71466) then
            j_nextTerrainGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
            associate (jstaticref2 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
            j_geographicMapCellPositionFactory => jstaticref2%jm_getGeographicMapCellPositionFactory_0()
            end associate
            jtemp3 => DirectionFactory_jm_getInstance_0()
            if (JR_same(j_direction, jtemp3%f_LEFT)) then
                j_nextTerrainGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2((j_geographicMapCellPosition%jm_getColumn_0() - 1), j_geographicMapCellPosition%jm_getRow_0())
            else
                jtemp4 => DirectionFactory_jm_getInstance_0()
            if (JR_same(j_direction, jtemp4%f_RIGHT)) then
                j_nextTerrainGeographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2((j_geographicMapCellPosition%jm_getColumn_0() + 1), j_geographicMapCellPosition%jm_getRow_0())
            end if
            end if
            call this%f_geographicMapBehavior%jm_getCellTypeAt_3(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_nextTerrainGeographicMapCellPosition)
            j_hasSolidBlock = this%jm_hasSolidBlock_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
            if ((.not. j_hasSolidBlock)) then
                jtemp5 => TerrainEventCircularStaticPool_jm_getInstance_0()
                j_terrainEvent => jtemp5%jm_getNext_1(this%f_CLIFF)
                jtemp6 => TerrainEventHandler_jm_getInstance_1(j_layer)
                call jtemp6%jm_fireEvent_1(j_terrainEvent)
            end if
        end if
  end subroutine

  recursive subroutine NonPlayerTopViewCharacterBehavior_jm_terrainMove_4(this, j_layer, j_geographicMapInterfaceArray, j_x, j_y)
    class(NonPlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    type(JRef) :: j_geographicMapInterfaceArray(:)
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_layer%jm_moveDXY_2(j_x, j_y)
  end subroutine
end module NonPlayerTopViewCharacterBehavior_m

function NonPlayerTopViewCharacterBehavior_jnew_0_jext() result(this)
  use NonPlayerTopViewCharacterBehavior_m, only: JObject, NonPlayerTopViewCharacterBehavior_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NonPlayerTopViewCharacterBehavior_jnew_0()
end function

