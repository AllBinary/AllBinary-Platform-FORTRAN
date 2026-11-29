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
! package org.allbinary.game.layer.waypoint
module Waypoint2SelectedLogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  use WaypointBehaviorBase_m
  use CollidableDestroyableDamageableLayer_m
  use LogUtil_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use PositionStrings_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use Waypoint2LogHelper_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(Waypoint2LogHelper) :: Waypoint2SelectedLogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(PositionStrings), pointer :: f_positionStrings => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    character(len=:), allocatable :: f_ENEMY_POSSIBLE_TARGET
    character(len=:), allocatable :: f_CLOSE_RANGE
    character(len=:), allocatable :: f_SENSOR_RANGE
    character(len=:), allocatable :: f_ONLY_TARGETS
    character(len=:), allocatable :: f_SHORTER_THAN_CURRENT_TARGET_DISTANCE
    character(len=:), allocatable :: f_CURRENT_TARGET_DESTROYED
    character(len=:), allocatable :: f_CURRENT_TARGET_NOT_AVAILABLE
    character(len=:), allocatable :: f_PROCESS_POSSIBLE_TARGET
  contains
    procedure :: jm_initRange_3 => Waypoint2SelectedLogHelper_jm_initRange_3
    procedure :: jm_processPossibleTarget_6 => Waypoint2SelectedLogHelper_jm_processPossibleTarget_6
    procedure :: jm_processSetTarget_4 => Waypoint2SelectedLogHelper_jm_processSetTarget_4
    procedure :: jm_processPossibleTargetCloser_4 => Waypoint2SelectedLogHelper_jm_processPossibleTargetCloser_4
    procedure :: jm_setTarget_4 => Waypoint2SelectedLogHelper_jm_setTarget_4
    procedure :: jm_setTargetPath_1 => Waypoint2SelectedLogHelper_jm_setTargetPath_1
    procedure :: jm_setTargetPathIgnoreNewPath_2 => Waypoint2SelectedLogHelper_jm_setTargetPathIgnoreNewPath_2
    procedure :: jm_processWaypoint_4 => Waypoint2SelectedLogHelper_jm_processWaypoint_4
    procedure :: jm_processWaypointTracked_2 => Waypoint2SelectedLogHelper_jm_processWaypointTracked_2
    procedure :: jm_processWaypointTrackedVisit_2 => Waypoint2SelectedLogHelper_jm_processWaypointTrackedVisit_2
    procedure :: jm_processWaypointTrackedWithoutProgress_2 => Waypoint2SelectedLogHelper_jm_processWaypointTrackedWi_aabd168b
    procedure :: jm_wander_1 => Waypoint2SelectedLogHelper_jm_wander_1
    procedure :: jm_targetDestroyed_1 => Waypoint2SelectedLogHelper_jm_targetDestroyed_1
    procedure :: jm_processTargeting_3 => Waypoint2SelectedLogHelper_jm_processTargeting_3
    procedure :: jm_processTargetingNonWayPoint_3 => Waypoint2SelectedLogHelper_jm_processTargetingNonWayPoint_3
    procedure :: jm_removeWaypoint_4 => Waypoint2SelectedLogHelper_jm_removeWaypoint_4
    procedure :: jm_removeWaypointList_3 => Waypoint2SelectedLogHelper_jm_removeWaypointList_3
    procedure :: jm_removeWaypointClear_1 => Waypoint2SelectedLogHelper_jm_removeWaypointClear_1
    procedure :: jm_clearTarget_1 => Waypoint2SelectedLogHelper_jm_clearTarget_1
    procedure :: jm_addWaypointFromUser_2 => Waypoint2SelectedLogHelper_jm_addWaypointFromUser_2
    procedure :: jm_targetMovedSoRetarget_1 => Waypoint2SelectedLogHelper_jm_targetMovedSoRetarget_1
  end type

  class(Waypoint2SelectedLogHelper), pointer, save :: Waypoint2SelectedLogHelper_jcell_instanceC => null()
  logical, save :: Waypoint2SelectedLogHelper_jset_instanceC = .false.

