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
! package org.allbinary.game.layer.unit
module CollidableUnitBehavior_m
  use JR_m
  use Canvas_m
  use SteeringVisitor_m
  use AdvancedRTSGameLayer_m
  use CollidableCompositeLayer_m
  use CollidableRTSBehavior_m
  use BasicArrayList_m
  use GameKeyEventFactory_m
  use AllBinaryTiledLayer_m
  use TiledLayerUtil_m
  use LayerPartialCellPositionsUtil_m
  use NullUtil_m
  use LogUtil_m
  use BooleanFactory_m
  use AngleInfo_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  use DropCellPositionHistory_m
  use CommonStrings_m
  use UnitLayer_m
  use RotationAnimation_m
  use UnitWaypointBehavior_m
  implicit none

  type, extends(CollidableRTSBehavior) :: CollidableUnitBehavior
    class(LayerPartialCellPositionsUtil), pointer :: f_layerPartialCellPositionsUtil => null()
    class(SimpleSteeringVisitor), pointer :: f_simpleSteeringVisitor => null()
  contains
    procedure :: jm_collideNone_2 => CollidableUnitBehavior_jm_collideNone_2
    procedure :: jm_steer_2 => CollidableUnitBehavior_jm_steer_2
    procedure :: jm_chase_2 => CollidableUnitBehavior_jm_chase_2
    procedure :: jm_collideUnit_2 => CollidableUnitBehavior_jm_collideUnit_2
  end type


