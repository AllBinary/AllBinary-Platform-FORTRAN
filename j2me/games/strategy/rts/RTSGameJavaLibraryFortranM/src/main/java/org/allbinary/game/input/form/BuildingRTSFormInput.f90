! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.input.form
module BuildingRTSFormInput_m
  use JR_m
  use RTSPlayerGameInput_m
  use DemoLockedWithCostLayerInterfaceFactoryInterface_m
  use GeographicMapCellPositionAreaBase_m
  use RTSGameStrings_m
  use RTSLayer_m
  use RTSPlayerLayerInterface_m
  use Capital_m
  use LayerInterfaceFactoryImageItem_m
  use ABCustomItem_m
  use BuildingSound_m
  use BasicArrayList_m
  use CommonStrings_m
  use StringMaker_m
  use BooleanFactory_m
  use LockedFeatureNotificationUtil_m
  use LockedUtil_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use BasicColorFactory_m
  use AllBinaryLayerManager_m
  use SmallIntegerSingletonFactory_m
  use StringUtil_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use GeographicMapCompositeInterface_m
  use SimpleGeographicMapCellPositionFactory_m
  use DropCellPositionHistory_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use RTSFormInput_m
  implicit none

  type, extends(RTSFormInput) :: BuildingRTSFormInput
    logical :: f_isUnitProducer = .false.
    class(GameNotificationEvent), pointer :: f_buildOnPathGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_spotTakenGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_selectBuildSpotGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_roadCollisionGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_noMoneyGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_buildingCollisionGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_structureToCloseCollisionGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_buildingGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_mapEdgeGameNotificationEvent => null()
    class(DropCellPositionHistory), pointer :: f_dropCellPositionHistory => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => BuildingRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processGameSpecific_5 => BuildingRTSFormInput_jm_processGameSpecific_5
    procedure :: jm_isPositionBlocked_0 => BuildingRTSFormInput_jm_isPositionBlocked_0
    procedure :: jm_isDemoLocked_1 => BuildingRTSFormInput_jm_isDemoLocked_1
    procedure :: jm_buildFromMotionInput_4 => BuildingRTSFormInput_jm_buildFromMotionInput_4
    procedure :: jm_attemptBuild_4 => BuildingRTSFormInput_jm_attemptBuild_4
    procedure :: jm_isBuildAttemptValid_2 => BuildingRTSFormInput_jm_isBuildAttemptValid_2
    procedure :: jm_add_3 => BuildingRTSFormInput_jm_add_3
    procedure :: jm_isSurroundingCellsOffMap_1 => BuildingRTSFormInput_jm_isSurroundingCellsOffMap_1
  end type


