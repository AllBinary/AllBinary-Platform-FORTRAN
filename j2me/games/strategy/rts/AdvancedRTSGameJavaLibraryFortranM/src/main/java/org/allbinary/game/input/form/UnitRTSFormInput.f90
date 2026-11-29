! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.input.form
module UnitRTSFormInput_m
  use JR_m
  use ABCustomItem_m
  use StringMaker_m
  use AdvancedPlayerOwnedRTSLayers_m
  use AdvancedRTSGameLayer_m
  use AdvancedRTSPlayerLayerInterface_m
  use RTSGameStrings_m
  use RTSLayer_m
  use RTSPlayerLayerInterface_m
  use Capital_m
  use UnitLayer_m
  use WorkWaypoint_m
  use BuildingSound_m
  use BooleanFactory_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use GeographicMapCellPositionAreaBase_m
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
  use GeographicMapCompositeInterface_m
  use Integer_m
  use RTSFormInput_m
  use AssignWaypointsUtil_m
  use PlayersSingletonFactory_m
  use ABHashtable_m
  implicit none

  type, extends(RTSFormInput) :: UnitRTSFormInput
    class(GameNotificationEvent), pointer :: f_noMoneyGameNotificationEvent => null()
    class(GameNotificationEvent), pointer :: f_newUnitGameNotificationEvent => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => UnitRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processGameSpecific_5 => UnitRTSFormInput_jm_processGameSpecific_5
    procedure :: jm_attemptBuild_5 => UnitRTSFormInput_jm_attemptBuild_5
  end type

  integer(4), save :: UnitRTSFormInput_jcell_DECAL_ID
  logical, save :: UnitRTSFormInput_jset_DECAL_ID = .false.