contains

  function CollidableUnitBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CollidableUnitBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CollidableUnitBehavior)
      jresult => object
    end select
  end function

  recursive function CollidableUnitBehavior_jnew_1(j_collidable) result(this)
    logical, value :: j_collidable
    class(CollidableUnitBehavior), pointer :: this
    allocate(this)
    this%jclass = 'CollidableUnitBehavior'
    this%f_layerPartialCellPositionsUtil => LayerPartialCellPositionsUtil_jm_getInstance_0()
    this%f_simpleSteeringVisitor => SimpleSteeringVisitor_jnew_0()
        continue ! super()
  end function

  recursive subroutine CollidableUnitBehavior_jm_collideNone_2(this, j_ownerLayer, j_collidableInterface)
    class(CollidableUnitBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterface
    class(AdvancedRTSGameLayer), pointer :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_chase_2(j_ownerLayer, j_collidableInterface)
        j_rtsLayer => AdvancedRTSGameLayer_jcast(j_collidableInterface)
        if ((j_rtsLayer%jm_getType_0() == UnitLayer_jm_getStaticType_0())) then
            call this%jm_collideUnit_2(j_ownerLayer, UnitLayer_jcast(j_rtsLayer))
        end if
  end subroutine

  recursive function CollidableUnitBehavior_jm_steer_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface) result(jresult)
    class(CollidableUnitBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    logical :: jresult
    class(UnitLayer), pointer :: j_ownerUnitLayer
    class(UnitLayer), pointer :: j_unitLayer
    class(AngleInfo), pointer :: j_angleInfo2
    class(AngleInfo), pointer :: j_angleInfo
    integer(4) :: j_angle
    class(RotationAnimation), pointer :: jtemp8
    class(RotationAnimation), pointer :: jtemp9
    class(BasicArrayList), pointer :: jtemp10
    class(GameKeyEventFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_ownerUnitLayer => UnitLayer_jcast(j_ownerLayer)
        j_unitLayer => UnitLayer_jcast(j_collidableInterfaceCompositeInterface)
        jtemp8 => j_unitLayer%jm_getRotationAnimationInterface_0()
        j_angleInfo2 => jtemp8%jm_getAngleInfoP_0()
        jtemp9 => j_ownerUnitLayer%jm_getRotationAnimationInterface_0()
        j_angleInfo => jtemp9%jm_getAngleInfoP_0()
        j_angle = (j_angleInfo%jm_getAngle_0() - j_angleInfo2%jm_getAngle_0())
        if (((j_angle < 90) .or. (j_angle > 270))) then
            jresult = .true.
            return
        else if (((j_angle >= 90) .or. (j_angle <= 270))) then
            jtemp11 => GameKeyEventFactory_jm_getInstance_0()
            jtemp10 => j_ownerUnitLayer%jm_getGameKeyEventList_0()
            jdiscardBoolean = jtemp10%jm_add_1(jtemp11%jm_getInstanceForKey_2(j_ownerUnitLayer, Canvas_jstatic_RIGHT()))
            jresult = .false.
            return
        end if
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive subroutine CollidableUnitBehavior_jm_chase_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableUnitBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    class(AdvancedRTSGameLayer), pointer :: j_rtsLayer
    class(UnitLayer), pointer :: j_ownerUnitLayer
    class(BasicArrayList), pointer :: j_list
    class(BasicArrayList), pointer :: jtemp12
    class(BasicArrayList), pointer :: jtemp13
    class(UnitWaypointBehavior), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rtsLayer => AdvancedRTSGameLayer_jcast(j_collidableInterfaceCompositeInterface)
        if ((j_rtsLayer%jm_getType_0() == UnitLayer_jm_getStaticType_0())) then
            jtemp12 => this%f_simpleSteeringVisitor%jm_getList_0()
            if ((.not. jtemp12%jm_contains_1(j_collidableInterfaceCompositeInterface))) then
                jtemp13 => this%f_simpleSteeringVisitor%jm_getList_0()
                jdiscardBoolean = jtemp13%jm_add_1(j_collidableInterfaceCompositeInterface)
            end if
            j_ownerUnitLayer => UnitLayer_jcast(j_ownerLayer)
            jtemp14 => j_ownerUnitLayer%jm_getUnitWaypointBehavior_0()
            j_list => jtemp14%jm_getSteeringVisitorList_0()
            if ((.not. j_list%jm_contains_1(this%f_simpleSteeringVisitor))) then
                jdiscardBoolean = j_list%jm_add_1(this%f_simpleSteeringVisitor)
            end if
        end if
  end subroutine

  recursive subroutine CollidableUnitBehavior_jm_collideUnit_2(this, j_ownerLayer, j_unitLayer)
    class(CollidableUnitBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(UnitLayer), target, optional :: j_unitLayer
    class(UnitLayer), pointer :: j_ownerUnitLayer
    class(BasicArrayList), pointer :: j_partialPositionList
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicGeographicMap), pointer :: j_basicGeographicMap
    class(DropCellPositionHistory), pointer :: j_dropCellPositionHistory
    class(TiledLayerUtil), pointer :: j_tiledLayerUtil
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_diff
    integer(4) :: j_x
    integer(4) :: j_y
    logical :: jsc_N89124
    logical :: jsc_N90048
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_ownerUnitLayer => UnitLayer_jcast(j_ownerLayer)
        j_partialPositionList => UnitLayer_jm_getPartialpositionlist_0()
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_ownerUnitLayer%f_allBinaryGameLayerManagerP)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_basicGeographicMap => j_geographicMapInterface
        j_dropCellPositionHistory => DropCellPositionHistory_jm_getInstance_0()
        j_tiledLayerUtil => TiledLayerUtil_jm_getInstance_0()
        j_tiledLayer => j_basicGeographicMap%jm_getAllBinaryTiledLayer_0()
        jsc_N89124 = (j_ownerLayer%jm_getXP_0() < j_unitLayer%jm_getXP_0())
        if (jsc_N89124) then
            jsc_N89124 = (j_ownerLayer%jm_getX2_0() > j_unitLayer%jm_getXP_0())
        end if
        if (jsc_N89124) then
            j_diff = (j_ownerLayer%jm_getWidth_0() + 1)
            jdiscardRef => this%f_layerPartialCellPositionsUtil%jm_getAllDXY_5(j_basicGeographicMap, j_ownerLayer, (-j_diff), 0, j_partialPositionList)
            if ((.not. j_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_partialPositionList))) then
                j_x = (j_unitLayer%jm_getXP_0() - j_diff)
                j_y = j_ownerLayer%jm_getYP_0()
                j_x = j_tiledLayerUtil%jm_keepOnMapX_3(j_tiledLayer, j_x, j_ownerLayer%jm_getWidth_0())
                j_y = j_tiledLayerUtil%jm_keepOnMapY_3(j_tiledLayer, j_y, j_ownerLayer%jm_getHeight_0())
                call j_ownerLayer%jm_setPosition_3(j_x, j_y, j_ownerLayer%jm_getZP_0())
            end if
            jdiscardRef => this%f_layerPartialCellPositionsUtil%jm_getAllDXY_5(j_basicGeographicMap, j_unitLayer, j_diff, 0, j_partialPositionList)
            if ((.not. j_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_partialPositionList))) then
                j_x = (j_unitLayer%jm_getXP_0() + j_diff)
                j_y = j_unitLayer%jm_getYP_0()
                j_x = j_tiledLayerUtil%jm_keepOnMapX_3(j_tiledLayer, j_x, j_unitLayer%jm_getWidth_0())
                j_y = j_tiledLayerUtil%jm_keepOnMapY_3(j_tiledLayer, j_y, j_unitLayer%jm_getHeight_0())
                call j_unitLayer%jm_setPosition_3(j_x, j_y, j_unitLayer%jm_getZP_0())
            end if
        end if
        jsc_N90048 = (j_ownerLayer%jm_getYP_0() < j_unitLayer%jm_getYP_0())
        if (jsc_N90048) then
            jsc_N90048 = (j_ownerLayer%jm_getY2_0() > j_unitLayer%jm_getYP_0())
        end if
        if (jsc_N90048) then
            j_diff = (j_ownerLayer%jm_getHeight_0() + 1)
            jdiscardRef => this%f_layerPartialCellPositionsUtil%jm_getAllDXY_5(j_basicGeographicMap, j_ownerLayer, 0, (-j_diff), j_partialPositionList)
            if ((.not. j_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_partialPositionList))) then
                j_x = j_ownerLayer%jm_getXP_0()
                j_y = (j_unitLayer%jm_getYP_0() - j_diff)
                j_x = j_tiledLayerUtil%jm_keepOnMapX_3(j_tiledLayer, j_x, j_ownerLayer%jm_getWidth_0())
                j_y = j_tiledLayerUtil%jm_keepOnMapY_3(j_tiledLayer, j_y, j_ownerLayer%jm_getHeight_0())
                call j_ownerLayer%jm_setPosition_3(j_x, j_y, j_ownerLayer%jm_getZP_0())
            end if
            jdiscardRef => this%f_layerPartialCellPositionsUtil%jm_getAllDXY_5(j_basicGeographicMap, j_unitLayer, 0, j_diff, j_partialPositionList)
            if ((.not. j_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_partialPositionList))) then
                j_x = j_unitLayer%jm_getXP_0()
                j_y = (j_unitLayer%jm_getYP_0() + j_diff)
                j_x = j_tiledLayerUtil%jm_keepOnMapX_3(j_tiledLayer, j_x, j_unitLayer%jm_getWidth_0())
                j_y = j_tiledLayerUtil%jm_keepOnMapY_3(j_tiledLayer, j_y, j_unitLayer%jm_getHeight_0())
                call j_unitLayer%jm_setPosition_3(j_x, j_y, j_unitLayer%jm_getZP_0())
            end if
        end if
  end subroutine
end module CollidableUnitBehavior_m

function CollidableUnitBehavior_jnew_1_jext(p1) result(this)
  use CollidableUnitBehavior_m, only: JObject, CollidableUnitBehavior_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => CollidableUnitBehavior_jnew_1(p1)
end function

