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
! package org.allbinary.game.layer
module RTSLayer_m
  use JR_m
  use Graphics_m
  use RTSFormInput_m
  use MultiPlayerGameLayer_m
  use Animation_m
  use AnimationInterfaceFactoryInterface_m
  use IndexedAnimation_m
  use NullAnimationFactory_m
  use NullIndexedAnimationFactory_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use RotationAnimation_m
  use CaptionAnimationHelperBase_m
  use DestroyedLayerProcessor_m
  use Health_m
  use Group_m
  use GroupFactory_m
  use GameInputInterface_m
  use GameInputProcessor_m
  use GameInputProcessorUtil_m
  use GameKeyEventSourceInterface_m
  use InputFactory_m
  use NullRTSFormInputFactory_m
  use Waypoint2LogHelper_m
  use WaypointLogHelper_m
  use WaypointRunnableLogHelper_m
  use TickableInterface_m
  use TrackingEvent_m
  use TileLayerPositionIntoViewPosition_m
  use Rectangle_m
  use RectangleFactory_m
  use ScrollSelectionForm_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use BasicGeographicMap_m
  use TimeDelayHelper_m
  use ViewPositionEventHandler_m
  use RemoteInfo_m
  use StdUtil_m
  use StringUtil_m
  use LayerDistanceUtil_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use ABHashtable_m
  use BasicArrayList_m
  use ViewPositionBase_m
  use RTSInterface_m
  use PathFindingLayerInterface_m
  use RTSLayer2LogHelper_m
  use GeographicMapCellPositionAreaBase_m
  use GeographicMapCellPositionArea_m
  use AllBinaryTiledLayer_m
  use AllBinaryGameLayerManager_m
  use RTSPlayerLayerInterface_m
  use RTSLayerUtil_m
  use WaypointBehaviorBase_m
  use SelectionHudPaintable_m
  use BasicLayerProcessor_m
  implicit none

  type, extends(MultiPlayerGameLayer) :: RTSLayer
    logical :: f_debug = .false.
    logical :: f_showMoreCaptionStates = .false.
    type(JRef), allocatable :: f_inputProcessorArray(:)
    class(RTSLayer2LogHelper), pointer :: f_rtsLayer2LogHelper => null()
    class(WaypointLogHelper), pointer :: f_waypointLogHelperP => null()
    class(Waypoint2LogHelper), pointer :: f_waypoint2LogHelperP => null()
    class(WaypointRunnableLogHelper), pointer :: f_waypointRunnableLogHelperP => null()
    class(RTSFormInput), pointer :: f_rtsFormInput => null()
    class(IndexedAnimation), pointer :: f_verticleBuildAnimationInterface => null()
    class(Animation), pointer :: f_rangeAnimation => null()
    class(Animation), pointer :: f_initRangeAnimation => null()
    class(Animation), pointer :: f_sensorRangeAnimation => null()
    class(Animation), pointer :: f_initSensorRangeAnimation => null()
    class(Animation), pointer :: f_baseAnimationInterface => null()
    class(TimeDelayHelper), pointer :: f_buildFrameTimeHelper => null()
    class(Animation), pointer :: f_buildAnimationInterface => null()
    class(Animation), pointer :: f_animationInterface => null()
    class(IndexedAnimation), pointer :: f_initAnimationInterface => null()
    class(IndexedAnimation), pointer :: f_indexedButShouldBeRotationAnimationInterface => null()
    class(IndexedAnimation), pointer :: f_emptyAnimationInterface => null()
    class(IndexedAnimation), pointer :: f_destroyAnimationInterface => null()
    class(TimeDelayHelper), pointer :: f_fireTimeHelper => null()
    character(len=:), allocatable :: f_rootName
    class(ABHashtable), pointer :: f_hashtable => null()
    integer(4) :: f_BUILD_VALUE = 0
    class(GeographicMapCellPositionAreaBase), pointer :: f_geographicMapCellPositionAreaBase => null()
    class(Health), pointer :: f_healthInterface => null()
    integer(4) :: f_level = 0
    integer(4) :: f_maxLevel = 0
    integer(4) :: f_hackVerticleBuild = 0
    integer(4) :: f_slightAngle = 0
    integer(4) :: f_percentCompleteP = 0
    logical :: f_destroyed = .false.
    logical :: f_selected = .false.
    class(RTSLayerUtil), pointer :: f_rtsLayerUtil => null()
    class(LayerDistanceUtil), pointer :: f_layerDistanceUtil => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => RTSLayer_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_updateWaypointBehavior_1 => RTSLayer_jm_updateWaypointBehavior_1
    procedure :: jm_construct_1 => RTSLayer_jm_construct_1
    procedure :: jm_select_0 => RTSLayer_jm_select_0
    procedure :: jm_deselect_0 => RTSLayer_jm_deselect_0
    procedure :: jm_setSelected_1 => RTSLayer_jm_setSelected_1
    procedure :: jm_isSelected_0 => RTSLayer_jm_isSelected_0
    procedure :: jm_getPercentComplete_0 => RTSLayer_jm_getPercentComplete_0
    procedure :: jm_getScrollSelectionForm_0 => RTSLayer_jm_getScrollSelectionForm_0
    procedure :: jm_initInputProcessors_0 => RTSLayer_jm_initInputProcessors_0
    procedure :: jm_processBuiltTick_1 => RTSLayer_jm_processBuiltTick_1
    procedure :: jm_processTick_1 => RTSLayer_jm_processTick_1
    procedure :: jm_processInput_1 => RTSLayer_jm_processInput_1
    procedure :: jm_reload_0 => RTSLayer_jm_reload_0
    procedure :: jm_onMovement_1 => RTSLayer_jm_onMovement_1
    procedure :: jm_onMovementFound_1 => RTSLayer_jm_onMovementFound_1
    procedure :: jm_paint_1 => RTSLayer_jm_paint_1
    procedure :: jm_damage_2 => RTSLayer_jm_damage_2
    procedure :: jm_getSourceId_0 => RTSLayer_jm_getSourceId_0
    procedure :: jm_downgrade_0 => RTSLayer_jm_downgrade_0
    procedure :: jm_upgrade_0 => RTSLayer_jm_upgrade_0
    procedure :: jm_isCompleted_0 => RTSLayer_jm_isCompleted_0
    procedure :: jm_build_0 => RTSLayer_jm_build_0
    procedure :: jm_isSelfUpgradeable_0 => RTSLayer_jm_isSelfUpgradeable_0
    procedure :: jm_getCost_0 => RTSLayer_jm_getCost_0
    procedure :: jm_getDowngradeCost_0 => RTSLayer_jm_getDowngradeCost_0
    procedure :: jm_getUpgradeCost_0 => RTSLayer_jm_getUpgradeCost_0
    procedure :: jm_isUpgradeable_0 => RTSLayer_jm_isUpgradeable_0
    procedure :: jm_isDowngradeable_0 => RTSLayer_jm_isDowngradeable_0
    procedure :: jm_getLevel_0 => RTSLayer_jm_getLevel_0
    procedure :: jm_setLevel_1 => RTSLayer_jm_setLevel_1
    procedure :: jm_getVerticleBuildAnimationInterface_0 => RTSLayer_jm_getVerticleBuildAnimationInterface_0
    procedure :: jm_getAnimationInterface_0 => RTSLayer_jm_getAnimationInterface_0
    procedure :: jm_setAnimationInterface_1 => RTSLayer_jm_setAnimationInterface_1
    procedure :: jm_setTarget_1 => RTSLayer_jm_setTarget_1
    procedure :: jm_createHudPaintable_0 => RTSLayer_jm_createHudPaintable_0
    procedure :: jm_getHudPaintable_0 => RTSLayer_jm_getHudPaintable_0
    procedure :: jm_getMaxLevel_0 => RTSLayer_jm_getMaxLevel_0
    procedure :: jm_setMaxLevel_1 => RTSLayer_jm_setMaxLevel_1
    procedure :: jm_getHealthInterface_0 => RTSLayer_jm_getHealthInterface_0
    procedure :: jm_setHealthInterface_1 => RTSLayer_jm_setHealthInterface_1
    procedure :: jm_getRTSFormInput_0 => RTSLayer_jm_getRTSFormInput_0
    procedure :: jm_isDestroyed_0 => RTSLayer_jm_isDestroyed_0
    procedure :: jm_setDestroyed_1 => RTSLayer_jm_setDestroyed_1
    procedure :: jm_getEndGeographicMapCellPositionList_0 => RTSLayer_jm_getEndGeographicMapCellPositionList_0
    procedure :: jm_getGeographicMapCellPositionArea_0 => RTSLayer_jm_getGeographicMapCellPositionArea_0
    procedure :: jm_shouldHandleStartSameAsEnd_0 => RTSLayer_jm_shouldHandleStartSameAsEnd_0
    procedure :: jm_handleCost_1 => RTSLayer_jm_handleCost_1
    procedure :: jm_getWaypointBehavior_0 => RTSLayer_jm_getWaypointBehavior_0
    procedure :: jm_getParentLayer_0 => RTSLayer_jm_getParentLayer_0
    procedure :: jm_getRTSLayer2LogHelper_0 => RTSLayer_jm_getRTSLayer2LogHelper_0
    procedure :: jm_getWaypointLogHelper_0 => RTSLayer_jm_getWaypointLogHelper_0
    procedure :: jm_getWaypoint2LogHelper_0 => RTSLayer_jm_getWaypoint2LogHelper_0
    procedure :: jm_getWaypointRunnableLogHelper_0 => RTSLayer_jm_getWaypointRunnableLogHelper_0
    procedure :: jm_shouldAddWaypointFromBuilding_0 => RTSLayer_jm_shouldAddWaypointFromBuilding_0
    procedure :: jm_getCaptionAnimationHelper_0 => RTSLayer_jm_getCaptionAnimationHelper_0
    procedure :: jm_isShowMoreCaptionStates_0 => RTSLayer_jm_isShowMoreCaptionStates_0
    procedure :: jm_init_2 => RTSLayer_jm_init_2
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => RTSLayer_jm_getCurrentGeographicMapCellPosition_0
    procedure :: jm_getTopLeftGeographicMapCellPosition_0 => RTSLayer_jm_getTopLeftGeographicMapCellPosition_0
    procedure :: jm_getMoveOutOfBuildAreaPath_1 => RTSLayer_jm_getMoveOutOfBuildAreaPath_1
    procedure :: jm_setClosestGeographicMapCellHistory_1 => RTSLayer_jm_setClosestGeographicMapCellHistory_1
    procedure :: jm_teleportTo_1 => RTSLayer_jm_teleportTo_1
    procedure :: jm_setLoad_1 => RTSLayer_jm_setLoad_1
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => RTSLayer_jm_getSurroundingGeographicMapCellPositionList_0
    procedure :: jm_trackTo_1 => RTSLayer_jm_trackTo_1
    procedure :: jm_trackToDXY_2 => RTSLayer_jm_trackToDXY_2
    procedure :: jm_isWaypointListEmptyOrOnlyTargets_0 => RTSLayer_jm_isWaypointListEmptyOrOnlyTargets_0
    procedure :: jm_getTrackingEvent_0 => RTSLayer_jm_getTrackingEvent_0
    procedure :: jm_buildingChase_2 => RTSLayer_jm_buildingChase_2
    procedure :: jm_allStop_0 => RTSLayer_jm_allStop_0
    procedure :: jm_implmentsTickableInterface_0 => RTSLayer_jm_implmentsTickableInterface_0
    procedure :: jm_implmentsGameInputInterface_0 => RTSLayer_jm_implmentsGameInputInterface_0
    procedure :: jm_getRootName_0 => RTSLayer_jm_getRootName_0
    procedure :: jm_getRotationAnimationInterface_0 => RTSLayer_jm_getRotationAnimationInterface_0
    procedure :: jm_setFrame_1 => RTSLayer_jm_setFrame_1
    procedure :: jm_setRotationAnimationInterface_1 => RTSLayer_jm_setRotationAnimationInterface_1
  end type

  ! RTSLayer used as a TickableInterface
  type, extends(TickableInterface) :: RTSLayer_jas_TickableInterface
    class(RTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_processTick_1 => RTSLayer_jas_TickableInterface_jm_processTick_1
  end type

  ! RTSLayer used as a GameInputInterface
  type, extends(GameInputInterface) :: RTSLayer_jas_GameInputInterface
    class(RTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_initInputProcessors_0 => RTSLayer_jas_GameInputInterface_jm_initInputProcessors_0
    procedure :: jm_processInput_1 => RTSLayer_jas_GameInputInterface_jm_processInput_1
  end type

  ! RTSLayer used as a GameKeyEventSourceInterface
  type, extends(GameKeyEventSourceInterface) :: RTSLayer_jas_GameKeyEventSourceInterface
    class(RTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_getSourceId_0 => RTSLayer_jas_GameKeyEventSourceInterface_jm_getSourceId_0
  end type

  ! RTSLayer used as a RTSInterface
  type, extends(RTSInterface) :: RTSLayer_jas_RTSInterface
    class(RTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_getPercentComplete_0 => RTSLayer_jas_RTSInterface_jm_getPercentComplete_0
    procedure :: jm_downgrade_0 => RTSLayer_jas_RTSInterface_jm_downgrade_0
    procedure :: jm_upgrade_0 => RTSLayer_jas_RTSInterface_jm_upgrade_0
    procedure :: jm_isCompleted_0 => RTSLayer_jas_RTSInterface_jm_isCompleted_0
    procedure :: jm_isSelfUpgradeable_0 => RTSLayer_jas_RTSInterface_jm_isSelfUpgradeable_0
    procedure :: jm_getCost_0 => RTSLayer_jas_RTSInterface_jm_getCost_0
    procedure :: jm_getDowngradeCost_0 => RTSLayer_jas_RTSInterface_jm_getDowngradeCost_0
    procedure :: jm_getUpgradeCost_0 => RTSLayer_jas_RTSInterface_jm_getUpgradeCost_0
    procedure :: jm_isUpgradeable_0 => RTSLayer_jas_RTSInterface_jm_isUpgradeable_0
    procedure :: jm_isDowngradeable_0 => RTSLayer_jas_RTSInterface_jm_isDowngradeable_0
    procedure :: jm_getLevel_0 => RTSLayer_jas_RTSInterface_jm_getLevel_0
    procedure :: jm_getMaxLevel_0 => RTSLayer_jas_RTSInterface_jm_getMaxLevel_0
  end type

  ! RTSLayer used as a PathFindingLayerInterface
  type, extends(PathFindingLayerInterface) :: RTSLayer_jas_PathFindingLayerInterface
    class(RTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_setTarget_1 => RTSLayer_jas_PathFindingLayerInterface_jm_setTarget_1
    procedure :: jm_getHudPaintable_0 => RTSLayer_jas_PathFindingLayerInterface_jm_getHudPaintable_0
    procedure :: jm_getEndGeographicMapCellPositionList_0 => RTSLayer_jas_PathFindingLayerInterface_jm_getEndGeogra_8a602133
    procedure :: jm_getGeographicMapCellPositionArea_0 => RTSLayer_jas_PathFindingLayerInterface_jm_getGeographi_f3eecc3f
    procedure :: jm_shouldHandleStartSameAsEnd_0 => RTSLayer_jas_PathFindingLayerInterface_jm_shouldHandle_6c5a9d74
    procedure :: jm_handleCost_1 => RTSLayer_jas_PathFindingLayerInterface_jm_handleCost_1
    procedure :: jm_getParentLayer_0 => RTSLayer_jas_PathFindingLayerInterface_jm_getParentLayer_0
    procedure :: jm_getRTSLayer2LogHelper_0 => RTSLayer_jas_PathFindingLayerInterface_jm_getRTSLayer2_34c0bb40
  end type

  integer(4), save :: RTSLayer_jcell_id
  logical, save :: RTSLayer_jset_id = .false.
  integer(4), save :: RTSLayer_jcell_MAIN_INDEX
  logical, save :: RTSLayer_jset_MAIN_INDEX = .false.
  integer(4), save :: RTSLayer_jcell_SECONDARY_INDEX
  logical, save :: RTSLayer_jset_SECONDARY_INDEX = .false.

contains

  function RTSLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayer)
      jresult => object
    class is (RTSLayer_jas_TickableInterface)
      jresult => object%jtarget
    class is (RTSLayer_jas_GameInputInterface)
      jresult => object%jtarget
    class is (RTSLayer_jas_GameKeyEventSourceInterface)
      jresult => object%jtarget
    class is (RTSLayer_jas_RTSInterface)
      jresult => object%jtarget
    class is (RTSLayer_jas_PathFindingLayerInterface)
      jresult => object%jtarget
    end select
  end function

  function RTSLayer_jas_TickableInterface_jnew(object) result(jresult)
    class(RTSLayer), target :: object
    class(RTSLayer_jas_TickableInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayer'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayer_jas_TickableInterface_jm_processTick_1(this, j_allBinaryLayerManager)
    class(RTSLayer_jas_TickableInterface), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    call this%jtarget%jm_processTick_1(j_allBinaryLayerManager)
  end subroutine

  function RTSLayer_jas_GameInputInterface_jnew(object) result(jresult)
    class(RTSLayer), target :: object
    class(RTSLayer_jas_GameInputInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayer'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayer_jas_GameInputInterface_jm_initInputProcessors_0(this)
    class(RTSLayer_jas_GameInputInterface), target :: this
    call this%jtarget%jm_initInputProcessors_0()
  end subroutine

  recursive subroutine RTSLayer_jas_GameInputInterface_jm_processInput_1(this, j_layerManager)
    class(RTSLayer_jas_GameInputInterface), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    call this%jtarget%jm_processInput_1(j_layerManager)
  end subroutine

  function RTSLayer_jas_GameKeyEventSourceInterface_jnew(object) result(jresult)
    class(RTSLayer), target :: object
    class(RTSLayer_jas_GameKeyEventSourceInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayer'
    jresult%jtarget => object
  end function

  recursive function RTSLayer_jas_GameKeyEventSourceInterface_jm_getSourceId_0(this) result(jresult)
    class(RTSLayer_jas_GameKeyEventSourceInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getSourceId_0()
  end function

  function RTSLayer_jas_RTSInterface_jnew(object) result(jresult)
    class(RTSLayer), target :: object
    class(RTSLayer_jas_RTSInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayer'
    jresult%jtarget => object
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getPercentComplete_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getPercentComplete_0()
  end function

  recursive subroutine RTSLayer_jas_RTSInterface_jm_downgrade_0(this)
    class(RTSLayer_jas_RTSInterface), target :: this
    call this%jtarget%jm_downgrade_0()
  end subroutine

  recursive subroutine RTSLayer_jas_RTSInterface_jm_upgrade_0(this)
    class(RTSLayer_jas_RTSInterface), target :: this
    call this%jtarget%jm_upgrade_0()
  end subroutine

  recursive function RTSLayer_jas_RTSInterface_jm_isCompleted_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isCompleted_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_isSelfUpgradeable_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isSelfUpgradeable_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getCost_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getCost_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getDowngradeCost_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getDowngradeCost_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getUpgradeCost_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getUpgradeCost_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_isUpgradeable_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isUpgradeable_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_isDowngradeable_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isDowngradeable_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getLevel_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getLevel_0()
  end function

  recursive function RTSLayer_jas_RTSInterface_jm_getMaxLevel_0(this) result(jresult)
    class(RTSLayer_jas_RTSInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getMaxLevel_0()
  end function

  function RTSLayer_jas_PathFindingLayerInterface_jnew(object) result(jresult)
    class(RTSLayer), target :: object
    class(RTSLayer_jas_PathFindingLayerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayer'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayer_jas_PathFindingLayerInterface_jm_setTarget_1(this, j_targetGameLayer)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), target, optional :: j_targetGameLayer
    call this%jtarget%jm_setTarget_1(j_targetGameLayer)
  end subroutine

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_getHudPaintable_0(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    jresult => this%jtarget%jm_getHudPaintable_0()
  end function

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_getEndGeogra_8a602133(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getEndGeographicMapCellPositionList_0()
  end function

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_getGeographi_f3eecc3f(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
    jresult => this%jtarget%jm_getGeographicMapCellPositionArea_0()
  end function

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_shouldHandle_6c5a9d74(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_shouldHandleStartSameAsEnd_0()
  end function

  recursive subroutine RTSLayer_jas_PathFindingLayerInterface_jm_handleCost_1(this, j_ownerLayer)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    call this%jtarget%jm_handleCost_1(j_ownerLayer)
  end subroutine

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_getParentLayer_0(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
    jresult => this%jtarget%jm_getParentLayer_0()
  end function

  recursive function RTSLayer_jas_PathFindingLayerInterface_jm_getRTSLayer2_34c0bb40(this) result(jresult)
    class(RTSLayer_jas_PathFindingLayerInterface), target :: this
    class(RTSLayer2LogHelper), pointer :: jresult
    jresult => this%jtarget%jm_getRTSLayer2LogHelper_0()
  end function

  function RTSLayer_jstatic_id() result(jresult)
    integer(4) :: jresult
    if (.not. RTSLayer_jset_id) then
      RTSLayer_jset_id = .true.
      RTSLayer_jcell_id = 0
    end if
    jresult = RTSLayer_jcell_id
  end function

  subroutine RTSLayer_jsetstatic_id(jvalue)
    integer(4), value :: jvalue
    RTSLayer_jset_id = .true.
    RTSLayer_jcell_id = jvalue
  end subroutine

  function RTSLayer_jstatic_MAIN_INDEX() result(jresult)
    integer(4) :: jresult
    if (.not. RTSLayer_jset_MAIN_INDEX) then
      RTSLayer_jset_MAIN_INDEX = .true.
      RTSLayer_jcell_MAIN_INDEX = 0
    end if
    jresult = RTSLayer_jcell_MAIN_INDEX
  end function

  subroutine RTSLayer_jsetstatic_MAIN_INDEX(jvalue)
    integer(4), value :: jvalue
    RTSLayer_jset_MAIN_INDEX = .true.
    RTSLayer_jcell_MAIN_INDEX = jvalue
  end subroutine

  function RTSLayer_jstatic_SECONDARY_INDEX() result(jresult)
    integer(4) :: jresult
    if (.not. RTSLayer_jset_SECONDARY_INDEX) then
      RTSLayer_jset_SECONDARY_INDEX = .true.
      RTSLayer_jcell_SECONDARY_INDEX = 1
    end if
    jresult = RTSLayer_jcell_SECONDARY_INDEX
  end function

  subroutine RTSLayer_jsetstatic_SECONDARY_INDEX(jvalue)
    integer(4), value :: jvalue
    RTSLayer_jset_SECONDARY_INDEX = .true.
    RTSLayer_jcell_SECONDARY_INDEX = jvalue
  end subroutine

  recursive function RTSLayer_jnew_16(j_remoteInfo, j_groupInterface, j_rootName, j_name, j_healthInterface, j_rtsFormInput, j_animationInterfaceFactoryInterface, j_emptyAnimationInterfaceFactoryInterface, j_baseAnimationInterfaceFactoryInterface, j_buildAnimationInterfaceFactoryInterface, j_verticleBuildAnimationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_x, j_y, j_viewPosition) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    type(JRef) :: j_groupInterface(:)
    character(len=*), intent(in) :: j_rootName
    character(len=*), intent(in) :: j_name
    class(Health), target, optional :: j_healthInterface
    class(RTSFormInput), target, optional :: j_rtsFormInput
    class(AnimationInterfaceFactoryInterface), target, optional :: j_animationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_emptyAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_baseAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_buildAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), target, optional :: j_verticleBuildAnimationInterfaceFactoryInterface
    class(ProceduralAnimationInterfaceFactoryInterface), target, optional :: j_proceduralAnimationInterfaceFactoryInterface
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(ViewPositionBase), target, optional :: j_viewPosition
    class(RTSLayer), pointer :: this
    class(Animation), pointer :: j_animation
    class(NullAnimationFactory), pointer :: jtemp6
    class(InputFactory), pointer :: jtemp4
    class(StdUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RTSLayer'
    this%f_rootName = ''
    this%f_debug = .true.
    this%f_showMoreCaptionStates = this%f_debug
    jtemp4 => InputFactory_jm_getInstance_0()
    this%f_inputProcessorArray = JR_newRefArray(jtemp4%f_MAX)
    this%f_rtsLayer2LogHelper => RTSLayer2LogHelper_jm_getInstance_0()
    this%f_waypointLogHelperP => WaypointLogHelper_jm_getInstance_0()
    this%f_waypoint2LogHelperP => Waypoint2LogHelper_jm_getInstance_0()
    this%f_waypointRunnableLogHelperP => WaypointRunnableLogHelper_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_buildFrameTimeHelper => TimeDelayHelper_jnew_1(50)
    
    
    
    
    
    
    this%f_fireTimeHelper => TimeDelayHelper_jnew_1(700)
    
    jtemp5 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp5%jm_createHashtable_0()
    this%f_BUILD_VALUE = 63
    
    this%f_healthInterface => Health_jstatic_NULL_HEALTH()
    this%f_level = 1
    this%f_maxLevel = 1
    this%f_hackVerticleBuild = this%f_BUILD_VALUE
    this%f_slightAngle = 0
    
    this%f_destroyed = .false.
    this%f_selected = .false.
    this%f_rtsLayerUtil => RTSLayerUtil_jm_getInstance_0()
    this%f_layerDistanceUtil => LayerDistanceUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_initInputProcessors_0()
        this%f_rootName = j_rootName
        this%f_healthInterface => j_healthInterface
        this%f_rtsFormInput => j_rtsFormInput
        call this%jm_setPosition_3(j_x, j_y, this%f_z)
        this%f_verticleBuildAnimationInterface => IndexedAnimation_jcast(j_verticleBuildAnimationInterfaceFactoryInterface%jm_getInstance_1(0))
        this%f_buildAnimationInterface => j_buildAnimationInterfaceFactoryInterface%jm_getInstance_1(0)
        this%f_baseAnimationInterface => j_baseAnimationInterfaceFactoryInterface%jm_getInstance_1(0)
        this%f_emptyAnimationInterface => IndexedAnimation_jcast(j_emptyAnimationInterfaceFactoryInterface%jm_getInstance_1(0))
        this%f_indexedButShouldBeRotationAnimationInterface => IndexedAnimation_jcast(j_animationInterfaceFactoryInterface%jm_getInstance_1(0))
        this%f_initAnimationInterface => this%f_indexedButShouldBeRotationAnimationInterface
        this%f_destroyAnimationInterface => IndexedAnimation_jcast(j_proceduralAnimationInterfaceFactoryInterface%jm_getInstanceAnimation_1(this%f_indexedButShouldBeRotationAnimationInterface))
        jtemp6 => NullAnimationFactory_jm_getFactoryInstance_0()
        j_animation => jtemp6%jm_getInstance_1(0)
        this%f_rangeAnimation => j_animation
        this%f_initRangeAnimation => j_animation
        this%f_sensorRangeAnimation => j_animation
        this%f_initSensorRangeAnimation => j_animation
        this%f_animationInterface => this%f_initAnimationInterface
        this%f_geographicMapCellPositionAreaBase => GeographicMapCellPositionArea_jnew_1(this)
  end function

  recursive function RTSLayer_jm_createSimulatedInstance_1(j_remoteInfo) result(jresult)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(RTSLayer), pointer :: jresult
    class(AnimationInterfaceFactoryInterface), pointer :: j_nullAnimationInterfaceFactoryInterface
    class(AnimationInterfaceFactoryInterface), pointer :: j_nullIndexedAnimationInterfaceFactoryInterface
    class(GroupFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
        j_nullAnimationInterfaceFactoryInterface => NullAnimationFactory_jm_getFactoryInstance_0()
        j_nullIndexedAnimationInterfaceFactoryInterface => NullIndexedAnimationFactory_jm_getFactoryInstance_0()
        jtemp1 => GroupFactory_jm_getInstance_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult => RTSLayer_jnew_16(RemoteInfo_jstatic_REMOTE_INFO(), jtemp1%f_NULL_GROUP_ARRAY, jtemp2%f_EMPTY_STRING, jtemp3%f_EMPTY_STRING, Health_jstatic_NULL_HEALTH(), NullRTSFormInputFactory_jm_getInstance_0(), j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullAnimationInterfaceFactoryInterface, j_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_jm_getFactoryInstance_0(), RectangleFactory_jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition_jnew_0())
        return
  end function

  recursive subroutine RTSLayer_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(RTSLayer), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(TileLayerPositionIntoViewPosition), pointer :: j_viewPosition2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%MultiPlayerGameLayer%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_viewPosition2 => TileLayerPositionIntoViewPosition_jcast(this%jm_getViewPosition_0())
        call j_viewPosition2%jm_setTiledLayer_1(j_tiledLayer)
        call this%jm_updateWaypointBehavior_1(j_geographicMapInterface)
  end subroutine

  recursive subroutine RTSLayer_jm_updateWaypointBehavior_1(this, j_geographicMapInterface)
    class(RTSLayer), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_geographicMapCellPositionAreaBase%jm_update_1(j_geographicMapInterface)
  end subroutine

  recursive subroutine RTSLayer_jm_construct_1(this, j_rtsPlayerLayerInterface)
    class(RTSLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(ViewPositionEventHandler), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => ViewPositionEventHandler_jm_getInstance_0()
        call jtemp7%jm_addListener_1(AllBinaryLayer_jcast(this))
        this%f_animationInterface => this%f_buildAnimationInterface
        this%f_hackVerticleBuild = 0
  end subroutine

  recursive subroutine RTSLayer_jm_select_0(this)
    class(RTSLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_rangeAnimation => this%f_initRangeAnimation
        this%f_sensorRangeAnimation => this%f_initSensorRangeAnimation
        call this%jm_setSelected_1(.true.)
  end subroutine

  recursive subroutine RTSLayer_jm_deselect_0(this)
    class(RTSLayer), target :: this
    class(Animation), pointer :: j_animation
    class(NullAnimationFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => NullAnimationFactory_jm_getFactoryInstance_0()
        j_animation => jtemp8%jm_getInstance_1(0)
        this%f_rangeAnimation => j_animation
        this%f_sensorRangeAnimation => j_animation
        call this%jm_setSelected_1(.false.)
  end subroutine

  recursive subroutine RTSLayer_jm_setSelected_1(this, j_selected)
    class(RTSLayer), target :: this
    logical, value :: j_selected
        this%f_selected = j_selected
  end subroutine

  recursive function RTSLayer_jm_isSelected_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = this%f_selected
        return
  end function

  recursive function RTSLayer_jm_getPercentComplete_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_percentCompleteP
        return
  end function

  recursive function RTSLayer_jm_getScrollSelectionForm_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(ScrollSelectionForm), pointer :: jresult
        jresult => ScrollSelectionForm_jm_getNullScrollSelectionForm_0()
        return
  end function

  recursive subroutine RTSLayer_jm_initInputProcessors_0(this)
    class(RTSLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call GameInputProcessorUtil_jm_init_1(this%f_inputProcessorArray)
  end subroutine

  recursive subroutine RTSLayer_jm_processBuiltTick_1(this, j_allBinaryLayerManager)
    class(RTSLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
        this%f_animationInterface => this%f_indexedButShouldBeRotationAnimationInterface
  end subroutine

  recursive subroutine RTSLayer_jm_processTick_1(this, j_allBinaryLayerManager)
    class(RTSLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_isCompleted_0()) then
                call this%jm_processBuiltTick_1(j_allBinaryLayerManager)
            else
                call this%jm_build_0()
            end if
  end subroutine

  recursive subroutine RTSLayer_jm_processInput_1(this, j_allBinaryLayerManager)
    class(RTSLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_reload_0(this)
    class(RTSLayer), target :: this
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_onMovement_1(this, j_trackingEvent)
    class(RTSLayer), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_onMovementFound_1(this, j_trackingEvent)
    class(RTSLayer), target :: this
    class(TrackingEvent), target, optional :: j_trackingEvent
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_paint_1(this, j_graphics)
    class(RTSLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(ViewPositionBase), pointer :: j_viewPosition
    integer(4) :: j_viewX
    integer(4) :: j_viewY
    class(Animation), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%MultiPlayerGameLayer%jm_paintFirst_1(j_graphics)
        j_viewPosition => this%jm_getViewPosition_0()
        j_viewX = j_viewPosition%jm_getX_0()
        j_viewY = j_viewPosition%jm_getY_0()
        jtemp9 => this%jm_getAnimationInterface_0()
        call jtemp9%jm_paintXY_3(j_graphics, j_viewX, j_viewY)
  end subroutine

  recursive subroutine RTSLayer_jm_damage_2(this, j_damage, j_damageType)
    class(RTSLayer), target :: this
    integer(4), value :: j_damage
    integer(4), value :: j_damageType
    continue
  end subroutine

  recursive function RTSLayer_jm_getSourceId_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = RTSLayer_jstatic_id()
        return
  end function

  recursive subroutine RTSLayer_jm_downgrade_0(this)
    class(RTSLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_rtsLayerUtil%jm_downgrade_1(this)
  end subroutine

  recursive subroutine RTSLayer_jm_upgrade_0(this)
    class(RTSLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_rtsLayerUtil%jm_upgrade_1(this)
  end subroutine

  recursive function RTSLayer_jm_isCompleted_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        if ((this%f_hackVerticleBuild < this%f_BUILD_VALUE)) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive subroutine RTSLayer_jm_build_0(this)
    class(RTSLayer), target :: this
    class(SelectionHudPaintable), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_buildFrameTimeHelper%jm_isTimeTNT_0()) then
            this%f_animationInterface => this%f_buildAnimationInterface
            call this%f_verticleBuildAnimationInterface%jm_nextFrame_0()
            this%f_hackVerticleBuild = this%f_hackVerticleBuild + 1
        end if
        this%f_percentCompleteP = ((100 * this%f_hackVerticleBuild) / this%f_BUILD_VALUE)
        jtemp10 => this%jm_getHudPaintable_0()
        call jtemp10%jm_updateInfo_0()
  end subroutine

  recursive function RTSLayer_jm_isSelfUpgradeable_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RTSLayer_jm_getCost_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_rtsLayerUtil%jm_getCost_1(this)
        return
  end function

  recursive function RTSLayer_jm_getDowngradeCost_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_rtsLayerUtil%jm_getDowngradeCost_1(this)
        return
  end function

  recursive function RTSLayer_jm_getUpgradeCost_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_rtsLayerUtil%jm_getUpgradeCost_1(this)
        return
  end function

  recursive function RTSLayer_jm_isUpgradeable_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        if ((this%jm_getLevel_0() < this%jm_getMaxLevel_0())) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function RTSLayer_jm_isDowngradeable_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        if ((this%jm_getLevel_0() > 1)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function RTSLayer_jm_getLevel_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_level
        return
  end function

  recursive subroutine RTSLayer_jm_setLevel_1(this, j_level)
    class(RTSLayer), target :: this
    integer(4), value :: j_level
        this%f_level = j_level
  end subroutine

  recursive function RTSLayer_jm_getVerticleBuildAnimationInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(Animation), pointer :: jresult
        jresult => this%f_verticleBuildAnimationInterface
        return
  end function

  recursive function RTSLayer_jm_getAnimationInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(Animation), pointer :: jresult
        jresult => this%f_animationInterface
        return
  end function

  recursive subroutine RTSLayer_jm_setAnimationInterface_1(this, j_animationInterface)
    class(RTSLayer), target :: this
    class(Animation), target, optional :: j_animationInterface
        this%f_animationInterface => j_animationInterface
  end subroutine

  recursive subroutine RTSLayer_jm_setTarget_1(this, j_targetGameLayer)
    class(RTSLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_targetGameLayer
    integer(4) :: j_anotherTargetDistance
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anotherTargetDistance = this%f_layerDistanceUtil%jm_getDistance_2(AllBinaryLayer_jcast(this), AllBinaryLayer_jcast(j_targetGameLayer))
        j_waypointBehaviorBase => this%jm_getWaypointBehavior_0()
        call j_waypointBehaviorBase%jm_setTargetWithDistance_2(PathFindingLayerInterface_jcast(j_targetGameLayer), j_anotherTargetDistance)
  end subroutine

  recursive function RTSLayer_jm_createHudPaintable_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getHudPaintable_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(SelectionHudPaintable), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getMaxLevel_0(this) result(jresult)
    class(RTSLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_maxLevel
        return
  end function

  recursive subroutine RTSLayer_jm_setMaxLevel_1(this, j_maxLevel)
    class(RTSLayer), target :: this
    integer(4), value :: j_maxLevel
        this%f_maxLevel = j_maxLevel
  end subroutine

  recursive function RTSLayer_jm_getHealthInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(Health), pointer :: jresult
        jresult => this%f_healthInterface
        return
  end function

  recursive subroutine RTSLayer_jm_setHealthInterface_1(this, j_healthInterface)
    class(RTSLayer), target :: this
    class(Health), target, optional :: j_healthInterface
        this%f_healthInterface => j_healthInterface
  end subroutine

  recursive function RTSLayer_jm_getRTSFormInput_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(RTSFormInput), pointer :: jresult
        jresult => this%f_rtsFormInput
        return
  end function

  recursive function RTSLayer_jm_isDestroyed_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = this%f_destroyed
        return
  end function

  recursive subroutine RTSLayer_jm_setDestroyed_1(this, j_destroyed)
    class(RTSLayer), target :: this
    logical, value :: j_destroyed
    class(BasicLayerProcessor), pointer :: jtemp11
    class(ViewPositionEventHandler), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_destroyed = j_destroyed
        if (this%jm_isDestroyed_0()) then
            jtemp11 => DestroyedLayerProcessor_jm_getInstance_0()
            call jtemp11%jm_add_1(this)
            jtemp12 => ViewPositionEventHandler_jm_getInstance_0()
            call jtemp12%jm_removeListener_1(this)
        end if
  end subroutine

  recursive function RTSLayer_jm_getEndGeographicMapCellPositionList_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_geographicMapCellPositionAreaBase%jm_getOccupyingGeographicMapCellPositionList_0()
        return
  end function

  recursive function RTSLayer_jm_getGeographicMapCellPositionArea_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
        jresult => this%f_geographicMapCellPositionAreaBase
        return
  end function

  recursive function RTSLayer_jm_shouldHandleStartSameAsEnd_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive subroutine RTSLayer_jm_handleCost_1(this, j_ownerLayer)
    class(RTSLayer), target :: this
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    continue
  end subroutine

  recursive function RTSLayer_jm_getWaypointBehavior_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(WaypointBehaviorBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getParentLayer_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getRTSLayer2LogHelper_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(RTSLayer2LogHelper), pointer :: jresult
        jresult => this%f_rtsLayer2LogHelper
        return
  end function

  recursive function RTSLayer_jm_getWaypointLogHelper_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(WaypointLogHelper), pointer :: jresult
        jresult => this%f_waypointLogHelperP
        return
  end function

  recursive function RTSLayer_jm_getWaypoint2LogHelper_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(Waypoint2LogHelper), pointer :: jresult
        jresult => this%f_waypoint2LogHelperP
        return
  end function

  recursive function RTSLayer_jm_getWaypointRunnableLogHelper_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(WaypointRunnableLogHelper), pointer :: jresult
        jresult => this%f_waypointRunnableLogHelperP
        return
  end function

  recursive function RTSLayer_jm_shouldAddWaypointFromBuilding_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function RTSLayer_jm_getCaptionAnimationHelper_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(CaptionAnimationHelperBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_isShowMoreCaptionStates_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = this%f_showMoreCaptionStates
        return
  end function

  recursive subroutine RTSLayer_jm_init_2(this, j_geographicMapCellHistory, j_geographicMapCellPositionBasicArrayList)
    class(RTSLayer), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionBasicArrayList
    continue
  end subroutine

  recursive function RTSLayer_jm_getCurrentGeographicMapCellPosition_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getTopLeftGeographicMapCellPosition_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_getMoveOutOfBuildAreaPath_1(this, j_geographicMapCellPosition) result(jresult)
    class(RTSLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine RTSLayer_jm_setClosestGeographicMapCellHistory_1(this, j_pathsList)
    class(RTSLayer), target :: this
    class(BasicArrayList), target, optional :: j_pathsList
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_teleportTo_1(this, j_geographicMapCellPosition)
    class(RTSLayer), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_setLoad_1(this, j_resource)
    class(RTSLayer), target :: this
    integer(4), value :: j_resource
    continue
  end subroutine

  recursive function RTSLayer_jm_getSurroundingGeographicMapCellPositionList_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine RTSLayer_jm_trackTo_1(this, j_reason)
    class(RTSLayer), target :: this
    character(len=*), intent(in) :: j_reason
    continue
  end subroutine

  recursive subroutine RTSLayer_jm_trackToDXY_2(this, j_dx, j_dy)
    class(RTSLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    continue
  end subroutine

  recursive function RTSLayer_jm_isWaypointListEmptyOrOnlyTargets_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function RTSLayer_jm_getTrackingEvent_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(TrackingEvent), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function RTSLayer_jm_buildingChase_2(this, j_allbinaryLayer, j_cellPosition) result(jresult)
    class(RTSLayer), target :: this
    class(AllBinaryLayer), target, optional :: j_allbinaryLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine RTSLayer_jm_allStop_0(this)
    class(RTSLayer), target :: this
    continue
  end subroutine

  recursive function RTSLayer_jm_getMinStaticType_0() result(jresult)
    integer(4) :: jresult
        jresult = 1
        return
  end function

  recursive function RTSLayer_jm_getMaxStaticType_0() result(jresult)
    integer(4) :: jresult
        jresult = 4
        return
  end function

  recursive function RTSLayer_jm_isRTSLayer_1(j_layerInterface) result(jresult)
    class(AllBinaryLayer), target, optional :: j_layerInterface
    logical :: jresult
    logical :: jsc_N94465
        jsc_N94465 = (j_layerInterface%jm_getType_0() >= RTSLayer_jm_getMinStaticType_0())
        if (jsc_N94465) then
            jsc_N94465 = (j_layerInterface%jm_getType_0() <= RTSLayer_jm_getMaxStaticType_0())
        end if
        if (jsc_N94465) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function RTSLayer_jm_implmentsTickableInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RTSLayer_jm_implmentsGameInputInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RTSLayer_jm_getRootName_0(this) result(jresult)
    class(RTSLayer), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_rootName
        return
  end function

  recursive function RTSLayer_jm_getRotationAnimationInterface_0(this) result(jresult)
    class(RTSLayer), target :: this
    class(RotationAnimation), pointer :: jresult
        jresult => RotationAnimation_jcast(this%f_indexedButShouldBeRotationAnimationInterface)
        return
  end function

  recursive subroutine RTSLayer_jm_setFrame_1(this, j_index)
    class(RTSLayer), target :: this
    integer(4), value :: j_index
    class(RotationAnimation), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => this%jm_getRotationAnimationInterface_0()
        call jtemp13%jm_setFrame_1(j_index)
  end subroutine

  recursive subroutine RTSLayer_jm_setRotationAnimationInterface_1(this, j_rotationAnimationInterface)
    class(RTSLayer), target :: this
    class(RotationAnimation), target, optional :: j_rotationAnimationInterface
        this%f_indexedButShouldBeRotationAnimationInterface => j_rotationAnimationInterface
  end subroutine
end module RTSLayer_m

