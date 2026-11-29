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
! package org.allbinary.game.input.form
module WaypointRTSFormInput_m
  use JR_m
  use StringMaker_m
  use RTSPlayerGameInput_m
  use AdvancedRTSGameLayer_m
  use AdvancedRTSPlayerLayerInterface_m
  use RTSGameStrings_m
  use RTSLayer_m
  use RTSLayerEvent_m
  use RTSLayerUtil_m
  use RTSPlayerLayerInterface_m
  use Capital_m
  use WaypointCellPositionHistory_m
  use WaypointLayer_m
  use WaypointEventHandlerFactory_m
  use ABCustomItem_m
  use BasicArrayList_m
  use BooleanFactory_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use GeographicMapCellPositionAreaBase_m
  use NullPathFindingLayer_m
  use NullRTSLayer_m
  use PathFindingLayerInterface_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use BasicColorFactory_m
  use AllBinaryLayerManager_m
  use ABLayer_m
  use SmallIntegerSingletonFactory_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use GeographicMapCompositeInterface_m
  use DropCellPositionHistory_m
  use RaceTrackGeographicMapCellTypeFactory_m
  use RTSFormInput_m
  use PrimaryWaypointHelper_m
  use ABHashtable_m
  use AdvancedPlayerOwnedRTSLayers_m
  use WaypointBehaviorBase_m
  use WaypointEventHandler_m
  implicit none

  type, extends(RTSFormInput) :: WaypointRTSFormInput
    class(RTSLayerEvent), pointer :: f_WAYPOINT_EVENT => null()
    class(GameNotificationEvent), pointer :: f_dragToSpotGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_spotTakenGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_buildingCollisionGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_roadCollisionGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_newWaypointGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_noMoneyGameNotificationEvent => null()
    logical :: f_isPrimaryWaypointCreator = .false.
    class(PathFindingLayerInterface), pointer :: f_stickyAssociatedRtsLayer => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => WaypointRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processAtPoint_4 => WaypointRTSFormInput_jm_processAtPoint_4
    procedure :: jm_processCellPosition_3 => WaypointRTSFormInput_jm_processCellPosition_3
    procedure :: jm_processStickyGameSpecific_5 => WaypointRTSFormInput_jm_processStickyGameSpecific_5
    procedure :: jm_attemptBuild_4 => WaypointRTSFormInput_jm_attemptBuild_4
    procedure :: jm_addWayPoint_1 => WaypointRTSFormInput_jm_addWayPoint_1
  end type


