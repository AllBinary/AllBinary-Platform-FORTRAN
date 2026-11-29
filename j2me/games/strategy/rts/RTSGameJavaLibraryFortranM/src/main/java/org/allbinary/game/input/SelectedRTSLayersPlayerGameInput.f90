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
module SelectedRTSLayersPlayerGameInput_m
  use JR_m
  use Canvas_m
  use RTSGameStrings_m
  use RTSLayer_m
  use RTSLayerInfoPaintable_m
  use RTSPlayerLayerInterface_m
  use Capital_m
  use DowngradeSound_m
  use UpgradeSound_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use StringMaker_m
  use BooleanFactory_m
  use Features_m
  use InputFeatureFactory_m
  use GameKeyEvent_m
  use AllBinaryGameLayerManager_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use CollidableDestroyableDamageableLayer_m
  use BasicColorFactory_m
  use AllBinaryLayerManager_m
  use Visitor_m
  use SmallIntegerSingletonFactory_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  use PlayerGameInput_m
  use GameInputProcessor_m
  use InputFactory_m
  use SelectRTSLayerVisitorFactoryInterface_m
  use RTSPlayerGameInput_m
  use SelectedRTSLayersPlayerUpgradeGameInputProcessor_m
  use SelectedRTSLayersPlayerDowngradeGameInputProcessor_m
  use GameInputProcessorUtil_m
  implicit none

  type, extends(PlayerGameInput) :: SelectedRTSLayersPlayerGameInput
    type(JRef), allocatable :: f_inputProcessorArray(:)
    class(BasicArrayList), pointer :: f_list => null()
    logical :: f_isSingleKeyProcessing = .false.
    class(BasicArrayList), pointer :: f_selectedRTSLayersList => null()
    class(BasicArrayList), pointer :: f_preSelectedRTSLayersList => null()
    class(BasicArrayList), pointer :: f_paintSelectedRTSLayersList => null()
    class(RTSPlayerLayerInterface), pointer :: f_rtsPlayerLayerInterface => null()
    class(Visitor), pointer :: f_selectRTSLayerVisitorInterface => null()
    class(GameNotificationEvent), pointer :: f_upgradeGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_noMoneyGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_downgradeGameNotificationEvent => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => SelectedRTSLayersPlayerGameInput_jm_setAllBinaryGameLa_4389fedc
    procedure :: jm_isSelected_1 => SelectedRTSLayersPlayerGameInput_jm_isSelected_1
    procedure :: jm_upgrade_0 => SelectedRTSLayersPlayerGameInput_jm_upgrade_0
    procedure :: jm_downgrade_0 => SelectedRTSLayersPlayerGameInput_jm_downgrade_0
    procedure :: jm_initInputProcessors_0 => SelectedRTSLayersPlayerGameInput_jm_initInputProcessors_0
    procedure :: jm_processInputKey_1 => SelectedRTSLayersPlayerGameInput_jm_processInputKey_1
    procedure :: jm_processInput_1 => SelectedRTSLayersPlayerGameInput_jm_processInput_1
    procedure :: jm_getSelectedBasicArrayList_0 => SelectedRTSLayersPlayerGameInput_jm_getSelectedBasicArrayList_0
    procedure :: jm_addSelectedRTSLayer_1 => SelectedRTSLayersPlayerGameInput_jm_addSelectedRTSLayer_1
    procedure :: jm_setSelectedRTSLayer_1 => SelectedRTSLayersPlayerGameInput_jm_setSelectedRTSLayer_1
    procedure :: jm_getLastSelectedRtsLayer_0 => SelectedRTSLayersPlayerGameInput_jm_getLastSelectedRtsLayer_0
    procedure :: jm_selectAllPreselected_0 => SelectedRTSLayersPlayerGameInput_jm_selectAllPreselected_0
    procedure :: jm_deselectAllPreselected_0 => SelectedRTSLayersPlayerGameInput_jm_deselectAllPreselected_0
    procedure :: jm_deselectAll_0 => SelectedRTSLayersPlayerGameInput_jm_deselectAll_0
    procedure :: jm_isAnyRTSLayerSelected_0 => SelectedRTSLayersPlayerGameInput_jm_isAnyRTSLayerSelected_0
    procedure :: jm_getPaintSelectedRTSLayersList_0 => SelectedRTSLayersPlayerGameInput_jm_getPaintSelectedRT_000b1fc3
    procedure :: jm_getPreSelectedRTSLayersList_0 => SelectedRTSLayersPlayerGameInput_jm_getPreSelectedRTSL_96bff65e
  end type


