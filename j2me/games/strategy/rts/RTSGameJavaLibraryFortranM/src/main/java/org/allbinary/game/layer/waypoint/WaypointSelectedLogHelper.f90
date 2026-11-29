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
module WaypointSelectedLogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  use WaypointBehaviorBase_m
  use CollidableDestroyableDamageableLayer_m
  use LogUtil_m
  use CommonLabels_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use WaypointLogHelper_m
  implicit none

  type, extends(WaypointLogHelper) :: WaypointSelectedLogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(StringUtil), pointer :: f_stringUtil => null()
  contains
    procedure :: jm_onWaypointEvent_2 => WaypointSelectedLogHelper_jm_onWaypointEvent_2
    procedure :: jm_addWaypointFromBuilding_2 => WaypointSelectedLogHelper_jm_addWaypointFromBuilding_2
    procedure :: jm_addWaypointFromBuildingList_3 => WaypointSelectedLogHelper_jm_addWaypointFromBuildingList_3
    procedure :: jm_insertWaypoint_4 => WaypointSelectedLogHelper_jm_insertWaypoint_4
    procedure :: jm_insertWaypointList_5 => WaypointSelectedLogHelper_jm_insertWaypointList_5
    procedure :: jm_setRandomGeographicMapCellHistoryList_2 => WaypointSelectedLogHelper_jm_setRandomGeographicMapCel_f044e3d0
    procedure :: jm_moveAwayFromBuilding_1 => WaypointSelectedLogHelper_jm_moveAwayFromBuilding_1
    procedure :: jm_needToMove_2 => WaypointSelectedLogHelper_jm_needToMove_2
    procedure :: jm_setRandomGeographicMapCellHistory_1 => WaypointSelectedLogHelper_jm_setRandomGeographicMapCel_cd453e11
    procedure :: jm_setCurrentPathGeographicMapCellPosition_3 => WaypointSelectedLogHelper_jm_setCurrentPathGeographicM_ea708f55
    procedure :: jm_setNextUnvisitedPathGeographicMapCellPosition_3 => WaypointSelectedLogHelper_jm_setNextUnvisitedPathGeogr_a74d7030
  end type

  class(WaypointSelectedLogHelper), pointer, save :: WaypointSelectedLogHelper_jcell_instanceC => null()
  logical, save :: WaypointSelectedLogHelper_jset_instanceC = .false.

