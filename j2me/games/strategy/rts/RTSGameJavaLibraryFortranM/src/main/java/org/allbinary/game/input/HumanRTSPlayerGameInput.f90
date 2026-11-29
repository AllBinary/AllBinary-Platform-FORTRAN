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
module HumanRTSPlayerGameInput_m
  use JR_m
  use Graphics_m
  use RTSFormInput_m
  use MultiSelectPaintable_m
  use RTSGameStrings_m
  use RTSLayer_m
  use RTSLayerInfoPaintable_m
  use RTSPlayerLayerInterface_m
  use GameStateFactory_m
  use EndLevelNoBuildingSelectedTouchButtonsBuilder_m
  use EndLevelTouchButtonsBuilder_m
  use NoBuildingSelectedTouchButtonsBuilder_m
  use RTSTouchButtonsBuilder_m
  use SelectBuildingSound_m
  use BasicArrayList_m
  use CommonSeps_m
  use StringMaker_m
  use LogUtil_m
  use BooleanFactory_m
  use AllBinaryGameCanvas_m
  use AllBinaryGameLayerManager_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use PointFactory_m
  use BasicColorFactory_m
  use ScrollSelectionForm_m
  use ABCustomItem_m
  use NullInitUpdatePaintable_m
  use TouchButtonsBuilderFactory_m
  use MotionGestureInput_m
  use TouchMotionGestureFactory_m
  use BaseMotionGestureEventListener_m
  use BasicMotionGesturesHandler_m
  use MotionGestureEvent_m
  use AllBinaryLayerManager_m
  use SmallIntegerSingletonFactory_m
  use CommonLabels_m
  use StringUtil_m
  use RectangleCollisionUtil_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use ViewPositionBase_m
  use RTSPlayerGameInput_m
  use LayerPositionFinderInterface_m
  use SelectRTSLayerVisitorFactoryInterface_m
  use SelectedRTSLayersPlayerGameInput_m
  use PlayerOwnedRTSLayers_m
  implicit none

  type, extends(RTSPlayerGameInput) :: HumanRTSPlayerGameInput
    logical :: f_isDragging = .false.
    class(GameStateFactory), pointer :: f_gameStateFactory => null()
    class(RectangleCollisionUtil), pointer :: f_rectangleCollisionUtil => null()
    class(TouchMotionGestureFactory), pointer :: f_touchMotionGestureFactory => null()
    class(MotionGestureInput), pointer :: f_PRESSED => null()
    class(MotionGestureInput), pointer :: f_RELEASED => null()
    class(TouchButtonsBuilderFactory), pointer :: f_touchButtonsBuilderFactory => null()
    class(GameNotificationEvent), pointer :: f_notYoursGameNotificationEvent => null()
    class(CollidableDestroyableDamageableLayer), pointer :: f_selectedRtsLayer => null()
    class(GPoint), pointer :: f_startPoint => null()
    class(GPoint), pointer :: f_endPoint => null()
    character(len=:), allocatable :: f_POSSIBLE
    character(len=:), allocatable :: f_AT
    character(len=:), allocatable :: f_METHOD
    character(len=:), allocatable :: f_ADDING
    character(len=:), allocatable :: f_SPACE
    class(MultiSelectPaintable), pointer :: f_multiSelectPaintable => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => HumanRTSPlayerGameInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processDraggingMotionInput_1 => HumanRTSPlayerGameInput_jm_processDraggingMotionInput_1
    procedure :: jm_makeSelection_0 => HumanRTSPlayerGameInput_jm_makeSelection_0
    procedure :: jm_processSelectionBoxMotionInput_1 => HumanRTSPlayerGameInput_jm_processSelectionBoxMotionInput_1
    procedure :: jm_processMotionInput_1 => HumanRTSPlayerGameInput_jm_processMotionInput_1
    procedure :: jm_setSelectedRtsFormInput_1 => HumanRTSPlayerGameInput_jm_setSelectedRtsFormInput_1
    procedure :: jm_updateFormForLayer_1 => HumanRTSPlayerGameInput_jm_updateFormForLayer_1
    procedure :: jm_updateForm_2 => HumanRTSPlayerGameInput_jm_updateForm_2
    procedure :: jm_setSelectedRTSLayer_2 => HumanRTSPlayerGameInput_jm_setSelectedRTSLayer_2
    procedure :: jm_updatePaintable_0 => HumanRTSPlayerGameInput_jm_updatePaintable_0
    procedure :: jm_paint_1 => HumanRTSPlayerGameInput_jm_paint_1
    procedure :: jm_onMotionGestureEvent_1 => HumanRTSPlayerGameInput_jm_onMotionGestureEvent_1
    procedure :: jm_onScrolledMotionGestureEvent_1 => HumanRTSPlayerGameInput_jm_onScrolledMotionGestureEvent_1
    procedure :: jm_getSelectedRtsLayer_0 => HumanRTSPlayerGameInput_jm_getSelectedRtsLayer_0
    procedure :: jm_setSelectedRtsLayer_1 => HumanRTSPlayerGameInput_jm_setSelectedRtsLayer_1
  end type

  ! HumanRTSPlayerGameInput used as a BaseMotionGestureEventListener
  type, extends(BaseMotionGestureEventListener) :: HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener
    class(HumanRTSPlayerGameInput), pointer :: jtarget => null()
  contains
    procedure :: jm_onMotionGestureEvent_1 => HumanRTSPlayerGameInput_jas_BaseMotionGestureEventList_f27f6690
    procedure :: jm_onScrolledMotionGestureEvent_1 => HumanRTSPlayerGameInput_jas_BaseMotionGestureEventList_79d159dc
  end type


