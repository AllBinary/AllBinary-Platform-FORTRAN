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
! package org.allbinary.game.layer
module RTSLayerLogHelper_m
  use JR_m
  use AngleInfo_m
  use NamedAngle_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(JObject) :: RTSLayerLogHelper
  contains
    procedure :: jm_setClosestGeographicMapCellHistory_2 => RTSLayerLogHelper_jm_setClosestGeographicMapCellHistory_2
    procedure :: jm_trackTo_5 => RTSLayerLogHelper_jm_trackTo_5
    procedure :: jm_turnTo_8 => RTSLayerLogHelper_jm_turnTo_8
    procedure :: jm_doneMoving_1 => RTSLayerLogHelper_jm_doneMoving_1
    procedure :: jm_closeEnough_1 => RTSLayerLogHelper_jm_closeEnough_1
    procedure :: jm_movingLeft_1 => RTSLayerLogHelper_jm_movingLeft_1
    procedure :: jm_movingRight_1 => RTSLayerLogHelper_jm_movingRight_1
    procedure :: jm_movingUp_1 => RTSLayerLogHelper_jm_movingUp_1
    procedure :: jm_movingDown_1 => RTSLayerLogHelper_jm_movingDown_1
    procedure :: jm_currentMoveEnded_1 => RTSLayerLogHelper_jm_currentMoveEnded_1
    procedure :: jm_evade_1 => RTSLayerLogHelper_jm_evade_1
    procedure :: jm_rotateLeft_1 => RTSLayerLogHelper_jm_rotateLeft_1
    procedure :: jm_rotateRight_1 => RTSLayerLogHelper_jm_rotateRight_1
    procedure :: jm_handle_2 => RTSLayerLogHelper_jm_handle_2
    procedure :: jm_noRotation_1 => RTSLayerLogHelper_jm_noRotation_1
    procedure :: jm_notOnPath_4 => RTSLayerLogHelper_jm_notOnPath_4
  end type

  class(RTSLayerLogHelper), pointer, save :: RTSLayerLogHelper_jcell_instance => null()
  logical, save :: RTSLayerLogHelper_jset_instance = .false.

contains

  function RTSLayerLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerLogHelper)
      jresult => object
    end select
  end function

  function RTSLayerLogHelper_jstatic_instance() result(jresult)
    class(RTSLayerLogHelper), pointer :: jresult
    if (.not. RTSLayerLogHelper_jset_instance) then
      RTSLayerLogHelper_jset_instance = .true.
      RTSLayerLogHelper_jcell_instance => RTSLayerLogHelper_jnew_0()
    end if
    jresult => RTSLayerLogHelper_jcell_instance
  end function

  subroutine RTSLayerLogHelper_jsetstatic_instance(jvalue)
    class(RTSLayerLogHelper), target, optional :: jvalue
    RTSLayerLogHelper_jset_instance = .true.
    if (present(jvalue)) then
      RTSLayerLogHelper_jcell_instance => jvalue
    else
      RTSLayerLogHelper_jcell_instance => null()
    end if
  end subroutine

  function RTSLayerLogHelper_jnew_0() result(this)
    class(RTSLayerLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerLogHelper'
  end function

  recursive function RTSLayerLogHelper_jm_getInstance_0() result(jresult)
    class(RTSLayerLogHelper), pointer :: jresult
        jresult => RTSLayerLogHelper_jstatic_instance()
        return
  end function

  recursive subroutine RTSLayerLogHelper_jm_setClosestGeographicMapCellHistory_2(this, j_associatedAdvancedRTSGameLayer, j_pathsList)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(BasicArrayList), target, optional :: j_pathsList
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_trackTo_5(this, j_associatedAdvancedRTSGameLayer, j_nextUnvisitedPathGeographicMapCellPosition, j_dx, j_dy, j_reason)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_nextUnvisitedPathGeographicMapCellPosition
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    character(len=*), intent(in) :: j_reason
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_turnTo_8(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy, j_angleInfo, j_angle, j_movementAngle, j_evading, j_targetAngle)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_angle
    class(NamedAngle), target, optional :: j_movementAngle
    logical, value :: j_evading
    integer(4), value :: j_targetAngle
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_doneMoving_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_closeEnough_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_movingLeft_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_movingRight_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_movingUp_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_movingDown_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_currentMoveEnded_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_evade_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_rotateLeft_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_rotateRight_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_handle_2(this, j_associatedAdvancedRTSGameLayer, j_movementAngle)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(NamedAngle), target, optional :: j_movementAngle
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_noRotation_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    continue
  end subroutine

  recursive subroutine RTSLayerLogHelper_jm_notOnPath_4(this, j_associatedAdvancedRTSGameLayer, j_geographicMapCellHistory, j_currentGeographicMapCellPosition, j_pathList)
    class(RTSLayerLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(GeographicMapCellPosition), target, optional :: j_currentGeographicMapCellPosition
    class(BasicArrayList), target, optional :: j_pathList
    continue
  end subroutine
end module RTSLayerLogHelper_m