contains

  function WaypointSelectedLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointSelectedLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointSelectedLogHelper)
      jresult => object
    end select
  end function

  function WaypointSelectedLogHelper_jstatic_instanceC() result(jresult)
    class(WaypointSelectedLogHelper), pointer :: jresult
    if (.not. WaypointSelectedLogHelper_jset_instanceC) then
      WaypointSelectedLogHelper_jset_instanceC = .true.
      WaypointSelectedLogHelper_jcell_instanceC => WaypointSelectedLogHelper_jnew_0()
    end if
    jresult => WaypointSelectedLogHelper_jcell_instanceC
  end function

  subroutine WaypointSelectedLogHelper_jsetstatic_instanceC(jvalue)
    class(WaypointSelectedLogHelper), target, optional :: jvalue
    WaypointSelectedLogHelper_jset_instanceC = .true.
    if (present(jvalue)) then
      WaypointSelectedLogHelper_jcell_instanceC => jvalue
    else
      WaypointSelectedLogHelper_jcell_instanceC => null()
    end if
  end subroutine

  function WaypointSelectedLogHelper_jnew_0() result(this)
    class(WaypointSelectedLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'WaypointSelectedLogHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
  end function

  recursive function WaypointSelectedLogHelper_jm_getInstance_0() result(jresult)
    class(WaypointSelectedLogHelper), pointer :: jresult
        jresult => WaypointSelectedLogHelper_jstatic_instanceC()
        return
  end function

  recursive subroutine WaypointSelectedLogHelper_jm_onWaypointEvent_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingLayerInterface), pointer :: jtemp1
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
        jdiscardRef => j_stringBuffer%jm_append_1(' onWaypointEvent: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_advancedRTSGameLayer%jm_getName_0())
        if (associated(j_advancedRTSGameLayer%jm_getParentLayer_0())) then
            jdiscardRef => j_stringBuffer%jm_append_1(' With Parent: ')
            jtemp1 => j_advancedRTSGameLayer%jm_getParentLayer_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_getName_0())
        end if
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'onWaypointEvent')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_addWaypointFromBuilding_2(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingLayerInterface), pointer :: jtemp2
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
        jdiscardRef => j_stringBuffer%jm_append_1(' Adding Waypoint: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_advancedRTSGameLayer%jm_getName_0())
        if (associated(j_advancedRTSGameLayer%jm_getParentLayer_0())) then
            jdiscardRef => j_stringBuffer%jm_append_1(' With Parent: ')
            jtemp2 => j_advancedRTSGameLayer%jm_getParentLayer_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%jm_getName_0())
        end if
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: onWaypointEvent')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_addWaypointFromBuildingList_3(this, j_associatedAdvancedRTSGameLayer, j_advancedRTSGameLayer, j_list)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(PathFindingLayerInterface), target, optional :: j_advancedRTSGameLayer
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
        jdiscardRef => j_stringBuffer%jm_append_1(' Waypoints: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_list))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: onWaypointEvent')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_insertWaypoint_4(this, j_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, j_waypointName)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    character(len=*), intent(in) :: j_waypointName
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
        jdiscardRef => j_stringBuffer%jm_append_1(j_waypointName)
        jdiscardRef => j_stringBuffer%jm_append_1(' Insert: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_rtsLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' for Waypoint: ')
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: insertWaypoint')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_insertWaypointList_5(this, j_associatedAdvancedRTSGameLayer, j_index, j_rtsLayer, j_waypointName, j_list)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_index
    class(CollidableDestroyableDamageableLayer), target, optional :: j_rtsLayer
    character(len=*), intent(in) :: j_waypointName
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
        jdiscardRef => j_stringBuffer%jm_append_1(j_waypointName)
        jdiscardRef => j_stringBuffer%jm_append_1(' Insert: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_rtsLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Waypoints: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_list))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: insertWaypoint')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_setRandomGeographicMapCel_f044e3d0(this, j_associatedAdvancedRTSGameLayer, j_pathsList)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(BasicArrayList), target, optional :: j_pathsList
    integer(4) :: j_size
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonLabels), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_pathsList%jm_size_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp3 => CommonLabels_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_START)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_size)
        jdiscardRef => j_stringBuffer%jm_append_1(' -> ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_stringUtil%jm_toString_1(j_pathsList))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: setRandomGeographicMapCellHistory')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_moveAwayFromBuilding_1(this, j_associatedAdvancedRTSGameLayer)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StringMaker_jnew_0()
        jtemp5 => jtemp6%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp4 => jtemp5%jm_append_1(' Trying to move away from building')
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, 'selected: moveAwayFromBuilding')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_needToMove_2(this, j_associatedAdvancedRTSGameLayer, j_unitWaypointBehavior)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(WaypointBehaviorBase), target, optional :: j_unitWaypointBehavior
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => StringMaker_jnew_0()
        jtemp8 => jtemp9%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp7 => jtemp8%jm_append_1(j_unitWaypointBehavior%jm_getMovementLogicAsString_0())
        call this%f_logUtil%jm_putF_3(jtemp7%jm_toString_0(), this, 'needToMove')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_setRandomGeographicMapCel_cd453e11(this, j_associatedAdvancedRTSGameLayer)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => StringMaker_jnew_0()
        jtemp11 => jtemp12%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp10 => jtemp11%jm_append_1(' pathsList is null')
        call this%f_logUtil%jm_putF_3(jtemp10%jm_toString_0(), this, 'setRandomGeographicMapCellHistory')
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_setCurrentPathGeographicM_ea708f55(this, j_associatedAdvancedRTSGameLayer, j_existingCurrentPathGeographicMapCellPosition, j_currentPathGeographicMapCellPosition)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_existingCurrentPathGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_currentPathGeographicMapCellPosition
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
        if ((.not. present(j_existingCurrentPathGeographicMapCellPosition))) then
            jtemp16 => StringMaker_jnew_0()
        jtemp15 => jtemp16%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp14 => jtemp15%jm_append_1(' currentPathGeographicMapCellPosition: ')
        jtemp13 => jtemp14%jm_append_1(this%f_stringUtil%jm_toString_1(j_currentPathGeographicMapCellPosition))
        call this%f_logUtil%jm_putF_3(jtemp13%jm_toString_0(), this, 'setCurrentPathGeographicMapCellPosition')
        end if
  end subroutine

  recursive subroutine WaypointSelectedLogHelper_jm_setNextUnvisitedPathGeogr_a74d7030(this, j_associatedAdvancedRTSGameLayer, j_existingNextUnvisitedPathGeographicMapCellPosition, j_nextUnvisitedPathGeographicMapCellPosition)
    class(WaypointSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_existingNextUnvisitedPathGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_nextUnvisitedPathGeographicMapCellPosition
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
        if ((.not. JR_same(j_existingNextUnvisitedPathGeographicMapCellPosition, j_nextUnvisitedPathGeographicMapCellPosition))) then
            jtemp20 => StringMaker_jnew_0()
        jtemp19 => jtemp20%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp18 => jtemp19%jm_append_1(' nextUnvisitedPathGeographicMapCellPosition: ')
        jtemp17 => jtemp18%jm_append_1(this%f_stringUtil%jm_toString_1(j_nextUnvisitedPathGeographicMapCellPosition))
        call this%f_logUtil%jm_putF_3(jtemp17%jm_toString_0(), this, 'setNextUnvisitedPathGeographicMapCellPosition')
        end if
  end subroutine
end module WaypointSelectedLogHelper_m

function WaypointSelectedLogHelper_jnew_0_jext() result(this)
  use WaypointSelectedLogHelper_m, only: JObject, WaypointSelectedLogHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WaypointSelectedLogHelper_jnew_0()
end function

