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
module BuildingAdvancedRTSFormInput_m
  use JR_m
  use AdvancedPlayerOwnedRTSLayers_m
  use AdvancedRTSPlayerLayerInterface_m
  use RTSLayer_m
  use RTSLayerEvent_m
  use RTSPlayerLayerInterface_m
  use BuildingEventHandler_m
  use LocalPlayerBuildingEventHandler_m
  use WaypointCellPositionHistory_m
  use BooleanFactory_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use NullPathFindingLayer_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use BasicColorFactory_m
  use AllBinaryLayerManager_m
  use SmallIntegerSingletonFactory_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  use DropCellPositionHistory_m
  use BuildingRTSFormInput_m
  use BasicArrayList_m
  use String_m
  implicit none

  type, extends(BuildingRTSFormInput) :: BuildingAdvancedRTSFormInput
    class(GameNotificationEvent), pointer :: f_atLeastOneHouseGameNotificationEvent => null()
    class(RTSLayerEvent), pointer :: f_BUILD_BUILDING_RTS_LAYER_EVENT => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => BuildingAdvancedRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_isPositionBlocked_0 => BuildingAdvancedRTSFormInput_jm_isPositionBlocked_0
    procedure :: jm_isBuildAttemptValid_2 => BuildingAdvancedRTSFormInput_jm_isBuildAttemptValid_2
    procedure :: jm_add_3 => BuildingAdvancedRTSFormInput_jm_add_3
  end type


contains

  function BuildingAdvancedRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingAdvancedRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingAdvancedRTSFormInput)
      jresult => object
    end select
  end function

  recursive function BuildingAdvancedRTSFormInput_jnew_2(j_groupInterface, j_isUnitProducer) result(this)
    type(JRef) :: j_groupInterface(:)
    logical, value :: j_isUnitProducer
    class(BuildingAdvancedRTSFormInput), pointer :: this
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    class(BooleanFactory), pointer :: jtemp2
    allocate(this)
    this%jclass = 'BuildingAdvancedRTSFormInput'
    
    this%f_BUILD_BUILDING_RTS_LAYER_EVENT => RTSLayerEvent_jnew_1(NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER())
        continue ! super()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp2 => BooleanFactory_jm_getInstance_0()
        this%f_atLeastOneHouseGameNotificationEvent => GameNotificationEvent_jnew_5(this, 'Build At Least One House First', jtemp1%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp2%f_FALSE)
  end function

  recursive subroutine BuildingAdvancedRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(BuildingAdvancedRTSFormInput), target :: this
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
        call this%BuildingRTSFormInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        call this%f_atLeastOneHouseGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive function BuildingAdvancedRTSFormInput_jm_isPositionBlocked_0(this) result(jresult)
    class(BuildingAdvancedRTSFormInput), target :: this
    logical :: jresult
    class(DropCellPositionHistory), pointer :: jtemp3
    class(WaypointCellPositionHistory), pointer :: jtemp4
    logical :: jsc_N83021
        jtemp3 => DropCellPositionHistory_jm_getInstance_0()
        jsc_N83021 = jtemp3%jm_isCellPositionWithDrop_1(this%jm_getSelectedGeographicCellPosition_0())
        if (.not. jsc_N83021) then
            jtemp4 => WaypointCellPositionHistory_jm_getInstance_0()
            jsc_N83021 = jtemp4%jm_isCellPositionWithDrop_1(this%jm_getSelectedGeographicCellPosition_0())
        end if
        if (jsc_N83021) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function BuildingAdvancedRTSFormInput_jm_isBuildAttemptValid_2(this, j_rtsPlayerLayerInterface, j_layerInterface) result(jresult)
    class(BuildingAdvancedRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(RTSLayer), target, optional :: j_layerInterface
    logical :: jresult
    class(AdvancedRTSPlayerLayerInterface), pointer :: j_advancedRTSPlayerLayerInterface
    class(AdvancedPlayerOwnedRTSLayers), pointer :: j_advancedPlayerOwnedRTSLayers
    integer(4) :: j_totalHouses
    class(BasicArrayList), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(GameNotificationEventHandler), pointer :: jtemp7
    logical :: jsc_N83310
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_advancedRTSPlayerLayerInterface => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface)
        j_advancedPlayerOwnedRTSLayers => j_advancedRTSPlayerLayerInterface%jm_getAdvancedPlayerOwnedRTSLayers_0()
        jtemp5 => j_advancedPlayerOwnedRTSLayers%jm_getHouseList_0()
        j_totalHouses = jtemp5%jm_size_0()
        jsc_N83310 = (j_totalHouses < 1)
        if (jsc_N83310) then
            jtemp6 = j_layerInterface%jm_getName_0()
            jsc_N83310 = (JR_indexOf(jtemp6, ' House') < 0)
        end if
        if (jsc_N83310) then
            call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
            if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                jtemp7 => GameNotificationEventHandler_jm_getInstance_0()
                call jtemp7%jm_fireEvent_1(this%f_atLeastOneHouseGameNotificationEvent)
            end if
            jresult = .false.
            return
        end if
        jresult = this%BuildingRTSFormInput%jm_isBuildAttemptValid_2(j_rtsPlayerLayerInterface, j_layerInterface)
        return
  end function

  recursive subroutine BuildingAdvancedRTSFormInput_jm_add_3(this, j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface)
    class(BuildingAdvancedRTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(RTSLayer), target, optional :: j_layerInterface
    class(BuildingEventHandler), pointer :: jtemp8
    class(LocalPlayerBuildingEventHandler), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_BUILD_BUILDING_RTS_LAYER_EVENT%jm_setRtsLayer_1(RTSLayer_jas_PathFindingLayerInterface_jnew(j_layerInterface))
        jtemp8 => BuildingEventHandler_jm_getInstance_0()
        call jtemp8%jm_fireEvent_1(this%f_BUILD_BUILDING_RTS_LAYER_EVENT)
        associate (jstatic_N83779 => AdvancedRTSPlayerLayerInterface_jcast(j_rtsPlayerLayerInterface))
        if (jstatic_N83779%jm_isLocalPlayer_0()) then
            jtemp9 => LocalPlayerBuildingEventHandler_jm_getInstance_0()
            call jtemp9%jm_fireEvent_1(this%f_BUILD_BUILDING_RTS_LAYER_EVENT)
        end if
        end associate
        call this%BuildingRTSFormInput%jm_add_3(j_rtsPlayerLayerInterface, j_layerManager, j_layerInterface)
  end subroutine
end module BuildingAdvancedRTSFormInput_m

