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
module GeographicMapTopViewGameLayerBehavior2_m
  use JR_m
  use MultiGeographicMapBehavior_m
  use AllBinaryTiledLayer_m
  use GravityUtil_m
  use VelocityProperties_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use SimpleGeographicMapCellPositionFactory_m
  use GeographicMapTopViewLayerBehavior_m
  use TopViewCharacterInterface_m
  use BasicDecimal_m
  implicit none

  type, extends(GeographicMapTopViewLayerBehavior) :: GeographicMapTopViewGameLayerBehavior2
    class(GravityUtil), pointer :: f_gravityUtil => null()
    class(MultiGeographicMapBehavior), pointer :: f_geographicMapBehavior => null()
    logical :: f_autoStepBlocks = .false.
    integer(4) :: f_offsetY = 0
    class(GeographicMapCellPosition), pointer :: f_previousGeographicMapCellPosition => null()
  contains
    procedure :: jm_gravity_4 => GeographicMapTopViewGameLayerBehavior2_jm_gravity_4
    procedure :: jm_getPositionTopLeft_4 => GeographicMapTopViewGameLayerBehavior2_jm_getPositionTopLeft_4
    procedure :: jm_getPositionTopRight_4 => GeographicMapTopViewGameLayerBehavior2_jm_getPositionTopRight_4
    procedure :: jm_getPositionBottomLeft_4 => GeographicMapTopViewGameLayerBehavior2_jm_getPositionB_722f6953
    procedure :: jm_getPositionBottomRight_4 => GeographicMapTopViewGameLayerBehavior2_jm_getPositionB_17ff7e5a
    procedure :: jm_getLeftPosition_2 => GeographicMapTopViewGameLayerBehavior2_jm_getLeftPosition_2
    procedure :: jm_getRightPosition_2 => GeographicMapTopViewGameLayerBehavior2_jm_getRightPosition_2
    procedure :: jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_a80c067e => GeographicMapTopViewGameLayerBehavior2_jm_getGeographi_257ff3c7
    procedure :: jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 => GeographicMapTopViewGameLayerBehavior2_jm_getGeographi_b7163c31
    procedure :: jm_moveAndLand_7 => GeographicMapTopViewGameLayerBehavior2_jm_moveAndLand_7
    procedure :: jm_move_6 => GeographicMapTopViewGameLayerBehavior2_jm_move_6
    procedure :: jm_left_4 => GeographicMapTopViewGameLayerBehavior2_jm_left_4
    procedure :: jm_right_4 => GeographicMapTopViewGameLayerBehavior2_jm_right_4
  end type


