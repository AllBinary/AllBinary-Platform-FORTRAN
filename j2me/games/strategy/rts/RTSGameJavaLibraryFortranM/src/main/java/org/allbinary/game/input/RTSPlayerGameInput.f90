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
! package org.allbinary.game.input
module RTSPlayerGameInput_m
  use JR_m
  use Canvas_m
  use Graphics_m
  use RTSFormInput_m
  use RTSLayer_m
  use RTSLayerInfoPaintable_m
  use RTSPlayerLayerInterface_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Features_m
  use InputFeatureFactory_m
  use AllBinaryGameCanvas_m
  use GameKeyEvent_m
  use NullRTSFormInputFactory_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use NullRTSLayer_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use BasicColorFactory_m
  use DisplayChangeEvent_m
  use MotionGestureEvent_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use StringMaker_m
  use StringUtil_m
  use SecondaryPlayerQueueFactory_m
  use SelectSound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use SimpleGeographicMapCellPositionFactory_m
  use CommonLabels_m
  use PlayerGameInput_m
  use GameInputProcessor_m
  use InputFactory_m
  use ScrollMapPlayerGameInput_m
  use SelectedRTSLayersPlayerGameInput_m
  use LayerPositionFinderInterface_m
  use SelectRTSLayerVisitorFactoryInterface_m
  use RTSPlayerLeftGameInputProcessor_m
  use RTSPlayerRightGameInputProcessor_m
  use RTSPlayerFireGameInputProcessor_m
  use GameInputProcessorUtil_m
  use PlayerQueue_m
  implicit none

  type, extends(PlayerGameInput) :: RTSPlayerGameInput
    type(JRef), allocatable :: f_inputProcessorArray(:)
    type(JRef), allocatable :: f_removeInputProcessorArray(:)
    class(BasicArrayList), pointer :: f_inputList => null()
    logical :: f_isSingleKeyProcessing = .false.
    class(AllBinaryGameCanvas), pointer :: f_gameCanvas => null()
    class(BasicArrayList), pointer :: f_motionGestureInputList => null()
    class(ScrollMapPlayerGameInput), pointer :: f_scrollPlayerGameInput => null()
    class(SelectedRTSLayersPlayerGameInput), pointer :: f_selectedRTSLayerPlayerGameInput => null()
    class(RTSLayerInfoPaintable), pointer :: f_towerInfoPaintable => null()
    class(RTSPlayerLayerInterface), pointer :: f_rtsPlayerLayerInterface => null()
    class(LayerPositionFinderInterface), pointer :: f_layerPositionFinderInterface => null()
    class(RTSFormInput), pointer :: f_selectedRtsFormInput => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => RTSPlayerGameInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_onDisplayChangeEvent_1 => RTSPlayerGameInput_jm_onDisplayChangeEvent_1
    procedure :: jm_left_0 => RTSPlayerGameInput_jm_left_0
    procedure :: jm_right_0 => RTSPlayerGameInput_jm_right_0
    procedure :: jm_initInputProcessors_0 => RTSPlayerGameInput_jm_initInputProcessors_0
    procedure :: jm_processInput_1 => RTSPlayerGameInput_jm_processInput_1
    procedure :: jm_processMotionInput_1 => RTSPlayerGameInput_jm_processMotionInput_1
    procedure :: jm_select_1 => RTSPlayerGameInput_jm_select_1
    procedure :: jm_setSelectedRTSLayer_2 => RTSPlayerGameInput_jm_setSelectedRTSLayer_2
    procedure :: jm_paint_1 => RTSPlayerGameInput_jm_paint_1
    procedure :: jm_updatePaintable_0 => RTSPlayerGameInput_jm_updatePaintable_0
    procedure :: jm_getSelectedBuildingPlayerGameInput_0 => RTSPlayerGameInput_jm_getSelectedBuildingPlayerGameInput_0
    procedure :: jm_getSelectedRtsFormInput_0 => RTSPlayerGameInput_jm_getSelectedRtsFormInput_0
    procedure :: jm_setSelectedRtsFormInput_1 => RTSPlayerGameInput_jm_setSelectedRtsFormInput_1
    procedure :: jm_getRtsPlayerLayerInterface_0 => RTSPlayerGameInput_jm_getRtsPlayerLayerInterface_0
    procedure :: jm_getRTSLayerInfoPaintable_0 => RTSPlayerGameInput_jm_getRTSLayerInfoPaintable_0
    procedure :: jm_getMotionGestureInputList_0 => RTSPlayerGameInput_jm_getMotionGestureInputList_0
    procedure :: jm_getGameCanvas_0 => RTSPlayerGameInput_jm_getGameCanvas_0
    procedure :: jm_isIsSingleKeyProcessing_0 => RTSPlayerGameInput_jm_isIsSingleKeyProcessing_0
    procedure :: jm_getScrollPlayerGameInput_0 => RTSPlayerGameInput_jm_getScrollPlayerGameInput_0
  end type