contains

  function SelectedRTSLayersPlayerGameInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectedRTSLayersPlayerGameInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectedRTSLayersPlayerGameInput)
      jresult => object
    end select
  end function

  recursive function SelectedRTSLayersPlayerGameInput_jnew_5(j_towerInfoPaintable, j_rtsPlayerLayerInterface, j_list, j_playerInputId, j_selectRTSLayerVisitorFactoryInterface) result(this)
    class(RTSLayerInfoPaintable), target, optional :: j_towerInfoPaintable
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(BasicArrayList), target, optional :: j_list
    integer(4), value :: j_playerInputId
    class(SelectRTSLayerVisitorFactoryInterface), target, optional :: j_selectRTSLayerVisitorFactoryInterface
    class(SelectedRTSLayersPlayerGameInput), pointer :: this
    class(SmallIntegerSingletonFactory), pointer :: j_smallIntegerSingletonFactory
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(RTSGameStrings), pointer :: jtemp7
    class(BooleanFactory), pointer :: jtemp8
    class(RTSGameStrings), pointer :: jtemp9
    class(BooleanFactory), pointer :: jtemp10
    class(RTSGameStrings), pointer :: jtemp11
    class(BooleanFactory), pointer :: jtemp12
    class(InputFactory), pointer :: jtemp1
    class(Features), pointer :: jtemp2
    class(InputFeatureFactory), pointer :: jtemp3
    class(Features), pointer :: jtemp4
    class(InputFeatureFactory), pointer :: jtemp5
    class(BasicArrayListUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SelectedRTSLayersPlayerGameInput'
    jtemp1 => InputFactory_jm_getInstance_0()
    this%f_inputProcessorArray = JR_newRefArray(jtemp1%f_MAX)
    
    jtemp3 => InputFeatureFactory_jm_getInstance_0()
    jtemp5 => InputFeatureFactory_jm_getInstance_0()
    jtemp2 => Features_jm_getInstance_0()
    jtemp4 => Features_jm_getInstance_0()
    this%f_isSingleKeyProcessing = (jtemp2%jm_isFeature_1(jtemp3%f_SINGLE_KEY_REPEAT_PRESS) .or. jtemp4%jm_isFeature_1(jtemp5%f_SINGLE_KEY_PRESS))
    this%f_selectedRTSLayersList => BasicArrayListD_jnew_0()
    this%f_preSelectedRTSLayersList => BasicArrayListD_jnew_0()
    jtemp6 => BasicArrayListUtil_jm_getInstance_0()
    this%f_paintSelectedRTSLayersList => jtemp6%jm_getImmutableInstance_0()
    
    
    
    
    
        continue ! super()
        call this%jm_initInputProcessors_0()
        this%f_rtsPlayerLayerInterface => j_rtsPlayerLayerInterface
        this%f_list => j_list
        this%f_selectRTSLayerVisitorInterface => j_selectRTSLayerVisitorFactoryInterface%jm_create_1(this)
        j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp7 => RTSGameStrings_jm_getInstance_0()
        jtemp8 => BooleanFactory_jm_getInstance_0()
        this%f_upgradeGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp7%f_UPGRADE, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp8%f_FALSE)
        jtemp9 => RTSGameStrings_jm_getInstance_0()
        jtemp10 => BooleanFactory_jm_getInstance_0()
        this%f_noMoneyGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp9%f_NO_MONEY, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp10%f_FALSE)
        jtemp11 => RTSGameStrings_jm_getInstance_0()
        jtemp12 => BooleanFactory_jm_getInstance_0()
        this%f_downgradeGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp11%f_DOWNGRADE, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_PINK, jtemp12%f_FALSE)
  end function

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_setAllBinaryGameLa_4389fedc(this, j_allBinaryGameLayerManager)
    class(SelectedRTSLayersPlayerGameInput), target :: this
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
        call this%f_upgradeGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_noMoneyGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_downgradeGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive function SelectedRTSLayersPlayerGameInput_jm_isSelected_1(this, j_rtsLayer) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    logical :: jresult
        if (this%f_selectedRTSLayersList%jm_contains_1(j_rtsLayer)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_upgrade_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    logical :: j_anyChanged
    class(RTSLayer), pointer :: j_rtsLayer
    class(Capital), pointer :: j_capital
    integer(4) :: j_upgradeCost
    integer(4) :: j_index
    class(RTSPlayerGameInput), pointer :: j_rtsPlayerGameInput
    class(GameNotificationEventHandler), pointer :: jtemp13
    class(GameNotificationEventHandler), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anyChanged = .false.
        j_index = (this%f_selectedRTSLayersList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(this%f_selectedRTSLayersList%jm_get_1(j_index))
            if (j_rtsLayer%jm_isUpgradeable_0()) then
                j_capital => this%f_rtsPlayerLayerInterface%jm_getCapital_0()
                j_upgradeCost = j_rtsLayer%jm_getUpgradeCost_0()
                if ((j_upgradeCost <= j_capital%jm_getTotalMoney_0())) then
                    j_anyChanged = .true.
                    call this%f_rtsPlayerLayerInterface%jm_add_1(UpgradeSound_jm_getInstance_0())
                    call j_rtsLayer%jm_upgrade_0()
                    call j_capital%jm_removeMoney_1(j_upgradeCost)
                    if ((.not. this%f_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                        jtemp14 => GameNotificationEventHandler_jm_getInstance_0()
                        call jtemp14%jm_fireEvent_1(this%f_upgradeGameNotificationEvent)
                    end if
                else
                    call this%f_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                    if ((.not. this%f_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                        jtemp13 => GameNotificationEventHandler_jm_getInstance_0()
                        call jtemp13%jm_fireEvent_1(this%f_noMoneyGameNotificationEvent)
                    end if
                end if
            end if
            j_index = j_index - 1
        end do
        if (j_anyChanged) then
            j_rtsPlayerGameInput => RTSPlayerGameInput_jcast(this%f_rtsPlayerLayerInterface%jm_getPlayerGameInput_0())
            call j_rtsPlayerGameInput%jm_updatePaintable_0()
        end if
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_downgrade_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    logical :: j_anyChanged
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_downgradeCost
    class(Capital), pointer :: j_capital
    integer(4) :: j_index
    class(RTSPlayerGameInput), pointer :: j_rtsPlayerGameInput
    class(GameNotificationEventHandler), pointer :: jtemp15
    integer(4) :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anyChanged = .false.
        j_index = this%f_selectedRTSLayersList%jm_size_0()
        do
            j_index = j_index - 1
        jtemp16 = j_index
            if (.not. ((jtemp16 >= 0))) exit
            j_rtsLayer => RTSLayer_jcast(this%f_selectedRTSLayersList%jm_get_1(j_index))
            if (j_rtsLayer%jm_isDowngradeable_0()) then
                j_anyChanged = .true.
                call this%f_rtsPlayerLayerInterface%jm_add_1(DowngradeSound_jm_getInstance_0())
                j_downgradeCost = j_rtsLayer%jm_getDowngradeCost_0()
                call j_rtsLayer%jm_downgrade_0()
                j_capital => this%f_rtsPlayerLayerInterface%jm_getCapital_0()
                call j_capital%jm_addMoney_1(j_downgradeCost)
                if ((.not. this%f_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp15 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp15%jm_fireEvent_1(this%f_downgradeGameNotificationEvent)
                end if
            end if
        end do
        if (j_anyChanged) then
            j_rtsPlayerGameInput => RTSPlayerGameInput_jcast(this%f_rtsPlayerLayerInterface%jm_getPlayerGameInput_0())
            call j_rtsPlayerGameInput%jm_updatePaintable_0()
        end if
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_initInputProcessors_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM1()) + 1)%v => SelectedRTSLayersPlayerUpgradeGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM3()) + 1)%v => SelectedRTSLayersPlayerDowngradeGameInputProcessor_jnew_1(this)
        call GameInputProcessorUtil_jm_init_1(this%f_inputProcessorArray)
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_processInputKey_1(this, j_key)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    integer(4), value :: j_key
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (associated(this%f_selectedRTSLayersList)) then
            associate (jstaticref2 => GameInputProcessor_jcast(this%f_inputProcessorArray((j_key) + 1)%v))
            call jstaticref2%jm_processEvent_2(AllBinaryGameLayerManager_jm_getNullInstance_0(), GameKeyEvent_jstatic_NONE())
            end associate
        end if
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_processInput_1(this, j_layerManager)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    integer(4) :: j_size
    integer(4) :: j_key
    class(GameKeyEvent), pointer :: j_gameKeyEvent
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_size = this%f_list%jm_size_0()
            j_key = 0
            j_index = 0
            do while ((j_index < j_size))
                j_gameKeyEvent => GameKeyEvent_jcast(this%f_list%jm_get_1(j_index))
                j_key = j_gameKeyEvent%jm_getKey_0()
                call this%jm_processInputKey_1(j_key)
                j_index = j_index + 1
            end do
            if (this%f_isSingleKeyProcessing) then
                call this%jm_clear_0()
            else
                call this%jm_update_0()
            end if
  end subroutine

  recursive function SelectedRTSLayersPlayerGameInput_jm_getSelectedBasicArrayList_0(this) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_selectedRTSLayersList
        return
  end function

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_addSelectedRTSLayer_1(this, j_selectedLayer)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(RTSLayer), target, optional :: j_selectedLayer
    class(BasicArrayListUtil), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => BasicArrayListUtil_jm_getInstance_0()
        this%f_paintSelectedRTSLayersList => jtemp17%jm_getImmutableInstance_0()
        if (JR_same(j_selectedLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
            call this%jm_deselectAll_0()
            call this%f_selectedRTSLayersList%jm_clear_0()
        else
            if ((.not. this%f_selectedRTSLayersList%jm_contains_1(j_selectedLayer))) then
                jdiscardBoolean = this%f_selectedRTSLayersList%jm_add_1(j_selectedLayer)
            end if
        end if
        this%f_paintSelectedRTSLayersList => this%f_selectedRTSLayersList
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_setSelectedRTSLayer_1(this, j_selectedLayer)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_selectedLayer
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_tempList
    class(BasicArrayListUtil), pointer :: jtemp18
    class(BasicArrayList), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Selected Layer: ')
        if (present(j_selectedLayer)) then
            jdiscardRef => j_stringBuffer%jm_append_1(j_selectedLayer%jm_getName_0())
        end if
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'setSelectedRTSLayer')
        jtemp18 => BasicArrayListUtil_jm_getInstance_0()
        this%f_paintSelectedRTSLayersList => jtemp18%jm_getImmutableInstance_0()
        jdiscardRef => this%f_selectRTSLayerVisitorInterface%jm_visit_1(j_selectedLayer)
        call this%jm_deselectAll_0()
        if ((this%f_selectedRTSLayersList%jm_size_0() > 0)) then
            jtemp19 => this%jm_getPreSelectedRTSLayersList_0()
            call jtemp19%jm_clear_0()
            j_tempList => this%jm_getPreSelectedRTSLayersList_0()
            this%f_preSelectedRTSLayersList => this%f_selectedRTSLayersList
            this%f_selectedRTSLayersList => j_tempList
            jtemp22 => StringMaker_jnew_0()
            jtemp21 => jtemp22%jm_append_1('Preselected: ')
            jtemp20 => jtemp21%jm_append_1(this%f_preSelectedRTSLayersList%jm_toString_0())
            call this%f_logUtil%jm_putF_3(jtemp20%jm_toString_0(), this, 'setSelectedRTSLayer')
        end if
        if ((.not. JR_same(j_selectedLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))) then
            jdiscardBoolean = this%f_selectedRTSLayersList%jm_add_1(j_selectedLayer)
        end if
        this%f_paintSelectedRTSLayersList => this%f_selectedRTSLayersList
  end subroutine

  recursive function SelectedRTSLayersPlayerGameInput_jm_getLastSelectedRtsLayer_0(this) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        if (this%jm_isAnyRTSLayerSelected_0()) then
            jresult => CollidableDestroyableDamageableLayer_jcast(this%f_selectedRTSLayersList%jm_get_1((this%f_selectedRTSLayersList%jm_size_0() - 1)))
            return
        else
            jresult => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
            return
        end if
  end function

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_selectAllPreselected_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Select all Preselected: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_preSelectedRTSLayersList%jm_toString_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selectAllPreselected')
        j_index = (this%f_preSelectedRTSLayersList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(this%f_preSelectedRTSLayersList%jm_get_1(j_index))
            call j_rtsLayer%jm_select_0()
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_deselectAllPreselected_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Deselect all Preselected: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_preSelectedRTSLayersList%jm_toString_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'deselectAllPreselected')
        j_index = (this%f_preSelectedRTSLayersList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(this%f_preSelectedRTSLayersList%jm_get_1(j_index))
            call j_rtsLayer%jm_deselect_0()
            j_index = j_index - 1
        end do
        call this%f_preSelectedRTSLayersList%jm_clear_0()
  end subroutine

  recursive subroutine SelectedRTSLayersPlayerGameInput_jm_deselectAll_0(this)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (this%f_selectedRTSLayersList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(this%f_selectedRTSLayersList%jm_get_1(j_index))
            call j_rtsLayer%jm_deselect_0()
            j_index = j_index - 1
        end do
  end subroutine

  recursive function SelectedRTSLayersPlayerGameInput_jm_isAnyRTSLayerSelected_0(this) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    logical :: jresult
        if ((this%f_selectedRTSLayersList%jm_size_0() == 0)) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function SelectedRTSLayersPlayerGameInput_jm_getPaintSelectedRT_000b1fc3(this) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_paintSelectedRTSLayersList
        return
  end function

  recursive function SelectedRTSLayersPlayerGameInput_jm_getPreSelectedRTSL_96bff65e(this) result(jresult)
    class(SelectedRTSLayersPlayerGameInput), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_preSelectedRTSLayersList
        return
  end function
end module SelectedRTSLayersPlayerGameInput_m