contains

  function HumanRTSPlayerGameInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HumanRTSPlayerGameInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HumanRTSPlayerGameInput)
      jresult => object
    class is (HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener)
      jresult => object%jtarget
    end select
  end function

  function HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener_jnew(object) result(jresult)
    class(HumanRTSPlayerGameInput), target :: object
    class(HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HumanRTSPlayerGameInput'
    jresult%jtarget => object
  end function

  recursive subroutine HumanRTSPlayerGameInput_jas_BaseMotionGestureEventList_f27f6690(this, j_motionGestureEvent)
    class(HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener), target :: this
    class(MotionGestureEvent), target, optional :: j_motionGestureEvent
    call this%jtarget%jm_onMotionGestureEvent_1(j_motionGestureEvent)
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jas_BaseMotionGestureEventList_79d159dc(this, j_motionGestureEvent)
    class(HumanRTSPlayerGameInput_jas_BaseMotionGestureEventListener), target :: this
    class(MotionGestureEvent), target, optional :: j_motionGestureEvent
    call this%jtarget%jm_onScrolledMotionGestureEvent_1(j_motionGestureEvent)
  end subroutine

  recursive function HumanRTSPlayerGameInput_jnew_8(j_gameCanvas, j_inputList, j_playerInputId, j_towerInfoPaintable, j_rtsPlayerLayerInterface, j_layerPositionFinderInterface, j_selectRTSLayerVisitorFactoryInterface, j_touchButtonsBuilderFactory) result(this)
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvas
    class(BasicArrayList), target, optional :: j_inputList
    integer(4), value :: j_playerInputId
    class(RTSLayerInfoPaintable), target, optional :: j_towerInfoPaintable
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(LayerPositionFinderInterface), target, optional :: j_layerPositionFinderInterface
    class(SelectRTSLayerVisitorFactoryInterface), target, optional :: j_selectRTSLayerVisitorFactoryInterface
    class(TouchButtonsBuilderFactory), target, optional :: j_touchButtonsBuilderFactory
    class(HumanRTSPlayerGameInput), pointer :: this
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(RTSGameStrings), pointer :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
    class(BooleanFactory), pointer :: jtemp3
    class(BasicMotionGesturesHandler), pointer :: jtemp4
    class(PointFactory), pointer :: jtemp13
    class(PointFactory), pointer :: jtemp14
    class(CommonSeps), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HumanRTSPlayerGameInput'
    this%f_POSSIBLE = ''
    this%f_AT = ''
    this%f_METHOD = ''
    this%f_ADDING = ''
    this%f_SPACE = ''
    this%f_isDragging = .false.
    this%f_gameStateFactory => GameStateFactory_jm_getInstance_0()
    this%f_rectangleCollisionUtil => RectangleCollisionUtil_jm_getInstance_0()
    this%f_touchMotionGestureFactory => TouchMotionGestureFactory_jm_getInstance_0()
    this%f_PRESSED => this%f_touchMotionGestureFactory%f_PRESSED
    this%f_RELEASED => this%f_touchMotionGestureFactory%f_RELEASED
    
    
    this%f_selectedRtsLayer => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
    jtemp13 => PointFactory_jm_getInstance_0()
    this%f_startPoint => jtemp13%f_ZERO_ZERO
    jtemp14 => PointFactory_jm_getInstance_0()
    this%f_endPoint => jtemp14%f_ZERO_ZERO
    this%f_POSSIBLE = 'Possible: '
    this%f_AT = 'At: '
    this%f_METHOD = 'makeSelection'
    this%f_ADDING = 'Adding: '
    jtemp15 => CommonSeps_jm_getInstance_0()
    this%f_SPACE = jtemp15%f_SPACE
    this%f_multiSelectPaintable => MultiSelectPaintable_jnew_0()
        continue ! super()
        this%f_touchButtonsBuilderFactory => j_touchButtonsBuilderFactory
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp1 => RTSGameStrings_jm_getInstance_0()
        jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp3 => BooleanFactory_jm_getInstance_0()
        this%f_notYoursGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp1%f_NOT_YOURS, jtemp2%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp3%f_FALSE)
        jtemp4 => BasicMotionGesturesHandler_jm_getInstance_0()
        call jtemp4%jm_addListenerInterface_1(this)
  end function

  recursive subroutine HumanRTSPlayerGameInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(HumanRTSPlayerGameInput), target :: this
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
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        call this%f_notYoursGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive function HumanRTSPlayerGameInput_jm_processDraggingMotionInput_1(this, j_layerManager) result(jresult)
    class(HumanRTSPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    logical :: jresult
    class(MotionGestureEvent), pointer :: j_motionGestureEvent
    class(MotionGestureInput), pointer :: j_motionGestureInput
    class(RTSFormInput), pointer :: j_rtsFormInput
    class(GPoint), pointer :: j_point
    class(RTSFormInput), pointer :: j_previousRtsFormInput
    class(BasicArrayList), pointer :: jtemp5
    class(BasicArrayList), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(RTSPlayerLayerInterface), pointer :: jtemp8
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp9
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(RTSPlayerLayerInterface), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => this%jm_getMotionGestureInputList_0()
        jtemp5 => this%jm_getMotionGestureInputList_0()
        j_motionGestureEvent => MotionGestureEvent_jcast(jtemp5%jm_get_1((jtemp6%jm_size_0() - 1)))
        j_motionGestureInput => j_motionGestureEvent%jm_getMotionGesture_0()
        j_rtsFormInput => this%jm_getSelectedRtsFormInput_0()
        if (JR_same(j_motionGestureInput, this%f_PRESSED)) then
            j_point => j_motionGestureEvent%jm_getCurrentPoint_0()
            jtemp12 => this%jm_getRtsPlayerLayerInterface_0()
            jtemp11 => jtemp12%jm_getCurrentScrollSelectionForm_0()
            if (jtemp11%jm_isInForm_1(j_point)) then
                this%f_isDragging = j_rtsFormInput%jm_processSticky_4(this%jm_getSelectedRtsLayer_0(), this%jm_getRtsPlayerLayerInterface_0(), j_layerManager, j_point)
            end if
        else if (JR_same(j_motionGestureInput, this%f_RELEASED)) then
            j_point => j_motionGestureEvent%jm_getCurrentPoint_0()
            jtemp8 => this%jm_getRtsPlayerLayerInterface_0()
            jtemp7 => jtemp8%jm_getCurrentScrollSelectionForm_0()
            if (jtemp7%jm_isInForm_1(j_point)) then
                call j_rtsFormInput%jm_processAtPoint_4(this%jm_getSelectedRtsLayer_0(), this%jm_getRtsPlayerLayerInterface_0(), j_layerManager, j_point)
            else if (j_rtsFormInput%jm_isStickyItemSelected_0()) then
                j_previousRtsFormInput => j_rtsFormInput
                call this%jm_select_1(j_motionGestureEvent)
                jtemp9 => this%jm_getSelectedBuildingPlayerGameInput_0()
                call jtemp9%jm_selectAllPreselected_0()
                call j_previousRtsFormInput%jm_processAtPoint_4(this%jm_getSelectedRtsLayer_0(), this%jm_getRtsPlayerLayerInterface_0(), j_layerManager, j_point)
                jtemp10 => this%jm_getSelectedBuildingPlayerGameInput_0()
                call jtemp10%jm_deselectAllPreselected_0()
            else
                call this%jm_select_1(j_motionGestureEvent)
            end if
            call j_rtsFormInput%jm_setStickyItemSelected_1(.false.)
            call j_rtsFormInput%jm_setSelectedStickyItem_1(ABCustomItem_jm_getNullInstance_0())
            call j_rtsFormInput%jm_setSelectedStickyItemIndex_1((-1))
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine HumanRTSPlayerGameInput_jm_makeSelection_0(this)
    class(HumanRTSPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: j_rtsLayerList
    integer(4) :: j_rectX1
    integer(4) :: j_rectY1
    integer(4) :: j_rectX2
    integer(4) :: j_rectY2
    class(StringMaker), pointer :: j_stringBuffer
    class(RTSLayer), pointer :: j_rtsLayer
    class(ViewPositionBase), pointer :: j_viewPosition
    integer(4) :: j_index
    class(CollidableDestroyableDamageableLayer), pointer :: j_gameLayer
    class(RTSLayer), pointer :: j_lastRTSLayer
    class(PlayerOwnedRTSLayers), pointer :: jtemp16
    class(RTSPlayerLayerInterface), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp21
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => this%jm_getRtsPlayerLayerInterface_0()
        jtemp16 => jtemp17%jm_getPlayerOwnedRTSLayers_0()
        j_rtsLayerList => jtemp16%f_rtsLayerList
        j_rectX1 = this%f_startPoint%jm_getX_0()
        j_rectY1 = this%f_startPoint%jm_getY_0()
        j_rectX2 = this%f_endPoint%jm_getX_0()
        j_rectY2 = this%f_endPoint%jm_getY_0()
        if ((j_rectX1 > j_rectX2)) then
            j_rectX2 = j_rectX1
            j_rectX1 = this%f_endPoint%jm_getX_0()
        end if
        if ((j_rectY1 > j_rectY2)) then
            j_rectY2 = j_rectY1
            j_rectY1 = this%f_endPoint%jm_getY_0()
        end if
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_AT)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_rectX1)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_rectY1)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_rectX2)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_rectY2)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD)
        continue
        j_index = (j_rtsLayerList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(j_rtsLayerList%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            j_viewPosition => j_rtsLayer%jm_getViewPosition_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_POSSIBLE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_rtsLayer%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_AT)
            jdiscardRef => j_stringBuffer%jm_appendint_1(((j_viewPosition%jm_getX_0() + j_rtsLayer%jm_getHalfWidth_0())))
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_appendint_1(((j_viewPosition%jm_getY_0() + j_rtsLayer%jm_getHalfHeight_0())))
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD)
            if (this%f_rectangleCollisionUtil%jm_isInside_6(j_rectX1, j_rectY1, j_rectX2, j_rectY2, (j_viewPosition%jm_getX_0() + j_rtsLayer%jm_getHalfWidth_0()), (j_viewPosition%jm_getY_0() + j_rtsLayer%jm_getHalfHeight_0()))) then
                jtemp20 => StringMaker_jnew_0()
                jtemp19 => jtemp20%jm_append_1(this%f_ADDING)
                jtemp18 => jtemp19%jm_append_1(j_rtsLayer%jm_getName_0())
                call this%f_logUtil%jm_putF_3(jtemp18%jm_toString_0(), this, this%f_METHOD)
                call j_rtsLayer%jm_select_0()
                jtemp21 => this%jm_getSelectedBuildingPlayerGameInput_0()
                call jtemp21%jm_addSelectedRTSLayer_1(j_rtsLayer)
            end if
            j_index = j_index - 1
        end do
        jtemp22 => this%jm_getSelectedBuildingPlayerGameInput_0()
        j_gameLayer => jtemp22%jm_getLastSelectedRtsLayer_0()
        if ((.not. JR_same(j_gameLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))) then
            j_lastRTSLayer => RTSLayer_jcast(j_gameLayer)
            if ((j_lastRTSLayer%jm_getScrollSelectionForm_0() /= ScrollSelectionForm_jm_getNullScrollSelectionForm_0())) then
                call this%jm_updateForm_2(j_lastRTSLayer%jm_getScrollSelectionForm_0(), j_lastRTSLayer%jm_getRTSFormInput_0())
                call this%jm_setSelectedRtsLayer_1(j_lastRTSLayer)
            end if
        end if
        call this%jm_updatePaintable_0()
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_processSelectionBoxMotionInput_1(this, j_layerManager)
    class(HumanRTSPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(MotionGestureEvent), pointer :: j_motionGestureEvent
    class(MotionGestureInput), pointer :: j_motionGestureInput
    class(GPoint), pointer :: j_point
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp23
    class(PointFactory), pointer :: jtemp24
    class(PointFactory), pointer :: jtemp25
    class(BasicArrayList), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp26 => this%jm_getMotionGestureInputList_0()
        j_index = (jtemp26%jm_size_0() - 1)
        do while ((j_index >= 0))
            jtemp23 => this%jm_getMotionGestureInputList_0()
            j_motionGestureEvent => MotionGestureEvent_jcast(jtemp23%jm_get_1(j_index))
            j_motionGestureInput => j_motionGestureEvent%jm_getMotionGesture_0()
            j_point => j_motionGestureEvent%jm_getCurrentPoint_0()
            if (JR_same(j_motionGestureInput, this%f_touchMotionGestureFactory%f_PRESSED)) then
                this%f_startPoint => j_point
                this%f_endPoint => j_point
            else if (JR_same(j_motionGestureInput, this%f_touchMotionGestureFactory%f_RELEASED)) then
                this%f_endPoint => j_point
                call this%jm_makeSelection_0()
                jtemp24 => PointFactory_jm_getInstance_0()
                this%f_startPoint => jtemp24%f_ZERO_ZERO
                jtemp25 => PointFactory_jm_getInstance_0()
                this%f_endPoint => jtemp25%f_ZERO_ZERO
            else
                this%f_endPoint => j_point
            end if
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_processMotionInput_1(this, j_layerManager)
    class(HumanRTSPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    logical :: j_endDrag
    class(BasicArrayList), pointer :: jtemp27
    class(BasicArrayList), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp27 => this%jm_getMotionGestureInputList_0()
        if ((jtemp27%jm_size_0() > 0)) then
            j_endDrag = this%jm_processDraggingMotionInput_1(j_layerManager)
            if ((.not. this%f_isDragging)) then
                call this%jm_processSelectionBoxMotionInput_1(j_layerManager)
            end if
            if (j_endDrag) then
                this%f_isDragging = .false.
            end if
        end if
        jtemp28 => this%jm_getMotionGestureInputList_0()
        call jtemp28%jm_clear_0()
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_setSelectedRtsFormInput_1(this, j_selectedRtsFormInput)
    class(HumanRTSPlayerGameInput), target :: this
    class(RTSFormInput), target, optional :: j_selectedRtsFormInput
    class(LogUtil), pointer :: j_logUtil
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(CommonLabels), pointer :: jtemp32
    class(StringUtil), pointer :: jtemp33
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        jtemp32 => CommonLabels_jm_getInstance_0()
        jtemp33 => StringUtil_jm_getInstance_0()
        jtemp31 => StringMaker_jnew_0()
        jtemp30 => jtemp31%jm_append_1(jtemp32%f_START)
        jtemp29 => jtemp30%jm_append_1(jtemp33%jm_toString_1(j_selectedRtsFormInput))
        call this%f_logUtil%jm_putF_3(jtemp29%jm_toString_0(), this, 'setSelectedRtsFormInput')
        call this%RTSPlayerGameInput%jm_setSelectedRtsFormInput_1(j_selectedRtsFormInput)
        call this%jm_setSelectedRtsLayer_1(CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_updateFormForLayer_1(this, j_rtsLayer)
    class(HumanRTSPlayerGameInput), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    class(RTSPlayerLayerInterface), pointer :: jtemp34
    class(RTSPlayerLayerInterface), pointer :: jtemp35
    class(RTSPlayerLayerInterface), pointer :: jtemp36
    class(RTSPlayerLayerInterface), pointer :: jtemp37
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp38
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp39
    logical :: jsc_N103439
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_scrollSelectionForm => j_rtsLayer%jm_getScrollSelectionForm_0()
        jsc_N103439 = (.not. JR_same(j_scrollSelectionForm, ScrollSelectionForm_jm_getNullScrollSelectionForm_0()))
        if (jsc_N103439) then
            jtemp34 => this%jm_getRtsPlayerLayerInterface_0()
            associate (jstaticref2 => jtemp34%jm_getGroupInterface_0())
            associate (jstaticref3 => j_rtsLayer%jm_getGroupInterface_0())
            jsc_N103439 = (jstaticref2((0) + 1) == jstaticref3((0) + 1))
            end associate
            end associate
        end if
        if (jsc_N103439) then
            call this%jm_updateForm_2(j_scrollSelectionForm, j_rtsLayer%jm_getRTSFormInput_0())
            jtemp39 => this%jm_getSelectedBuildingPlayerGameInput_0()
            call jtemp39%jm_setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
            call this%jm_setSelectedRtsLayer_1(j_rtsLayer)
        else
            jtemp36 => this%jm_getRtsPlayerLayerInterface_0()
            jtemp35 => this%jm_getRtsPlayerLayerInterface_0()
            call jtemp35%jm_setCurrentScrollSelectionForm_1(jtemp36%jm_getBuildingScrollSelectionForm_0())
            jtemp37 => this%jm_getRtsPlayerLayerInterface_0()
            call this%jm_setSelectedRtsFormInput_1(jtemp37%jm_getRTSFormInput_0())
            jtemp38 => this%jm_getSelectedBuildingPlayerGameInput_0()
            call jtemp38%jm_setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        end if
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_updateForm_2(this, j_scrollSelectionForm, j_rtfFormInput)
    class(HumanRTSPlayerGameInput), target :: this
    class(ScrollSelectionForm), target, optional :: j_scrollSelectionForm
    class(RTSFormInput), target, optional :: j_rtfFormInput
    class(RTSPlayerLayerInterface), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp40 => this%jm_getRtsPlayerLayerInterface_0()
        call jtemp40%jm_setCurrentScrollSelectionForm_1(j_scrollSelectionForm)
        call this%jm_setSelectedRtsFormInput_1(j_rtfFormInput)
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_setSelectedRTSLayer_2(this, j_rtsLayer, j_geographicMapCellPosition)
    class(HumanRTSPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(AllBinaryGameCanvas), pointer :: j_gameCanvas
    class(EndLevelNoBuildingSelectedTouchButtonsBuilder), pointer :: j_endLevelNoBuildingSelectedTouchButtonsBuilder
    class(RTSLayer), pointer :: j_rtsLayer_jv
    class(EndLevelTouchButtonsBuilder), pointer :: j_endLevelTouchButtonsBuilder
    class(RTSPlayerLayerInterface), pointer :: jtemp41
    class(RTSPlayerLayerInterface), pointer :: jtemp42
    class(GameNotificationEventHandler), pointer :: jtemp43
    class(RTSPlayerLayerInterface), pointer :: jtemp44
    class(RTSPlayerLayerInterface), pointer :: jtemp45
    class(RTSPlayerLayerInterface), pointer :: jtemp46
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp47
    class(RTSPlayerLayerInterface), pointer :: jtemp48
    class(RTSFormInput), pointer :: jtemp49
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp50
    logical :: jsc_N103985
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N103985 = (.not. JR_same(j_rtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))
        if (jsc_N103985) then
            jtemp41 => this%jm_getRtsPlayerLayerInterface_0()
            associate (jstaticref4 => jtemp41%jm_getGroupInterface_0())
            associate (jstaticref5 => j_rtsLayer%jm_getGroupInterface_0())
            jsc_N103985 = (jstaticref4((0) + 1) /= jstaticref5((0) + 1))
            end associate
            end associate
        end if
        if (jsc_N103985) then
            jtemp42 => this%jm_getRtsPlayerLayerInterface_0()
            call jtemp42%jm_add_1(ErrorSound_jm_getInstance_0())
            jtemp43 => GameNotificationEventHandler_jm_getInstance_0()
            call jtemp43%jm_fireEvent_1(this%f_notYoursGameNotificationEvent)
            return
        end if
        j_gameCanvas => this%jm_getGameCanvas_0()
        if ((.not. JR_same(j_rtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))) then
            jtemp48 => this%jm_getRtsPlayerLayerInterface_0()
            call jtemp48%jm_add_1(SelectBuildingSound_jm_getInstance_0())
            j_rtsLayer_jv => RTSLayer_jcast(j_rtsLayer)
            call j_rtsLayer_jv%jm_select_0()
            call this%jm_updateFormForLayer_1(j_rtsLayer_jv)
            if ((j_gameCanvas%jm_getGameState_0() == this%f_gameStateFactory%f_PLAYING_GAME_STATE)) then
                if (j_rtsLayer_jv%jm_isSelfUpgradeable_0()) then
                    call j_gameCanvas%jm_updateCurrentTouchInputFactory_1(RTSTouchButtonsBuilder_jnew_0())
                else
                    call j_gameCanvas%jm_updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder_jnew_0())
                end if
            else
                j_endLevelTouchButtonsBuilder => EndLevelTouchButtonsBuilder_jnew_0()
                if (associated(this%f_touchButtonsBuilderFactory)) then
                    call j_endLevelTouchButtonsBuilder%jm_add_1(this%f_touchButtonsBuilderFactory%jm_getInstance_0())
                end if
                call j_gameCanvas%jm_updateCurrentTouchInputFactory_1(j_endLevelTouchButtonsBuilder)
            end if
        else
            call this%f_logUtil%jm_putF_3('Set Player Default Form', this, 'setSelectedRTSLayer')
            jtemp45 => this%jm_getRtsPlayerLayerInterface_0()
            jtemp44 => this%jm_getRtsPlayerLayerInterface_0()
            call jtemp44%jm_setCurrentScrollSelectionForm_1(jtemp45%jm_getBuildingScrollSelectionForm_0())
            jtemp46 => this%jm_getRtsPlayerLayerInterface_0()
            call this%jm_setSelectedRtsFormInput_1(jtemp46%jm_getRTSFormInput_0())
            jtemp47 => this%jm_getSelectedBuildingPlayerGameInput_0()
            call jtemp47%jm_setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
            if ((j_gameCanvas%jm_getGameState_0() == this%f_gameStateFactory%f_PLAYING_GAME_STATE)) then
                call j_gameCanvas%jm_updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder_jnew_0())
            else
                j_endLevelNoBuildingSelectedTouchButtonsBuilder => EndLevelNoBuildingSelectedTouchButtonsBuilder_jnew_0()
                if (associated(this%f_touchButtonsBuilderFactory)) then
                    call j_endLevelNoBuildingSelectedTouchButtonsBuilder%jm_add_1(this%f_touchButtonsBuilderFactory%jm_getInstance_0())
                end if
                call j_gameCanvas%jm_updateCurrentTouchInputFactory_1(j_endLevelNoBuildingSelectedTouchButtonsBuilder)
            end if
        end if
        jtemp49 => this%jm_getSelectedRtsFormInput_0()
        call jtemp49%jm_setSelectedGeographicCellPosition_1(j_geographicMapCellPosition)
        jtemp50 => this%jm_getSelectedBuildingPlayerGameInput_0()
        call jtemp50%jm_setSelectedRTSLayer_1(j_rtsLayer)
        call this%jm_updatePaintable_0()
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_updatePaintable_0(this)
    class(HumanRTSPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: j_list
    class(RTSLayer), pointer :: j_rtsLayer
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(SelectedRTSLayersPlayerGameInput), pointer :: jtemp51
    class(RTSLayerInfoPaintable), pointer :: jtemp52
    class(RTSLayerInfoPaintable), pointer :: jtemp53
    class(RTSLayerInfoPaintable), pointer :: jtemp54
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp51 => this%jm_getSelectedBuildingPlayerGameInput_0()
        j_list => jtemp51%jm_getSelectedBasicArrayList_0()
        if ((j_list%jm_size_0() > 1)) then
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%jm_getGameCanvas_0())
            associate (jstaticref6 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref6((0) + 1)
            end associate
            call this%f_multiSelectPaintable%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
            call this%f_multiSelectPaintable%jm_update_1(j_list)
            jtemp54 => this%jm_getRTSLayerInfoPaintable_0()
            call jtemp54%jm_updateRTSLayerInfoSelection_1(this%f_multiSelectPaintable)
        else if ((j_list%jm_size_0() == 1)) then
            j_rtsLayer => RTSLayer_jcast(j_list%jm_get_1(0))
            jtemp53 => this%jm_getRTSLayerInfoPaintable_0()
            call jtemp53%jm_updateRTSLayerInfoSelection_1(j_rtsLayer%jm_createHudPaintable_0())
        else
            jtemp52 => this%jm_getRTSLayerInfoPaintable_0()
            call jtemp52%jm_updateRTSLayerInfoInit_1(NullInitUpdatePaintable_jm_getInstance_0())
        end if
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_paint_1(this, j_graphics)
    class(HumanRTSPlayerGameInput), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4) :: j_rectX1
    integer(4) :: j_rectY1
    integer(4) :: j_rectX2
    integer(4) :: j_rectY2
    class(PointFactory), pointer :: jtemp55
    class(PointFactory), pointer :: jtemp56
    class(BasicColorFactory), pointer :: jtemp57
    logical :: jsc_N105924
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSPlayerGameInput%jm_paint_1(j_graphics)
        jtemp55 => PointFactory_jm_getInstance_0()
        jsc_N105924 = (.not. JR_same(this%f_startPoint, jtemp55%f_ZERO_ZERO))
        if (jsc_N105924) then
            jtemp56 => PointFactory_jm_getInstance_0()
            jsc_N105924 = (.not. JR_same(this%f_endPoint, jtemp56%f_ZERO_ZERO))
        end if
        if (jsc_N105924) then
            jtemp57 => BasicColorFactory_jm_getInstance_0()
            call j_graphics%jm_setColor_1(jtemp57%f_RED%jm_intValue_0())
            j_rectX1 = this%f_startPoint%jm_getX_0()
            j_rectY1 = this%f_startPoint%jm_getY_0()
            j_rectX2 = this%f_endPoint%jm_getX_0()
            j_rectY2 = this%f_endPoint%jm_getY_0()
            if ((j_rectX1 > j_rectX2)) then
                j_rectX2 = j_rectX1
                j_rectX1 = this%f_endPoint%jm_getX_0()
            end if
            if ((j_rectY1 > j_rectY2)) then
                j_rectY2 = j_rectY1
                j_rectY1 = this%f_endPoint%jm_getY_0()
            end if
            call j_graphics%jm_drawRect_4(j_rectX1, j_rectY1, (j_rectX2 - j_rectX1), (j_rectY2 - j_rectY1))
        end if
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_onMotionGestureEvent_1(this, j_motionGestureEvent)
    class(HumanRTSPlayerGameInput), target :: this
    class(MotionGestureEvent), target, optional :: j_motionGestureEvent
    class(BasicArrayList), pointer :: jtemp58
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp58 => this%jm_getMotionGestureInputList_0()
        jdiscardBoolean = jtemp58%jm_add_1(j_motionGestureEvent)
  end subroutine

  recursive subroutine HumanRTSPlayerGameInput_jm_onScrolledMotionGestureEvent_1(this, j_motionGestureEvent)
    class(HumanRTSPlayerGameInput), target :: this
    class(MotionGestureEvent), target, optional :: j_motionGestureEvent
    continue
  end subroutine

  recursive function HumanRTSPlayerGameInput_jm_getSelectedRtsLayer_0(this) result(jresult)
    class(HumanRTSPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        jresult => this%f_selectedRtsLayer
        return
  end function

  recursive subroutine HumanRTSPlayerGameInput_jm_setSelectedRtsLayer_1(this, j_selectedRtsLayer)
    class(HumanRTSPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_selectedRtsLayer
        this%f_selectedRtsLayer => j_selectedRtsLayer
  end subroutine
end module HumanRTSPlayerGameInput_m