contains

  function RTSPlayerGameInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSPlayerGameInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSPlayerGameInput)
      jresult => object
    end select
  end function

  recursive function RTSPlayerGameInput_jnew_7(j_gameCanvas, j_inputList, j_playerInputId, j_towerInfoPaintable, j_rtsPlayerLayerInterface, j_layerPositionFinderInterface, j_selectRTSLayerVisitorFactoryInterface) result(this)
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvas
    class(BasicArrayList), target, optional :: j_inputList
    integer(4), value :: j_playerInputId
    class(RTSLayerInfoPaintable), target, optional :: j_towerInfoPaintable
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(LayerPositionFinderInterface), target, optional :: j_layerPositionFinderInterface
    class(SelectRTSLayerVisitorFactoryInterface), target, optional :: j_selectRTSLayerVisitorFactoryInterface
    class(RTSPlayerGameInput), pointer :: this
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(InputFactory), pointer :: jtemp1
    class(InputFactory), pointer :: jtemp2
    class(Features), pointer :: jtemp3
    class(InputFeatureFactory), pointer :: jtemp4
    class(Features), pointer :: jtemp5
    class(InputFeatureFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RTSPlayerGameInput'
    jtemp1 => InputFactory_jm_getInstance_0()
    this%f_inputProcessorArray = JR_newRefArray(jtemp1%f_MAX)
    jtemp2 => InputFactory_jm_getInstance_0()
    this%f_removeInputProcessorArray = JR_newRefArray(jtemp2%f_MAX)
    
    jtemp4 => InputFeatureFactory_jm_getInstance_0()
    jtemp6 => InputFeatureFactory_jm_getInstance_0()
    jtemp3 => Features_jm_getInstance_0()
    jtemp5 => Features_jm_getInstance_0()
    this%f_isSingleKeyProcessing = (jtemp3%jm_isFeature_1(jtemp4%f_SINGLE_KEY_REPEAT_PRESS) .or. jtemp5%jm_isFeature_1(jtemp6%f_SINGLE_KEY_PRESS))
    
    this%f_motionGestureInputList => BasicArrayListD_jnew_0()
    
    
    
    
    
    this%f_selectedRtsFormInput => NullRTSFormInputFactory_jm_getInstance_0()
        continue ! super()
        call this%jm_initInputProcessors_0()
        this%f_gameCanvas => j_gameCanvas
        this%f_inputList => j_inputList
        this%f_towerInfoPaintable => j_towerInfoPaintable
        this%f_rtsPlayerLayerInterface => j_rtsPlayerLayerInterface
        this%f_selectedRTSLayerPlayerGameInput => SelectedRTSLayersPlayerGameInput_jnew_5(this%jm_getRTSLayerInfoPaintable_0(), this%jm_getRtsPlayerLayerInterface_0(), this%f_inputList, j_playerInputId, j_selectRTSLayerVisitorFactoryInterface)
        if ((.not. JR_same(this%f_rtsPlayerLayerInterface, NullRTSLayer_jstatic_NULL_RTS_LAYER()))) then
            call this%jm_setSelectedRtsFormInput_1(this%f_rtsPlayerLayerInterface%jm_getRTSFormInput_0())
        end if
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_gameCanvas%jm_getLayerManager_0())
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        this%f_scrollPlayerGameInput => ScrollMapPlayerGameInput_jnew_3(j_geographicMapInterface, this%f_inputList, j_playerInputId)
        this%f_layerPositionFinderInterface => j_layerPositionFinderInterface
  end function

  recursive subroutine RTSPlayerGameInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(RTSPlayerGameInput), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_selectedRTSLayerPlayerGameInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        if ((.not. JR_same(this%f_selectedRtsFormInput, NullRTSFormInputFactory_jm_getInstance_0()))) then
            call this%f_selectedRtsFormInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        end if
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_onDisplayChangeEvent_1(this, j_displayChangeEvent)
    class(RTSPlayerGameInput), target :: this
    class(DisplayChangeEvent), target, optional :: j_displayChangeEvent
    class(RTSLayerInfoPaintable), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'onDisplayChangeEvent')
            jtemp7 => this%jm_getRTSLayerInfoPaintable_0()
            call jtemp7%jm_update_0()
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_left_0(this)
    class(RTSPlayerGameInput), target :: this
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%f_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        call jtemp8%jm_processInputKey_1(Canvas_jstatic_LEFT())
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_right_0(this)
    class(RTSPlayerGameInput), target :: this
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => this%f_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        call jtemp9%jm_processInputKey_1(Canvas_jstatic_RIGHT())
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_initInputProcessors_0(this)
    class(RTSPlayerGameInput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_inputProcessorArray((Canvas_jstatic_LEFT()) + 1)%v => RTSPlayerLeftGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM0()) + 1)%v => GameInputProcessor_jcast(this%f_inputProcessorArray((Canvas_jstatic_LEFT()) + 1)%v)
        this%f_inputProcessorArray((Canvas_jstatic_RIGHT()) + 1)%v => RTSPlayerRightGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_POUND()) + 1)%v => GameInputProcessor_jcast(this%f_inputProcessorArray((Canvas_jstatic_RIGHT()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v => RTSPlayerFireGameInputProcessor_jnew_1(this)
        this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM3()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM3()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_LEFT()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_RIGHT()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM0()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        this%f_removeInputProcessorArray((Canvas_jstatic_KEY_POUND()) + 1)%v => GameInputProcessor_jcast(this%f_removeInputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v)
        call GameInputProcessorUtil_jm_init_1(this%f_inputProcessorArray)
        call GameInputProcessorUtil_jm_init_1(this%f_removeInputProcessorArray)
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_processInput_1(this, j_layerManager)
    class(RTSPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    integer(4) :: j_size
    integer(4) :: j_key
    class(GameKeyEvent), pointer :: j_gameKeyEvent
    integer(4) :: j_index
    class(ScrollMapPlayerGameInput), pointer :: jtemp10
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_processMotionInput_1(j_layerManager)
            j_size = this%f_inputList%jm_size_0()
            j_key = 0
            j_index = 0
            do while ((j_index < j_size))
                j_gameKeyEvent => GameKeyEvent_jcast(this%f_inputList%jm_get_1(j_index))
                j_key = j_gameKeyEvent%jm_getKey_0()
                jtemp10 => this%jm_getScrollPlayerGameInput_0()
                call jtemp10%jm_processInputKey_1(j_key)
                jtemp11 => this%jm_getSelectedBuildingPlayerGameInput_0()
                call jtemp11%jm_processInputKey_1(j_key)
                associate (jstaticref2 => GameInputProcessor_jcast(this%f_inputProcessorArray((j_key) + 1)%v))
                call jstaticref2%jm_processEvent_2(j_layerManager, j_gameKeyEvent)
                end associate
                associate (jstaticref3 => GameInputProcessor_jcast(this%f_removeInputProcessorArray((j_key) + 1)%v))
                call jstaticref3%jm_processEvent_2(j_layerManager, j_gameKeyEvent)
                end associate
                j_index = j_index + 1
            end do
            if (this%jm_isIsSingleKeyProcessing_0()) then
                call this%jm_clear_0()
            else
                call this%jm_update_0()
            end if
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_processMotionInput_1(this, j_layerManager)
    class(RTSPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    continue
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_select_1(this, j_motionGestureEvent)
    class(RTSPlayerGameInput), target :: this
    class(MotionGestureEvent), target, optional :: j_motionGestureEvent
    class(GPoint), pointer :: j_point
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_x
    integer(4) :: j_y
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(CommonLabels), pointer :: j_commonLabels
    class(AllBinaryLayer), pointer :: j_layer
    class(CollidableDestroyableDamageableLayer), pointer :: j_foundRTSLayer
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(PlayerQueue), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_point => j_motionGestureEvent%jm_getCurrentPoint_0()
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_gameCanvas%jm_getLayerManager_0())
        associate (jstaticref4 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref4((0) + 1)
        end associate
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_x = (j_point%jm_getX_0() + j_allBinaryTiledLayer%jm_getXP_0())
        j_y = (j_point%jm_getY_0() + j_allBinaryTiledLayer%jm_getYP_0())
        j_geographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2(j_x, j_y)
        if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            jtemp18 => SecondaryPlayerQueueFactory_jm_getInstance_0()
            call jtemp18%jm_add_1(SelectSound_jm_getInstance_0())
            j_layer => this%f_layerPositionFinderInterface%jm_getLayerInterface_1(j_geographicMapCellPosition)
            if (JR_same(j_layer, AllBinaryLayer_jstatic_NULL_ALLBINARY_LAYER())) then
                j_layer => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
            else
                j_geographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2(j_layer%jm_getXP_0(), j_layer%jm_getYP_0())
            end if
            j_foundRTSLayer => CollidableDestroyableDamageableLayer_jcast(j_layer)
            call this%jm_setSelectedRTSLayer_2(j_foundRTSLayer, j_geographicMapCellPosition)
        else
            j_commonLabels => CommonLabels_jm_getInstance_0()
            jtemp17 => StringMaker_jnew_0()
            jtemp16 => jtemp17%jm_append_1('Off Of Map -')
            jtemp15 => jtemp16%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
            jtemp14 => jtemp15%jm_appendint_1(j_allBinaryTiledLayer%jm_getWidth_0())
            jtemp13 => jtemp14%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
            jtemp12 => jtemp13%jm_appendint_1(j_allBinaryTiledLayer%jm_getHeight_0())
            call this%f_logUtil%jm_putF_3(jtemp12%jm_toString_0(), this, 'select')
        end if
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_setSelectedRTSLayer_2(this, j_rtsLayer, j_geographicMapCellPosition)
    class(RTSPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp19 => this%jm_getSelectedBuildingPlayerGameInput_0()
        call jtemp19%jm_setSelectedRTSLayer_1(j_rtsLayer)
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_paint_1(this, j_graphics)
    class(RTSPlayerGameInput), target :: this
    class(Graphics), target, optional :: j_graphics
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_width
    integer(4) :: j_height
    class(GPoint), pointer :: j_point
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    class(RTSFormInput), pointer :: jtemp20
    class(BasicColorFactory), pointer :: jtemp21
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp20 => this%jm_getSelectedRtsFormInput_0()
        j_geographicMapCellPosition => jtemp20%jm_getSelectedGeographicCellPosition_0()
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_gameCanvas%jm_getLayerManager_0())
        associate (jstaticref5 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref5((0) + 1)
        end associate
        j_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        jtemp21 => BasicColorFactory_jm_getInstance_0()
        call j_graphics%jm_setColor_1(jtemp21%f_GREEN%jm_intValue_0())
        jtemp22 => this%jm_getSelectedBuildingPlayerGameInput_0()
        j_list => jtemp22%jm_getPaintSelectedRTSLayersList_0()
        j_width = 0
        j_height = 0
        if ((j_list%jm_size_0() > 0)) then
            j_index = (j_list%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_rtsLayer => RTSLayer_jcast(j_list%jm_get_1(j_index))
                j_width = j_rtsLayer%jm_getWidth_0()
                j_height = j_rtsLayer%jm_getHeight_0()
                call j_graphics%jm_drawRect_4((j_rtsLayer%jm_getXP_0() - j_allBinaryTiledLayer%jm_getXP_0()), (j_rtsLayer%jm_getYP_0() - j_allBinaryTiledLayer%jm_getYP_0()), j_width, j_height)
                j_index = j_index - 1
            end do
        else if ((.not. JR_same(j_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            j_point => j_geographicMapCellPosition%jm_getPoint_0()
            j_width = j_allBinaryTiledLayer%jm_getCellWidth_0()
            j_height = j_allBinaryTiledLayer%jm_getCellHeight_0()
            call j_graphics%jm_drawRect_4((j_point%jm_getX_0() - j_allBinaryTiledLayer%jm_getXP_0()), (j_point%jm_getY_0() - j_allBinaryTiledLayer%jm_getYP_0()), j_width, j_height)
        end if
  end subroutine

  recursive subroutine RTSPlayerGameInput_jm_updatePaintable_0(this)
    class(RTSPlayerGameInput), target :: this
    continue
  end subroutine

  recursive function RTSPlayerGameInput_jm_getSelectedBuildingPlayerGameInput_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(SelectedRTSLayersPlayerGameInput), pointer :: jresult
        jresult => this%f_selectedRTSLayerPlayerGameInput
        return
  end function

  recursive function RTSPlayerGameInput_jm_getSelectedRtsFormInput_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(RTSFormInput), pointer :: jresult
        jresult => this%f_selectedRtsFormInput
        return
  end function

  recursive subroutine RTSPlayerGameInput_jm_setSelectedRtsFormInput_1(this, j_selectedRtsFormInput)
    class(RTSPlayerGameInput), target :: this
    class(RTSFormInput), target, optional :: j_selectedRtsFormInput
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringUtil), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp26 => StringUtil_jm_getInstance_0()
        jtemp25 => StringMaker_jnew_0()
        jtemp24 => jtemp25%jm_append_1('RTSFormInput: ')
        jtemp23 => jtemp24%jm_append_1(jtemp26%jm_toString_1(j_selectedRtsFormInput))
        call this%f_logUtil%jm_putF_3(jtemp23%jm_toString_0(), this, 'setSelectedRtsFormInput')
        this%f_selectedRtsFormInput => j_selectedRtsFormInput
  end subroutine

  recursive function RTSPlayerGameInput_jm_getRtsPlayerLayerInterface_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(RTSPlayerLayerInterface), pointer :: jresult
        jresult => this%f_rtsPlayerLayerInterface
        return
  end function

  recursive function RTSPlayerGameInput_jm_getRTSLayerInfoPaintable_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(RTSLayerInfoPaintable), pointer :: jresult
        jresult => this%f_towerInfoPaintable
        return
  end function

  recursive function RTSPlayerGameInput_jm_getMotionGestureInputList_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_motionGestureInputList
        return
  end function

  recursive function RTSPlayerGameInput_jm_getGameCanvas_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(AllBinaryGameCanvas), pointer :: jresult
        jresult => this%f_gameCanvas
        return
  end function

  recursive function RTSPlayerGameInput_jm_isIsSingleKeyProcessing_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    logical :: jresult
        jresult = this%f_isSingleKeyProcessing
        return
  end function

  recursive function RTSPlayerGameInput_jm_getScrollPlayerGameInput_0(this) result(jresult)
    class(RTSPlayerGameInput), target :: this
    class(ScrollMapPlayerGameInput), pointer :: jresult
        jresult => this%f_scrollPlayerGameInput
        return
  end function
end module RTSPlayerGameInput_m