contains

  function WaypointRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointRTSFormInput)
      jresult => object
    end select
  end function

  recursive function WaypointRTSFormInput_jnew_2(j_groupInterface, j_isPrimaryWaypointCreator) result(this)
    type(JRef) :: j_groupInterface(:)
    logical, value :: j_isPrimaryWaypointCreator
    class(WaypointRTSFormInput), pointer :: this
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
    allocate(this)
    this%jclass = 'WaypointRTSFormInput'
    this%f_WAYPOINT_EVENT => RTSLayerEvent_jnew_1(NullRTSLayer_jstatic_NULL_RTS_LAYER())
    
    
    
    
    
    
    
    this%f_stickyAssociatedRtsLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
        continue ! super()
        this%f_isPrimaryWaypointCreator = j_isPrimaryWaypointCreator
        j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp1 => RTSGameStrings_jm_getInstance_0()
        jtemp2 => BooleanFactory_jm_getInstance_0()
        this%f_dragToSpotGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp1%f_DRAG_TO_SPOT, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp2%f_FALSE)
        jtemp3 => RTSGameStrings_jm_getInstance_0()
        jtemp4 => BooleanFactory_jm_getInstance_0()
        this%f_spotTakenGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp3%f_SPOT_TAKEN, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp4%f_FALSE)
        jtemp5 => RTSGameStrings_jm_getInstance_0()
        jtemp6 => BooleanFactory_jm_getInstance_0()
        this%f_buildingCollisionGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp5%f_BUILDING_COLLISION, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp6%f_FALSE)
        jtemp7 => RTSGameStrings_jm_getInstance_0()
        jtemp8 => BooleanFactory_jm_getInstance_0()
        this%f_roadCollisionGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp7%f_ROAD_COLLISION, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp8%f_FALSE)
        jtemp9 => RTSGameStrings_jm_getInstance_0()
        jtemp10 => BooleanFactory_jm_getInstance_0()
        this%f_newWaypointGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp9%f_NEW_WAYPOINT, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp10%f_FALSE)
        jtemp11 => RTSGameStrings_jm_getInstance_0()
        jtemp12 => BooleanFactory_jm_getInstance_0()
        this%f_noMoneyGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp11%f_NO_MONEY, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp12%f_FALSE)
  end function

  recursive subroutine WaypointRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(WaypointRTSFormInput), target :: this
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
        call this%f_dragToSpotGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_spotTakenGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_buildingCollisionGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_roadCollisionGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_newWaypointGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_noMoneyGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive subroutine WaypointRTSFormInput_jm_processAtPoint_4(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
    class(WaypointRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GPoint), target, optional :: j_point
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_x
    integer(4) :: j_y
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GameNotificationEventHandler), pointer :: jtemp13
    class(GameNotificationEventHandler), pointer :: jtemp14
    logical :: jsc_N90458
    logical :: jsc_N90592
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_process_1(j_layerManager)
        jsc_N90458 = this%jm_isStickyItemSelected_0()
        if (.not. jsc_N90458) then
            jsc_N90458 = JR_same(j_associatedRtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        end if
        if (jsc_N90458) then
            jsc_N90592 = this%jm_isStickyItemSelected_0()
            if (jsc_N90592) then
                jsc_N90592 = JR_same(j_associatedRtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
            end if
            if (jsc_N90592) then
                j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_layerManager)
                associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
                j_geographicMapInterface => jstaticref2((0) + 1)
                end associate
                j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
                j_x = (j_point%jm_getX_0() + j_allBinaryTiledLayer%jm_getXP_0())
                j_y = (j_point%jm_getY_0() + j_allBinaryTiledLayer%jm_getYP_0())
                j_geographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2(j_x, j_y)
                call this%jm_processCellPosition_3(j_rtsPlayerLayerInterface, j_layerManager, j_geographicMapCellPosition)
            else
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp14 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp14%jm_fireEvent_1(this%f_dragToSpotGameNotificationEvent)
                end if
            end if
        else
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp13 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp13%jm_fireEvent_1(this%f_spotTakenGameNotificationEvent)
            end if
        end if
  end subroutine

  recursive subroutine WaypointRTSFormInput_jm_processCellPosition_3(this, j_rtsPlayerLayerInterface, j_layerManager, j_geographicMapCellPosition)
    class(WaypointRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(4) :: j_itemIndex
    class(GPoint), pointer :: j_cellPoint
    class(RTSLayer), pointer :: j_rtsLayer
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
        j_itemIndex = this%jm_getSelectedStickyItemIndex_0()
        if ((CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v) == CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
            this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v => this%jm_getInstance_3(j_layerManager, this%jm_getSelectedStickyItem_0(), j_geographicMapCellPosition)
        else
            j_cellPoint => j_geographicMapCellPosition%jm_getPoint_0()
            j_rtsLayer => RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v))
            call j_rtsLayer%jm_setPosition_3(j_cellPoint%jm_getX_0(), j_cellPoint%jm_getY_0(), j_rtsLayer%jm_getZP_0())
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_rtsLayer%f_allBinaryGameLayerManagerP)
            associate (jstaticref3 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref3((0) + 1)
            end associate
            call j_rtsLayer%f_geographicMapCellPositionAreaBase%jm_update_1(j_geographicMapInterface)
        end if
        jdiscardBoolean = this%jm_attemptBuild_4(j_rtsPlayerLayerInterface, j_layerManager, RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_itemIndex) + 1)%v)), j_itemIndex)
  end subroutine

  recursive subroutine WaypointRTSFormInput_jm_processStickyGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(WaypointRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(ABHashtable), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Set Sticking Item: ' // JR_toString(j_item)), this, 'processSticky')
        call this%jm_setSelectedStickyItem_1(j_item)
        call this%jm_setSelectedStickyItemIndex_1(j_index)
        call this%jm_setStickyItemSelected_1(.true.)
        this%f_stickyAssociatedRtsLayer => RTSLayer_jcast(j_associatedRtsLayer)
        jtemp15 => this%jm_getHashtable_0()
        jdiscardRef => jtemp15%jm_put_2(ABLayer_jstatic_ID(), j_associatedRtsLayer)
  end subroutine

  recursive function WaypointRTSFormInput_jm_attemptBuild_4(this, j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface, j_itemIndex) result(jresult)
    class(WaypointRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(RTSLayer), target, optional :: j_layerInterface
    integer(4), value :: j_itemIndex
    logical :: jresult
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(BasicArrayList), pointer :: j_list
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(RaceTrackGeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(GeographicMapCellType), pointer :: j_geographicMapCellType
    integer(4) :: j_index
    integer(4) :: j_cost
    class(Capital), pointer :: j_capital
    class(StringMaker), pointer :: j_stringBuffer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(WaypointLayer), pointer :: j_waypointLayer
    class(RTSPlayerGameInput), pointer :: j_rtsPlayerGameInput
    class(AdvancedRTSPlayerLayerInterface), pointer :: j_advancedRTSPlayerLayerInterface
    class(AdvancedRTSGameLayer), pointer :: j_waypointAvancedRTSGameLayer
    class(DropCellPositionHistory), pointer :: jtemp16
    class(WaypointCellPositionHistory), pointer :: jtemp17
    class(GameNotificationEventHandler), pointer :: jtemp18
    class(GameNotificationEventHandler), pointer :: jtemp19
    integer(4) :: jtemp20
    class(GameNotificationEventHandler), pointer :: jtemp21
    class(WaypointCellPositionHistory), pointer :: jtemp22
    class(AdvancedPlayerOwnedRTSLayers), pointer :: jtemp23
    class(WaypointBase), pointer :: jtemp24
    class(WaypointBehaviorBase), pointer :: jtemp25
    class(GameNotificationEventHandler), pointer :: jtemp26
    logical :: jsc_N92567
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Layer: ' // JR_toString(j_layerInterface)), this, 'attemptBuild')
        if ((.not. present(j_layerInterface))) then
            call this%f_logUtil%jm_put_4('Layer was null', this, 'attemptBuild', JR_newJObject('Exception'))
            jresult = .false.
            return
        end if
        j_geographicMapCellPositionArea => j_layerInterface%f_geographicMapCellPositionAreaBase
        j_list => j_geographicMapCellPositionArea%jm_getOccupyingGeographicMapCellPositionList_0()
        jtemp16 => DropCellPositionHistory_jm_getInstance_0()
        jsc_N92567 = jtemp16%jm_anyCellPositionWithDrop_1(j_list)
        if (.not. jsc_N92567) then
            jtemp17 => WaypointCellPositionHistory_jm_getInstance_0()
            jsc_N92567 = jtemp17%jm_anyCellPositionWithDrop_1(j_list)
        end if
        if (jsc_N92567) then
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp18 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp18%jm_fireEvent_1(this%f_buildingCollisionGameNotificationEvent)
            end if
            jresult = .false.
            return
        end if
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_layerManager)
        associate (jstaticref4 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref4((0) + 1)
        end associate
        j_raceTrackGeographicMapCellTypeFactory => RaceTrackGeographicMapCellTypeFactory_jcast(j_geographicMapInterface%jm_getGeographicMapCellTypeFactory_0())
        continue
        j_index = j_list%jm_size_0()
        do
            j_index = j_index - 1
        jtemp20 = j_index
            if (.not. ((jtemp20 >= 0))) exit
            j_geographicMapCellType => j_geographicMapInterface%jm_getCellTypeAt_1(GeographicMapCellPosition_jcast(j_list%jm_get_1(j_index)))
            if (j_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_geographicMapCellType)) then
                call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp19 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp19%jm_fireEvent_1(this%f_roadCollisionGameNotificationEvent)
                end if
                jresult = .false.
                return
            end if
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
            jtemp22 => WaypointCellPositionHistory_jm_getInstance_0()
            call jtemp22%jm_addList_2(j_list, j_layerInterface)
            j_geographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2(j_layerInterface%jm_getXP_0(), j_layerInterface%jm_getYP_0())
            j_waypointLayer => WaypointLayer_jcast(j_layerInterface)
            call this%jm_addWayPoint_1(j_waypointLayer)
            j_rtsPlayerGameInput => RTSPlayerGameInput_jcast(j_rtsPlayerLayerInterface%jm_getPlayerGameInput_0())
            call j_rtsPlayerGameInput%jm_setSelectedRTSLayer_2(j_layerInterface, j_geographicMapCellPosition)
            j_advancedRTSPlayerLayerInterface => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface)
            jtemp23 => j_advancedRTSPlayerLayerInterface%jm_getAdvancedPlayerOwnedRTSLayers_0()
            call jtemp23%jm_addWaypoint_1(j_layerInterface)
            call j_layerManager%jm_append_1(j_layerInterface)
            j_waypointAvancedRTSGameLayer => AdvancedRTSGameLayer_jcast(j_waypointLayer)
            jtemp25 => j_waypointAvancedRTSGameLayer%jm_getWaypointBehavior_0()
            jtemp24 => jtemp25%jm_getWaypoint_0()
            call j_rtsPlayerLayerInterface%jm_add_1(jtemp24%jm_getSound_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp26 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp26%jm_fireEvent_1(this%f_newWaypointGameNotificationEvent)
            end if
            jresult = .true.
            return
        else
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp21 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp21%jm_fireEvent_1(this%f_noMoneyGameNotificationEvent)
            end if
            jresult = .false.
            return
        end if
  end function

  recursive subroutine WaypointRTSFormInput_jm_addWayPoint_1(this, j_layerInterface)
    class(WaypointRTSFormInput), target :: this
    class(WaypointLayer), target, optional :: j_layerInterface
    class(AdvancedRTSGameLayer), pointer :: j_stickyAssociatedAdvandedRtsLayer
    class(BasicArrayList), pointer :: j_list
    class(WaypointBehaviorBase), pointer :: jtemp27
    class(RTSLayerUtil), pointer :: jtemp28
    class(PrimaryWaypointHelper), pointer :: jtemp29
    class(WaypointEventHandler), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stickyAssociatedAdvandedRtsLayer => AdvancedRTSGameLayer_jcast(this%f_stickyAssociatedRtsLayer)
        jtemp27 => j_stickyAssociatedAdvandedRtsLayer%jm_getWaypointBehavior_0()
        j_list => jtemp27%jm_getOwnedWaypointList_0()
        jtemp28 => RTSLayerUtil_jm_getInstance_0()
        call jtemp28%jm_destroyAndClear_1(j_list)
        jdiscardBoolean = j_list%jm_add_1(j_layerInterface)
        if (this%f_isPrimaryWaypointCreator) then
            jtemp29 => PrimaryWaypointHelper_jm_getInstance_0()
            call jtemp29%jm_setWaypointLayer_1(j_layerInterface)
        end if
        call this%f_WAYPOINT_EVENT%jm_setRtsLayer_1(j_layerInterface)
        associate (jstaticref5 => j_layerInterface%jm_getGroupInterface_0())
        jtemp30 => WaypointEventHandlerFactory_jm_getInstance_1(jstaticref5((0) + 1))
        end associate
        call jtemp30%jm_fireEvent_1(this%f_WAYPOINT_EVENT)
  end subroutine
end module WaypointRTSFormInput_m