contains

  function BuildingRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingRTSFormInput)
      jresult => object
    end select
  end function

  recursive function BuildingRTSFormInput_jnew_2(j_groupInterface, j_isUnitProducer) result(this)
    type(JRef) :: j_groupInterface(:)
    logical, value :: j_isUnitProducer
    class(BuildingRTSFormInput), pointer :: this
    class(SmallIntegerSingletonFactory), pointer :: j_smallIntegerSingletonFactory
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(RTSGameStrings), pointer :: jtemp1
    class(BooleanFactory), pointer :: jtemp2
    class(RTSGameStrings), pointer :: jtemp3
    class(BooleanFactory), pointer :: jtemp4
    class(RTSGameStrings), pointer :: jtemp5
    class(BooleanFactory), pointer :: jtemp6
    class(RTSGameStrings), pointer :: jtemp7
    class(BooleanFactory), pointer :: jtemp8
    class(RTSGameStrings), pointer :: jtemp9
    class(BooleanFactory), pointer :: jtemp10
    class(RTSGameStrings), pointer :: jtemp11
    class(BooleanFactory), pointer :: jtemp12
    class(RTSGameStrings), pointer :: jtemp13
    class(BooleanFactory), pointer :: jtemp14
    class(RTSGameStrings), pointer :: jtemp15
    class(BooleanFactory), pointer :: jtemp16
    class(RTSGameStrings), pointer :: jtemp17
    class(BooleanFactory), pointer :: jtemp18
    allocate(this)
    this%jclass = 'BuildingRTSFormInput'
    
    
    
    
    
    
    
    
    
    
    this%f_dropCellPositionHistory => DropCellPositionHistory_jm_getInstance_0()
        continue ! super()
        this%f_isUnitProducer = j_isUnitProducer
        j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp1 => RTSGameStrings_jm_getInstance_0()
        jtemp2 => BooleanFactory_jm_getInstance_0()
        this%f_buildOnPathGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp1%f_BUILD_ON_PATH, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp2%f_FALSE)
        jtemp3 => RTSGameStrings_jm_getInstance_0()
        jtemp4 => BooleanFactory_jm_getInstance_0()
        this%f_spotTakenGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp3%f_SPOT_TAKEN, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp4%f_FALSE)
        jtemp5 => RTSGameStrings_jm_getInstance_0()
        jtemp6 => BooleanFactory_jm_getInstance_0()
        this%f_selectBuildSpotGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp5%f_SELECT_BUILD_SPOT, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp6%f_FALSE)
        jtemp7 => RTSGameStrings_jm_getInstance_0()
        jtemp8 => BooleanFactory_jm_getInstance_0()
        this%f_roadCollisionGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp7%f_ROAD_COLLISION, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp8%f_FALSE)
        jtemp9 => RTSGameStrings_jm_getInstance_0()
        jtemp10 => BooleanFactory_jm_getInstance_0()
        this%f_noMoneyGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp9%f_NO_MONEY, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp10%f_FALSE)
        jtemp11 => RTSGameStrings_jm_getInstance_0()
        jtemp12 => BooleanFactory_jm_getInstance_0()
        this%f_buildingCollisionGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp11%f_BUILDING_COLLISION, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp12%f_FALSE)
        jtemp13 => RTSGameStrings_jm_getInstance_0()
        jtemp14 => BooleanFactory_jm_getInstance_0()
        this%f_structureToCloseCollisionGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp13%f_STRUCTURE_TO_CLOSE, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp14%f_FALSE)
        jtemp15 => RTSGameStrings_jm_getInstance_0()
        jtemp16 => BooleanFactory_jm_getInstance_0()
        this%f_buildingGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp15%f_BUILDING, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp16%f_FALSE)
        jtemp17 => RTSGameStrings_jm_getInstance_0()
        jtemp18 => BooleanFactory_jm_getInstance_0()
        this%f_mapEdgeGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp17%f_MAP_EDGE, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp18%f_FALSE)
  end function

  recursive subroutine BuildingRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(BuildingRTSFormInput), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        call this%f_buildOnPathGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_spotTakenGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_selectBuildSpotGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_roadCollisionGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_noMoneyGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_buildingCollisionGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_structureToCloseCollisionGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_buildingGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_mapEdgeGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive subroutine BuildingRTSFormInput_jm_processGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(BuildingRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_process_1(j_layerManager)
        call this%jm_buildFromMotionInput_4(j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
  end subroutine

  recursive function BuildingRTSFormInput_jm_isPositionBlocked_0(this) result(jresult)
    class(BuildingRTSFormInput), target :: this
    logical :: jresult
        jresult = this%f_dropCellPositionHistory%jm_isCellPositionWithDrop_1(this%jm_getSelectedGeographicCellPosition_0())
        return
  end function

  recursive function BuildingRTSFormInput_jm_isDemoLocked_1(this, j_item) result(jresult)
    class(BuildingRTSFormInput), target :: this
    class(ABCustomItem), target, optional :: j_item
    logical :: jresult
    class(LayerInterfaceFactoryImageItem), pointer :: j_factoryItem
    class(DemoLockedWithCostLayerInterfaceFactoryInterface), pointer :: j_layerInterfaceFactoryInterface
    class(LockedUtil), pointer :: jtemp19
    logical :: jsc_N90513
        j_factoryItem => LayerInterfaceFactoryImageItem_jcast(j_item)
        j_layerInterfaceFactoryInterface => DemoLockedWithCostLayerInterfaceFactoryInterface_jcast(j_factoryItem%jm_getLayerInterfaceFactoryInterface_0())
        jtemp19 => LockedUtil_jm_getInstance_0()
        jsc_N90513 = jtemp19%jm_isLocked_0()
        if (jsc_N90513) then
            jsc_N90513 = j_layerInterfaceFactoryInterface%jm_isDemoLocked_0()
        end if
        if (jsc_N90513) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine BuildingRTSFormInput_jm_buildFromMotionInput_4(this, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_itemIndex)
    class(BuildingRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_itemIndex
    class(CommonStrings), pointer :: j_commonStrings
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(RTSLayer), pointer :: j_positionedLayer
    class(GPoint), pointer :: j_cellPoint
    class(RTSLayer), pointer :: j_rtsLayer
    class(LockedFeatureNotificationUtil), pointer :: jtemp20
    class(GameNotificationEventHandler), pointer :: jtemp21
    class(GameNotificationEventHandler), pointer :: jtemp22
    class(GameNotificationEventHandler), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, 'buildFromMotionInput')
        if ((.not. present(j_layerManager))) then
            error stop JR_toString(JR_newJObject('RuntimeException'))
        end if
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_layerManager)
        associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref2((0) + 1)
        end associate
        if (this%jm_isDemoLocked_1(j_item)) then
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            jtemp20 => LockedFeatureNotificationUtil_jm_getInstance_0()
            call jtemp20%jm_fireWithColor_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
            return
        end if
        j_geographicMapCellPosition => this%jm_getSelectedGeographicCellPosition_0()
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            if ((.not. this%jm_isPositionBlocked_0())) then
                j_geographicMapCellType => j_geographicMapInterface%jm_getCellTypeAt_1(j_geographicMapCellPosition)
                j_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(j_geographicMapInterface%jm_getGeographicMapCellTypeFactory_0())
                if ((.not. j_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_geographicMapCellType))) then
                    if ((CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v) == CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
                        this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v => this%jm_getInstance_3(j_layerManager, j_item, j_geographicMapCellPosition)
                    else
                        j_positionedLayer => RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v))
                        j_cellPoint => j_geographicMapCellPosition%jm_getPoint_0()
                        call j_positionedLayer%jm_setPosition_3(j_cellPoint%jm_getX_0(), j_cellPoint%jm_getY_0(), j_cellPoint%jm_getZ_0())
                        call j_positionedLayer%f_geographicMapCellPositionAreaBase%jm_update_1(j_geographicMapInterface)
                    end if
                    j_rtsLayer => RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v))
                    jdiscardBoolean = this%jm_attemptBuild_4(j_rtsPlayerLayerInterface, j_layerManager, j_rtsLayer, j_itemIndex)
                else
                    call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                    if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                        jtemp23 => GameNotificationEventHandler_jm_getInstance_0()
                        call jtemp23%jm_fireEvent_1(this%f_buildOnPathGameNotificationEvent)
                    end if
                end if
            else
                call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp22 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp22%jm_fireEvent_1(this%f_spotTakenGameNotificationEvent)
                end if
            end if
        else
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp21 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp21%jm_fireEvent_1(this%f_selectBuildSpotGameNotificationEvent)
            end if
        end if
  end subroutine

  recursive function BuildingRTSFormInput_jm_attemptBuild_4(this, j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface, j_itemIndex) result(jresult)
    class(BuildingRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(RTSLayer), target, optional :: j_layerInterface
    integer(4), value :: j_itemIndex
    logical :: jresult
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_occupyList
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    integer(4) :: j_index
    integer(4) :: j_cost
    class(Capital), pointer :: j_capital
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringUtil), pointer :: jtemp27
    class(GameNotificationEventHandler), pointer :: jtemp28
    class(GameNotificationEventHandler), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp27 => StringUtil_jm_getInstance_0()
        jtemp26 => StringMaker_jnew_0()
        jtemp25 => jtemp26%jm_append_1('Layer: ')
        jtemp24 => jtemp25%jm_append_1(jtemp27%jm_toString_1(j_layerInterface))
        call this%f_logUtil%jm_putF_3(jtemp24%jm_toString_0(), this, 'attemptBuild')
        j_geographicMapCellPositionArea => j_layerInterface%f_geographicMapCellPositionAreaBase
        j_occupyList => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        if ((.not. this%jm_isBuildAttemptValid_2(j_rtsPlayerLayerInterface, j_layerInterface))) then
            jresult = .false.
            return
        end if
        continue
        j_index = (j_occupyList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_layerManager)
            associate (jstaticref3 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref3((0) + 1)
            end associate
            j_geographicMapCellType => j_geographicMapInterface%jm_getCellTypeAt_1(GeographicMapCellPosition_jcast(j_occupyList%jm_get_1(j_index)))
            j_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(j_geographicMapInterface%jm_getGeographicMapCellTypeFactory_0())
            if (j_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_geographicMapCellType)) then
                call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp28 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp28%jm_fireEvent_1(this%f_roadCollisionGameNotificationEvent)
                end if
                jresult = .false.
                return
            end if
            j_index = j_index - 1
        end do
        j_cost = j_layerInterface%jm_getCost_0()
        j_capital => j_rtsPlayerLayerInterface%jm_getCapital_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Trying to Build: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_layerInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' for: $')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_cost)
        jdiscardRef => j_stringBuffer%jm_append_1(' with ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_capital%jm_getTotalMoney_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'attemptBuild')
        if ((j_cost <= j_capital%jm_getTotalMoney_0())) then
            call j_layerInterface%jm_construct_1(j_rtsPlayerLayerInterface)
            this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
            call j_capital%jm_removeMoney_1(j_cost)
            call this%jm_add_3(j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface)
            jresult = .true.
            return
        else
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp29 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp29%jm_fireEvent_1(this%f_noMoneyGameNotificationEvent)
            end if
            jresult = .false.
            return
        end if
  end function

  recursive function BuildingRTSFormInput_jm_isBuildAttemptValid_2(this, j_rtsPlayerLayerInterface, j_layerInterface) result(jresult)
    class(BuildingRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(RTSLayer), target, optional :: j_layerInterface
    logical :: jresult
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_occupyList
    class(GameNotificationEventHandler), pointer :: jtemp30
    class(GameNotificationEventHandler), pointer :: jtemp31
    class(GameNotificationEventHandler), pointer :: jtemp32
    logical :: jsc_N94183
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionArea => j_layerInterface%f_geographicMapCellPositionAreaBase
        j_occupyList => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        if (this%f_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_occupyList)) then
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp30 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp30%jm_fireEvent_1(this%f_buildingCollisionGameNotificationEvent)
            end if
            jresult = .false.
            return
        end if
        jsc_N94183 = this%f_isUnitProducer
        if (jsc_N94183) then
            jsc_N94183 = this%f_dropCellPositionHistory%jm_anyCellPositionWithDrop_1(j_geographicMapCellPositionArea%jm_getSurroundingGeographicMapCellPositionList_0())
        end if
        if (jsc_N94183) then
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp32 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp32%jm_fireEvent_1(this%f_structureToCloseCollisionGameNotificationEvent)
            end if
            jresult = .false.
            return
        else
            if (this%jm_isSurroundingCellsOffMap_1(j_layerInterface)) then
                call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp31 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp31%jm_fireEvent_1(this%f_mapEdgeGameNotificationEvent)
                end if
                jresult = .false.
                return
            end if
        end if
        jresult = .true.
        return
  end function

  recursive subroutine BuildingRTSFormInput_jm_add_3(this, j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface)
    class(BuildingRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(RTSLayer), target, optional :: j_layerInterface
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_occupyList
    class(RTSPlayerGameInput), pointer :: j_rtsPlayerGameInput
    class(GameNotificationEventHandler), pointer :: jtemp33
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionArea => j_layerInterface%f_geographicMapCellPositionAreaBase
        j_occupyList => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        call this%f_dropCellPositionHistory%jm_addAll_2(j_occupyList, j_layerInterface)
        j_rtsPlayerGameInput => RTSPlayerGameInput_jcast(j_rtsPlayerLayerInterface%jm_getPlayerGameInput_0())
        call j_rtsPlayerGameInput%jm_setSelectedRTSLayer_2(j_layerInterface, this%jm_getSelectedGeographicCellPosition_0())
        call j_layerManager%jm_append_1(j_layerInterface)
        call j_rtsPlayerLayerInterface%jm_add_1(BuildingSound_jm_getInstance_0())
        if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
            jtemp33 => GameNotificationEventHandler_jm_getInstance_0()
            call jtemp33%jm_fireEvent_1(this%f_buildingGameNotificationEvent)
        end if
  end subroutine

  recursive function BuildingRTSFormInput_jm_isSurroundingCellsOffMap_1(this, j_layerInterface) result(jresult)
    class(BuildingRTSFormInput), target :: this
    class(RTSLayer), target, optional :: j_layerInterface
    logical :: jresult
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_occupyList
    class(BasicArrayList), pointer :: j_surroundList
    integer(4) :: j_occupySize
    integer(4) :: j_surroundSize
    class(StringMaker), pointer :: j_stringBuffer
    logical :: j_isSurroundOffMap
    class(StringUtil), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionArea => j_layerInterface%f_geographicMapCellPositionAreaBase
        j_occupyList => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        j_surroundList => j_geographicMapCellPositionArea%jm_getSurroundingGeographicMapCellPositionList_0()
        j_occupySize = j_occupyList%jm_size_0()
        j_surroundSize = j_surroundList%jm_size_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('occupySize: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_occupySize)
        jdiscardRef => j_stringBuffer%jm_append_1(' surroundSize: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_surroundSize)
        jdiscardRef => j_stringBuffer%jm_append_1(' surroundList: ')
        jtemp34 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp34%jm_toString_1(j_surroundList))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'isSurroundingCellsOffMap')
        j_isSurroundOffMap = .false.
        if (((j_occupySize == 1) .and. (j_surroundSize /= 8))) then
            j_isSurroundOffMap = .true.
        else if (((j_occupySize == 4) .and. (j_surroundSize /= 12))) then
            j_isSurroundOffMap = .true.
        end if
        if (((j_occupySize == 0) .or. j_isSurroundOffMap)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function
end module BuildingRTSFormInput_m