contains

  function UnitRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitRTSFormInput)
      jresult => object
    end select
  end function

  function UnitRTSFormInput_jstatic_DECAL_ID() result(jresult)
    integer(4) :: jresult
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    if (.not. UnitRTSFormInput_jset_DECAL_ID) then
      UnitRTSFormInput_jset_DECAL_ID = .true.
      jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
    UnitRTSFormInput_jcell_DECAL_ID = jtemp1%jm_getAt_1(23)
    end if
    jresult = UnitRTSFormInput_jcell_DECAL_ID
  end function

  subroutine UnitRTSFormInput_jsetstatic_DECAL_ID(jvalue)
    integer(4), value :: jvalue
    UnitRTSFormInput_jset_DECAL_ID = .true.
    UnitRTSFormInput_jcell_DECAL_ID = jvalue
  end subroutine

  recursive function UnitRTSFormInput_jnew_1(j_groupInterface) result(this)
    type(JRef) :: j_groupInterface(:)
    class(UnitRTSFormInput), pointer :: this
    class(SmallIntegerSingletonFactory), pointer :: j_smallIntegerSingletonFactory
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(RTSGameStrings), pointer :: jtemp2
    class(BooleanFactory), pointer :: jtemp3
    class(RTSGameStrings), pointer :: jtemp4
    class(BooleanFactory), pointer :: jtemp5
    class(ABHashtable), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UnitRTSFormInput'
    
    
        continue ! super()
        j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp2 => RTSGameStrings_jm_getInstance_0()
        jtemp3 => BooleanFactory_jm_getInstance_0()
        this%f_noMoneyGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp2%f_NO_MONEY, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp3%f_FALSE)
        jtemp4 => RTSGameStrings_jm_getInstance_0()
        jtemp5 => BooleanFactory_jm_getInstance_0()
        this%f_newUnitGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp4%f_NEW_UNIT, j_smallIntegerSingletonFactory%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp5%f_FALSE)
        jtemp6 => this%jm_getHashtable_0()
        jdiscardRef => jtemp6%jm_put_2(WorkWaypoint_jstatic_ID(), j_smallIntegerSingletonFactory%jm_getAt_1(50))
  end function

  recursive subroutine UnitRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(UnitRTSFormInput), target :: this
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
        call this%f_noMoneyGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
        call this%f_newUnitGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive subroutine UnitRTSFormInput_jm_processGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(UnitRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(RTSLayer), pointer :: j_associatedRtsLayer2
    class(GeographicMapCellPositionAreaBase), pointer :: j_geographicMapCellPositionArea
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_selectedCellPoint
    class(RTSLayer), pointer :: j_positionedLayer
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(GPoint), pointer :: j_cellPoint
    class(RTSLayer), pointer :: j_rtsLayer
    class(ABHashtable), pointer :: jtemp7
    class(ABHashtable), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_process_1(j_layerManager)
        j_associatedRtsLayer2 => RTSLayer_jcast(j_associatedRtsLayer)
        j_geographicMapCellPositionArea => j_associatedRtsLayer2%f_geographicMapCellPositionAreaBase
        j_geographicMapCellPosition => j_geographicMapCellPositionArea%jm_getNextSurroundingGeographicMapCellPosition_0()
        jtemp7 => this%jm_getHashtable_0()
        jdiscardRef => jtemp7%jm_put_2(ABLayer_jstatic_ID(), j_associatedRtsLayer)
        associate (jstatic_N87087 => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface))
        jtemp8 => this%jm_getHashtable_0()
        jdiscardRef => jtemp8%jm_put_2(UnitRTSFormInput_jstatic_DECAL_ID(), jstatic_N87087%jm_getDecalBasicColor_0())
        end associate
        if ((CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_index) + 1)%v) == CollidableDestroyableDamageableLayer_jm_getNullInstance_0())) then
            this%f_newUnconstructedRTSLayerInterfaceArray((j_index) + 1)%v => this%jm_getInstance_3(j_layerManager, j_item, j_geographicMapCellPosition)
        else
            j_selectedCellPoint => j_geographicMapCellPosition%jm_getPoint_0()
            j_positionedLayer => RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_index) + 1)%v))
            call j_positionedLayer%jm_setPosition_3(j_selectedCellPoint%jm_getX_0(), j_selectedCellPoint%jm_getY_0(), j_positionedLayer%jm_getZP_0())
            j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_positionedLayer%f_allBinaryGameLayerManagerP)
            associate (jstaticref2 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
            j_geographicMapInterface => jstaticref2((0) + 1)
            end associate
            call j_positionedLayer%f_geographicMapCellPositionAreaBase%jm_update_1(j_geographicMapInterface)
        end if
        j_cellPoint => j_geographicMapCellPosition%jm_getMidPoint_0()
        j_rtsLayer => RTSLayer_jcast(CollidableDestroyableDamageableLayer_jcast(this%f_newUnconstructedRTSLayerInterfaceArray((j_index) + 1)%v))
        call j_rtsLayer%jm_setPosition_3((j_cellPoint%jm_getX_0() - j_rtsLayer%jm_getHalfWidth_0()), (j_cellPoint%jm_getY_0() - j_rtsLayer%jm_getHalfHeight_0()), j_rtsLayer%jm_getZP_0())
        call this%jm_attemptBuild_5(j_associatedRtsLayer2, j_rtsPlayerLayerInterface, j_layerManager, RTSLayer_jcast(j_rtsLayer), j_index)
  end subroutine

  recursive subroutine UnitRTSFormInput_jm_attemptBuild_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface, j_itemIndex)
    class(UnitRTSFormInput), target :: this
    class(RTSLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(RTSLayer), target, optional :: j_layerInterface
    integer(4), value :: j_itemIndex
    integer(4) :: j_cost
    class(Capital), pointer :: j_capital
    class(StringMaker), pointer :: j_stringBuffer
    class(AdvancedRTSPlayerLayerInterface), pointer :: j_advancedRTSPlayerLayerInterface
    class(AdvancedPlayerOwnedRTSLayers), pointer :: j_advancedPlayerOwnedRTSLayers
    class(GameNotificationEventHandler), pointer :: jtemp9
    class(AssignWaypointsUtil), pointer :: jtemp10
    class(GameNotificationEventHandler), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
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
            call j_rtsPlayerLayerInterface%jm_add_1(BuildingSound_jm_getInstance_0())
            call j_capital%jm_removeMoney_1(j_cost)
            jtemp10 => AssignWaypointsUtil_jm_getInstance_0()
            call jtemp10%jm_set_2(UnitLayer_jcast(j_layerInterface), AdvancedRTSGameLayer_jcast(j_associatedRtsLayer))
            call j_layerManager%jm_appendAt_2(j_layerInterface, PlayersSingletonFactory_jstatic_total())
            j_advancedRTSPlayerLayerInterface => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface)
            j_advancedPlayerOwnedRTSLayers => j_advancedRTSPlayerLayerInterface%jm_getAdvancedPlayerOwnedRTSLayers_0()
            call j_advancedPlayerOwnedRTSLayers%jm_addUnit_1(j_layerInterface)
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp11 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp11%jm_fireEvent_1(this%f_newUnitGameNotificationEvent)
            end if
        else
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp9 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp9%jm_fireEvent_1(this%f_noMoneyGameNotificationEvent)
            end if
        end if
  end subroutine
end module UnitRTSFormInput_m