contains

  function GeographicMapTopViewGameLayerBehavior2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapTopViewGameLayerBehavior2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapTopViewGameLayerBehavior2)
      jresult => object
    end select
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jnew_3(j_maxGravityActionIndex, j_autoStepBlocks, j_offsetY) result(this)
    integer(4), value :: j_maxGravityActionIndex
    logical, value :: j_autoStepBlocks
    integer(4), value :: j_offsetY
    class(GeographicMapTopViewGameLayerBehavior2), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapTopViewGameLayerBehavior2'
    this%f_gravityUtil => GravityUtil_jm_getInstance_0()
    this%f_geographicMapBehavior => MultiGeographicMapBehavior_jnew_0()
    
    
    this%f_previousGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        continue ! super()
        this%f_autoStepBlocks = j_autoStepBlocks
        this%f_offsetY = j_offsetY
  end function

  recursive subroutine GeographicMapTopViewGameLayerBehavior2_jm_gravity_4(this, j_velocityProperties, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    class(VelocityProperties), target, optional :: j_velocityProperties
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: j_hasSolidBlock
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            call this%f_geographicMapBehavior%jm_getCellTypeAt_3(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition)
            j_hasSolidBlock = this%jm_hasSolidBlock_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
            if ((.not. j_hasSolidBlock)) then
                call this%f_gravityUtil%jm_process_2(j_velocityProperties, this%f_gravityUtil%f_GAME_GRAVITY_VELOCITY)
                call j_velocityProperties%jm_limitXYToForwardAndReverseMaxVelocity_0()
                call this%jm_gravity_0()
            else
                continue
            end if
        end if
  end subroutine

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getPositionTopLeft_4(this, j_geographicMapInterfaceArray, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = (j_layer%jm_getXP_0() + (-j_x))
        j_yCellPosition = (j_layer%jm_getYP_0() + (-j_y))
        associate (jstaticref1 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref1%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getPositionTopRight_4(this, j_geographicMapInterfaceArray, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = ((j_layer%jm_getXP_0() + (-j_x)) + j_layer%jm_getWidth_0())
        j_yCellPosition = (j_layer%jm_getYP_0() + (-j_y))
        associate (jstaticref2 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref2%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getPositionB_722f6953(this, j_geographicMapInterfaceArray, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = (j_layer%jm_getXP_0() + (-j_x))
        j_yCellPosition = ((j_layer%jm_getYP_0() + (-j_y)) + j_layer%jm_getHeight_0())
        associate (jstaticref3 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref3%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getPositionB_17ff7e5a(this, j_geographicMapInterfaceArray, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = ((j_layer%jm_getXP_0() + (-j_x)) + j_layer%jm_getWidth_0())
        j_yCellPosition = ((j_layer%jm_getYP_0() + (-j_y)) + j_layer%jm_getHeight_0())
        associate (jstaticref4 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref4%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getLeftPosition_2(this, j_geographicMapInterfaceArray, j_layer) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = j_layer%jm_getXP_0()
        j_yCellPosition = (j_layer%jm_getYP_0() + j_layer%jm_getHeight_0())
        associate (jstaticref5 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref5%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getRightPosition_2(this, j_geographicMapInterfaceArray, j_layer) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: jresult
    integer(4) :: j_xCellPosition
    integer(4) :: j_yCellPosition
        j_xCellPosition = (j_layer%jm_getXP_0() + j_layer%jm_getWidth_0())
        j_yCellPosition = (j_layer%jm_getYP_0() + j_layer%jm_getHeight_0())
        associate (jstaticref6 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
        jresult => jstaticref6%jm_getCellPositionAtXYNoThrow_2(j_xCellPosition, j_yCellPosition)
        end associate
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getGeographi_257ff3c7(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_topLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_topRightGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomRightGeographicMapCellPosition
        j_geographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        j_topLeftGeographicMapCellPosition => this%jm_getPositionTopLeft_4(j_geographicMapInterfaceArray, j_layer, j_x, j_y)
        j_geographicMapCellPosition => this%jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_topLeftGeographicMapCellPosition, j_velocityProperties, j_layer)
        if (JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
            return
        end if
        j_topRightGeographicMapCellPosition => this%jm_getPositionTopRight_4(j_geographicMapInterfaceArray, j_layer, j_x, j_y)
        j_geographicMapCellPosition => this%jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_topRightGeographicMapCellPosition, j_velocityProperties, j_layer)
        if (JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
            return
        end if
        j_bottomLeftGeographicMapCellPosition => this%jm_getPositionBottomLeft_4(j_geographicMapInterfaceArray, j_layer, j_x, j_y)
        j_geographicMapCellPosition => this%jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_bottomLeftGeographicMapCellPosition, j_velocityProperties, j_layer)
        if (JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
            return
        end if
        j_bottomRightGeographicMapCellPosition => this%jm_getPositionBottomRight_4(j_geographicMapInterfaceArray, j_layer, j_x, j_y)
        j_geographicMapCellPosition => this%jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_bottomRightGeographicMapCellPosition, j_velocityProperties, j_layer)
        if (JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            continue
        else
            continue
        end if
        jresult => j_geographicMapCellPosition
        return
  end function

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_getGeographi_b7163c31(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition, j_velocityProperties, j_layer) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_possibleStepGeographicMapCellPosition
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    logical :: j_hasSolidBlock
    logical :: j_hasOffMap
    logical :: jsc_N74865
    logical :: jsc_N74869
    logical :: jsc_N74873
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            j_possibleStepGeographicMapCellPosition => j_geographicMapCellPosition
            associate (jstaticref7 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
            j_tiledLayer => jstaticref7%jm_getAllBinaryTiledLayer_0()
            end associate
            jsc_N74873 = (j_possibleStepGeographicMapCellPosition%jm_getColumn_0() > 0)
            if (jsc_N74873) then
                jsc_N74873 = (j_possibleStepGeographicMapCellPosition%jm_getRow_0() > 0)
            end if
            jsc_N74869 = jsc_N74873
            if (jsc_N74869) then
                jsc_N74869 = (j_possibleStepGeographicMapCellPosition%jm_getColumn_0() < j_tiledLayer%jm_getColumns_0())
            end if
            jsc_N74865 = jsc_N74869
            if (jsc_N74865) then
                jsc_N74865 = (j_possibleStepGeographicMapCellPosition%jm_getRow_0() < j_tiledLayer%jm_getRows_0())
            end if
            if (jsc_N74865) then
                call this%f_geographicMapBehavior%jm_getCellTypeAt_3(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_possibleStepGeographicMapCellPosition)
                j_hasSolidBlock = this%jm_hasSolidBlock_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
                j_hasOffMap = this%jm_isOffMap_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
                if ((j_hasSolidBlock .or. j_hasOffMap)) then
                    this%f_previousGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    return
                else
                    this%f_previousGeographicMapCellPosition => j_possibleStepGeographicMapCellPosition
                    jresult => j_possibleStepGeographicMapCellPosition
                    return
                end if
            end if
        else
            continue
        end if
        this%f_previousGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        return
  end function

  recursive subroutine GeographicMapTopViewGameLayerBehavior2_jm_moveAndLand_7(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition, j_velocityProperties, j_layer, j_x, j_y)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(TopViewCharacterInterface), pointer :: j_topViewCharacterInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            j_topViewCharacterInterface => TopViewCharacterInterface_jcast(j_layer)
            call j_topViewCharacterInterface%jm_terrainMove_4(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_x, j_y)
        else
            continue
        end if
  end subroutine

  recursive function GeographicMapTopViewGameLayerBehavior2_jm_move_6(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    logical :: jresult
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => this%jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_a80c067e(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer, j_x, j_y)
        call this%jm_moveAndLand_7(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition, j_velocityProperties, j_layer, j_x, j_y)
        if (JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive subroutine GeographicMapTopViewGameLayerBehavior2_jm_left_4(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_possibleStepGeographicMapCellPosition
    logical :: j_hasSolidBlock
    class(TopViewCharacterInterface), pointer :: j_topViewCharacterInterface
    class(JObject), pointer :: jtemp1
    class(BasicDecimal), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => this%jm_getLeftPosition_2(j_geographicMapInterfaceArray, j_layer)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            associate (jstaticref8 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
            jtemp1 => jstaticref8%jm_getGeographicMapCellPositionFactory_0()
            end associate
            j_possibleStepGeographicMapCellPosition => jtemp1%jm_getAt_2(j_geographicMapCellPosition%jm_getColumn_0(), (j_geographicMapCellPosition%jm_getRow_0() - 1))
            call this%f_geographicMapBehavior%jm_getCellTypeAt_3(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_possibleStepGeographicMapCellPosition)
            j_hasSolidBlock = this%jm_hasSolidBlock_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
            if (j_hasSolidBlock) then
                if (this%f_autoStepBlocks) then
                    j_topViewCharacterInterface => TopViewCharacterInterface_jcast(j_layer)
                    call j_topViewCharacterInterface%jm_leftp_0()
                else
                    jtemp2 => j_velocityProperties%jm_getVelocityXBasicDecimalP_0()
                    call jtemp2%jm_setint_1(0)
                end if
            else
                j_topViewCharacterInterface => TopViewCharacterInterface_jcast(j_layer)
                call j_topViewCharacterInterface%jm_leftp_0()
            end if
        end if
  end subroutine

  recursive subroutine GeographicMapTopViewGameLayerBehavior2_jm_right_4(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer)
    class(GeographicMapTopViewGameLayerBehavior2), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_possibleStepGeographicMapCellPosition
    logical :: j_hasSolidBlock
    class(TopViewCharacterInterface), pointer :: j_topViewCharacterInterface
    class(JObject), pointer :: jtemp3
    class(BasicDecimal), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => this%jm_getRightPosition_2(j_geographicMapInterfaceArray, j_layer)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            associate (jstaticref9 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((0) + 1)%v))
            jtemp3 => jstaticref9%jm_getGeographicMapCellPositionFactory_0()
            end associate
            j_possibleStepGeographicMapCellPosition => jtemp3%jm_getAt_2(j_geographicMapCellPosition%jm_getColumn_0(), (j_geographicMapCellPosition%jm_getRow_0() - 1))
            call this%f_geographicMapBehavior%jm_getCellTypeAt_3(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_possibleStepGeographicMapCellPosition)
            j_hasSolidBlock = this%jm_hasSolidBlock_2(j_geographicMapInterfaceArray, j_geographicMapCellTypeArray)
            if (j_hasSolidBlock) then
                if (this%f_autoStepBlocks) then
                    j_topViewCharacterInterface => TopViewCharacterInterface_jcast(j_layer)
                    call j_topViewCharacterInterface%jm_rightp_0()
                else
                    jtemp4 => j_velocityProperties%jm_getVelocityXBasicDecimalP_0()
                    call jtemp4%jm_setint_1(0)
                end if
            else
                j_topViewCharacterInterface => TopViewCharacterInterface_jcast(j_layer)
                call j_topViewCharacterInterface%jm_rightp_0()
            end if
        end if
  end subroutine
end module GeographicMapTopViewGameLayerBehavior2_m

function GeographicMapTopViewGameLayerBehavior2_jnew_3_jext(p1, p2, p3) result(this)
  use GeographicMapTopViewGameLayerBehavior2_m, only: JObject, GeographicMapTopViewGameLayerBehavior2_jnew_3
  implicit none
      integer(4), value :: p1
      logical, value :: p2
      integer(4), value :: p3
  class(JObject), pointer :: this
  this => GeographicMapTopViewGameLayerBehavior2_jnew_3(p1, p2, p3)
end function