contains

  function Waypoint2SelectedLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Waypoint2SelectedLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Waypoint2SelectedLogHelper)
      jresult => object
    end select
  end function

  function Waypoint2SelectedLogHelper_jstatic_instanceC() result(jresult)
    class(Waypoint2SelectedLogHelper), pointer :: jresult
    if (.not. Waypoint2SelectedLogHelper_jset_instanceC) then
      Waypoint2SelectedLogHelper_jset_instanceC = .true.
      Waypoint2SelectedLogHelper_jcell_instanceC => Waypoint2SelectedLogHelper_jnew_0()
    end if
    jresult => Waypoint2SelectedLogHelper_jcell_instanceC
  end function

  subroutine Waypoint2SelectedLogHelper_jsetstatic_instanceC(jvalue)
    class(Waypoint2SelectedLogHelper), target, optional :: jvalue
    Waypoint2SelectedLogHelper_jset_instanceC = .true.
    if (present(jvalue)) then
      Waypoint2SelectedLogHelper_jcell_instanceC => jvalue
    else
      Waypoint2SelectedLogHelper_jcell_instanceC => null()
    end if
  end subroutine

  function Waypoint2SelectedLogHelper_jnew_0() result(this)
    class(Waypoint2SelectedLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'Waypoint2SelectedLogHelper'
    this%f_ENEMY_POSSIBLE_TARGET = ''
    this%f_CLOSE_RANGE = ''
    this%f_SENSOR_RANGE = ''
    this%f_ONLY_TARGETS = ''
    this%f_SHORTER_THAN_CURRENT_TARGET_DISTANCE = ''
    this%f_CURRENT_TARGET_DESTROYED = ''
    this%f_CURRENT_TARGET_NOT_AVAILABLE = ''
    this%f_PROCESS_POSSIBLE_TARGET = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_positionStrings => PositionStrings_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_ENEMY_POSSIBLE_TARGET = ' Enemy Possible Target: '
    this%f_CLOSE_RANGE = 'closeRange: '
    this%f_SENSOR_RANGE = ' sensorRange: '
    this%f_ONLY_TARGETS = ' Only Targets: '
    this%f_SHORTER_THAN_CURRENT_TARGET_DISTANCE = ' isShorterThanCurrentTargetDistance: '
    this%f_CURRENT_TARGET_DESTROYED = ' isCurrentTargetDestroyed: '
    this%f_CURRENT_TARGET_NOT_AVAILABLE = ' isCurrentTargetNotAvailable: '
    this%f_PROCESS_POSSIBLE_TARGET = 'selected: processPossibleTarget1'
  end function

  recursive function Waypoint2SelectedLogHelper_jm_getInstance_0() result(jresult)
    class(Waypoint2LogHelper), pointer :: jresult
        jresult => Waypoint2SelectedLogHelper_jstatic_instanceC()
        return
  end function

  recursive subroutine Waypoint2SelectedLogHelper_jm_initRange_3(this, j_associatedAdvancedRTSGameLayer, j_closeRange, j_sensorRange)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_closeRange
    integer(4), value :: j_sensorRange
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_CLOSE_RANGE)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_closeRange)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SENSOR_RANGE)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_sensorRange)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: initRange')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processPossibleTarget_6(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance, j_isShorterThanCurrentTargetDistance, j_isCurrentTargetDestroyed)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    logical, value :: j_isShorterThanCurrentTargetDistance
    logical, value :: j_isCurrentTargetDestroyed
    class(StringMaker), pointer :: j_stringBuffer
    logical :: jsc_N74469
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N74469 = j_unitWaypointBehavior2%jm_isWaypointListEmptyOrOnlyTargets_0()
        if (jsc_N74469) then
            jsc_N74469 = j_unitWaypointBehavior2%jm_isInSensorRange_2(CollidableDestroyableDamageableLayer_jcast(j_layerInterface), j_anotherTargetDistance)
        end if
        if (jsc_N74469) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_ONLY_TARGETS)
            jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_unitWaypointBehavior2%jm_isWaypointListEmptyOrOnlyTargets_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_isShorterThanCurrentTargetDistance)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_CURRENT_TARGET_DESTROYED)
            jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_isCurrentTargetDestroyed)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_CURRENT_TARGET_NOT_AVAILABLE)
            jdiscardRef => j_stringBuffer%jm_appendboolean_1(((.not. associated(j_unitWaypointBehavior2%jm_getCurrentTargetLayerInterface_0()))))
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_PROCESS_POSSIBLE_TARGET)
        end if
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processSetTarget_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getCurrentTargetingStateString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_ENEMY_POSSIBLE_TARGET)
        jdiscardRef => j_stringBuffer%jm_append_1(j_layerInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' anotherTargetDistance: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_anotherTargetDistance)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processPossibleTarget2')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processPossibleTargetCloser_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getCurrentTargetingStateString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_ENEMY_POSSIBLE_TARGET)
        jdiscardRef => j_stringBuffer%jm_append_1(j_layerInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' anotherTargetDistance: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_anotherTargetDistance)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processPossibleTarget3')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_setTarget_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_layerInterface, j_anotherTargetDistance)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_layerInterface
    integer(4), value :: j_anotherTargetDistance
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' targeting: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_layerInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' at: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_anotherTargetDistance)
        jdiscardRef => j_stringBuffer%jm_append_1(' instead of: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getCurrentTargetingStateString_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: setTarget')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_setTargetPath_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Target Destroyed', this, 'selected: setTargetPath')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_setTargetPathIgnoreNewPath_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(StringMaker), pointer :: j_stringBuffer
    class(CollidableDestroyableDamageableLayer), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Set Path To Target: ')
        jtemp1 => j_unitWaypointBehavior2%jm_getCurrentTargetLayerInterface_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_unitWaypointBehavior2%jm_getCurrentTargetLayerInterface_0()))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: setTargetPath')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_targetLayer, j_size)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_targetLayer
    integer(4), value :: j_size
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Size: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_size)
        jdiscardRef => j_stringBuffer%jm_append_1(' Waypoint: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_targetLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Target: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_unitWaypointBehavior2%jm_getCurrentTargetLayerInterface_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' isTrackingWaypoint: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_unitWaypointBehavior2%jm_isTrackingWaypoint_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' WaypointOverridesAttacking: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_unitWaypointBehavior2%jm_isWaypointOverridesAttacking_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processWaypointTracked_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(StringMaker), pointer :: j_stringBuffer
    class(GeographicMapCellHistory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' currentPathGeographicMapCellPosition: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_unitWaypointBehavior2%jm_getCurrentPathGeographicMapCellPosition_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' nextUnvisitedPathGeographicMapCellPosition: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_unitWaypointBehavior2%jm_getNextUnvisitedPathGeographicMapCellPosition_0()))
        jdiscardRef => j_stringBuffer%jm_append_1(' Tracked: ')
        jtemp2 => j_unitWaypointBehavior2%jm_getCurrentGeographicMapCellHistory_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(jtemp2%jm_getTracked_0()))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processWaypointTrackedVisit_2(this, j_associatedAdvancedRTSGameLayer, j_geographicMapCellPosition)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Visited: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_geographicMapCellPosition))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processWaypointTrackedWi_aabd168b(this, j_associatedAdvancedRTSGameLayer, j_reason)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    character(len=*), intent(in) :: j_reason
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StringMaker_jnew_0()
        jtemp4 => jtemp5%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp3 => jtemp4%jm_append_1(j_reason)
        call this%f_logUtil%jm_putF_3(jtemp3%jm_toString_0(), this, 'turnTo')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_wander_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(j_associatedAdvancedRTSGameLayer%jm_getName_0(), this, 'wander')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_targetDestroyed_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => StringMaker_jnew_0()
        jtemp7 => jtemp8%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp6 => jtemp7%jm_append_1(' Target Destroyed')
        call this%f_logUtil%jm_putF_3(jtemp6%jm_toString_0(), this, 'selected: processTargeting')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processTargeting_3(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DX_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dx)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DY_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dy)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processTargeting')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_processTargetingNonWayPoint_3(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Targeting Non Waypoint ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DX_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dx)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DY_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dy)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: processTargeting')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_removeWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_waypointLayer, j_reason)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(PathFindingLayerInterface), target, optional :: j_waypointLayer
    character(len=*), intent(in) :: j_reason
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' remove: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_waypointLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' because: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_reason)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: removeWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_removeWaypointList_3(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior2, j_list)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior2
    class(BasicArrayList), target, optional :: j_list
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_unitWaypointBehavior2%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Waypoints: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_list))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: removeWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_removeWaypointClear_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => StringMaker_jnew_0()
        jtemp10 => jtemp11%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp9 => jtemp10%jm_append_1(' Clearing removed waypoint')
        call this%f_logUtil%jm_putF_3(jtemp9%jm_toString_0(), this, 'selected: removeWaypoint')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_clearTarget_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp14 => StringMaker_jnew_0()
        jtemp13 => jtemp14%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp12 => jtemp13%jm_append_1(' Cleared Target')
        call this%f_logUtil%jm_putF_3(jtemp12%jm_toString_0(), this, 'selected: clearTarget')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_addWaypointFromUser_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingLayerInterface), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Adding Waypoint to Selected: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_advancedRTSGameLayer%jm_getName_0())
        if (associated(j_advancedRTSGameLayer%jm_getParentLayer_0())) then
            jdiscardRef => j_stringBuffer%jm_append_1(' With Parent: ')
            jtemp15 => j_advancedRTSGameLayer%jm_getParentLayer_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp15%jm_getName_0())
        end if
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: onWaypointEvent')
  end subroutine

  recursive subroutine Waypoint2SelectedLogHelper_jm_targetMovedSoRetarget_1(this, j_associatedAdvancedRTSGameLayer)
    class(Waypoint2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp18 => StringMaker_jnew_0()
        jtemp17 => jtemp18%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp16 => jtemp17%jm_append_1(' - target moved so retargeting')
        call this%f_logUtil%jm_putF_3(jtemp16%jm_toString_0(), this, 'turnTo')
  end subroutine
end module Waypoint2SelectedLogHelper_m

function Waypoint2SelectedLogHelper_jnew_0_jext() result(this)
  use Waypoint2SelectedLogHelper_m, only: JObject, Waypoint2SelectedLogHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => Waypoint2SelectedLogHelper_jnew_0()
end function

