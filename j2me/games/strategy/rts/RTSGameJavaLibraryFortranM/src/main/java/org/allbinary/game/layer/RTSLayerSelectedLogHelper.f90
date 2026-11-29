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
module RTSLayerSelectedLogHelper_m
  use JR_m
  use LogUtil_m
  use CommonLabels_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use AngleInfo_m
  use NamedAngle_m
  use PositionStrings_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use RTSLayerLogHelper_m
  use PathFindingLayerInterface_m
  use AngleIncrementInfo_m
  implicit none

  type, extends(RTSLayerLogHelper) :: RTSLayerSelectedLogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(PositionStrings), pointer :: f_positionStrings => null()
    character(len=:), allocatable :: f_TRACKTO_TURNTO
  contains
    procedure :: jm_setClosestGeographicMapCellHistory_2 => RTSLayerSelectedLogHelper_jm_setClosestGeographicMapCe_873714eb
    procedure :: jm_trackTo_5 => RTSLayerSelectedLogHelper_jm_trackTo_5
    procedure :: jm_turnTo_8 => RTSLayerSelectedLogHelper_jm_turnTo_8
    procedure :: jm_doneMoving_1 => RTSLayerSelectedLogHelper_jm_doneMoving_1
    procedure :: jm_closeEnough_1 => RTSLayerSelectedLogHelper_jm_closeEnough_1
    procedure :: jm_movingLeft_1 => RTSLayerSelectedLogHelper_jm_movingLeft_1
    procedure :: jm_movingRight_1 => RTSLayerSelectedLogHelper_jm_movingRight_1
    procedure :: jm_movingUp_1 => RTSLayerSelectedLogHelper_jm_movingUp_1
    procedure :: jm_movingDown_1 => RTSLayerSelectedLogHelper_jm_movingDown_1
    procedure :: jm_currentMoveEnded_1 => RTSLayerSelectedLogHelper_jm_currentMoveEnded_1
    procedure :: jm_evade_1 => RTSLayerSelectedLogHelper_jm_evade_1
    procedure :: jm_rotateLeft_1 => RTSLayerSelectedLogHelper_jm_rotateLeft_1
    procedure :: jm_rotateRight_1 => RTSLayerSelectedLogHelper_jm_rotateRight_1
    procedure :: jm_handle_2 => RTSLayerSelectedLogHelper_jm_handle_2
    procedure :: jm_noRotation_1 => RTSLayerSelectedLogHelper_jm_noRotation_1
    procedure :: jm_notOnPath_4 => RTSLayerSelectedLogHelper_jm_notOnPath_4
  end type

  class(RTSLayerSelectedLogHelper), pointer, save :: RTSLayerSelectedLogHelper_jcell_instanceC => null()
  logical, save :: RTSLayerSelectedLogHelper_jset_instanceC = .false.

contains

  function RTSLayerSelectedLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerSelectedLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerSelectedLogHelper)
      jresult => object
    end select
  end function

  function RTSLayerSelectedLogHelper_jstatic_instanceC() result(jresult)
    class(RTSLayerSelectedLogHelper), pointer :: jresult
    if (.not. RTSLayerSelectedLogHelper_jset_instanceC) then
      RTSLayerSelectedLogHelper_jset_instanceC = .true.
      RTSLayerSelectedLogHelper_jcell_instanceC => RTSLayerSelectedLogHelper_jnew_0()
    end if
    jresult => RTSLayerSelectedLogHelper_jcell_instanceC
  end function

  subroutine RTSLayerSelectedLogHelper_jsetstatic_instanceC(jvalue)
    class(RTSLayerSelectedLogHelper), target, optional :: jvalue
    RTSLayerSelectedLogHelper_jset_instanceC = .true.
    if (present(jvalue)) then
      RTSLayerSelectedLogHelper_jcell_instanceC => jvalue
    else
      RTSLayerSelectedLogHelper_jcell_instanceC => null()
    end if
  end subroutine

  function RTSLayerSelectedLogHelper_jnew_0() result(this)
    class(RTSLayerSelectedLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerSelectedLogHelper'
    this%f_TRACKTO_TURNTO = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_positionStrings => PositionStrings_jm_getInstance_0()
    this%f_TRACKTO_TURNTO = 'trackTo:turnTo'
  end function

  recursive function RTSLayerSelectedLogHelper_jm_getInstance_0() result(jresult)
    class(RTSLayerSelectedLogHelper), pointer :: jresult
        jresult => RTSLayerSelectedLogHelper_jstatic_instanceC()
        return
  end function

  recursive subroutine RTSLayerSelectedLogHelper_jm_setClosestGeographicMapCe_873714eb(this, j_associatedAdvancedRTSGameLayer, j_pathsList)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(BasicArrayList), target, optional :: j_pathsList
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonLabels), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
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
        jtemp1 => CommonLabels_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_START)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_pathsList%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' -> ')
        jtemp2 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%jm_toString_1(j_pathsList))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: setClosestGeographicMapCellHistory')
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_trackTo_5(this, j_associatedAdvancedRTSGameLayer, j_nextUnvisitedPathGeographicMapCellPosition, j_dx, j_dy, j_reason)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellPosition), target, optional :: j_nextUnvisitedPathGeographicMapCellPosition
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    character(len=*), intent(in) :: j_reason
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: jtemp3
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
        jtemp3 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%jm_toString_1(j_nextUnvisitedPathGeographicMapCellPosition))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DX_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dx)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DY_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dy)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_reason)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'selected: trackTo')
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_turnTo_8(this, j_associatedAdvancedRTSGameLayer, j_dx, j_dy, j_angleInfo, j_angle, j_movementAngle, j_evading, j_targetAngle)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_angle
    class(NamedAngle), target, optional :: j_movementAngle
    logical, value :: j_evading
    integer(4), value :: j_targetAngle
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_angleIncrement
    class(AngleIncrementInfo), pointer :: jtemp4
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
        jdiscardRef => j_stringBuffer%jm_append_1(' steering - ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DX_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dx)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_positionStrings%f_DY_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_dy)
        jdiscardRef => j_stringBuffer%jm_append_1(' angle: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_angle)
        jdiscardRef => j_stringBuffer%jm_append_1(' movementAngle: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_movementAngle%f_name)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_FORWARD_SLASH)
        jdiscardRef => j_stringBuffer%jm_appendshort_1(j_movementAngle%jm_getValue_0())
        if (present(j_angleInfo)) then
            jtemp4 => j_angleInfo%jm_getAngleIncrementInfo_0()
            j_angleIncrement = jtemp4%jm_getAngleIncrement_0()
            jdiscardRef => j_stringBuffer%jm_append_1(' angleIncrement: ')
            jdiscardRef => j_stringBuffer%jm_appendshort_1(j_angleIncrement)
        end if
        jdiscardRef => j_stringBuffer%jm_append_1(' Evading: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_evading)
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_doneMoving_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StringMaker_jnew_0()
        jtemp6 => jtemp7%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp5 => jtemp6%jm_append_1(' steering - done moving 0,0')
        call this%f_logUtil%jm_putF_3(jtemp5%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_closeEnough_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StringMaker_jnew_0()
        jtemp9 => jtemp10%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp8 => jtemp9%jm_append_1(' steering - close enough')
        call this%f_logUtil%jm_putF_3(jtemp8%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_movingLeft_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => StringMaker_jnew_0()
        jtemp12 => jtemp13%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp11 => jtemp12%jm_append_1(' steering - allow movingLeft')
        call this%f_logUtil%jm_putF_3(jtemp11%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_movingRight_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => StringMaker_jnew_0()
        jtemp15 => jtemp16%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp14 => jtemp15%jm_append_1(' steering - allow movingRight')
        call this%f_logUtil%jm_putF_3(jtemp14%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_movingUp_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp19 => StringMaker_jnew_0()
        jtemp18 => jtemp19%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp17 => jtemp18%jm_append_1(' steering - allow movingUp')
        call this%f_logUtil%jm_putF_3(jtemp17%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_movingDown_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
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
        jtemp22 => StringMaker_jnew_0()
        jtemp21 => jtemp22%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp20 => jtemp21%jm_append_1(' steering - allow movingDown')
        call this%f_logUtil%jm_putF_3(jtemp20%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_currentMoveEnded_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp25 => StringMaker_jnew_0()
        jtemp24 => jtemp25%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp23 => jtemp24%jm_append_1(' steering - correct angle, but movement not needed for current deltas so reseting movement angle')
        call this%f_logUtil%jm_putF_3(jtemp23%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_evade_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp28 => StringMaker_jnew_0()
        jtemp27 => jtemp28%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp26 => jtemp27%jm_append_1(' steering - evade')
        call this%f_logUtil%jm_putF_3(jtemp26%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_rotateLeft_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp31 => StringMaker_jnew_0()
        jtemp30 => jtemp31%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp29 => jtemp30%jm_append_1(' steering - rotating left')
        call this%f_logUtil%jm_putF_3(jtemp29%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_rotateRight_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp34 => StringMaker_jnew_0()
        jtemp33 => jtemp34%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp32 => jtemp33%jm_append_1(' steering - rotating right')
        call this%f_logUtil%jm_putF_3(jtemp32%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_handle_2(this, j_associatedAdvancedRTSGameLayer, j_movementAngle)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(NamedAngle), target, optional :: j_movementAngle
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp40 => StringMaker_jnew_0()
        jtemp39 => jtemp40%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp38 => jtemp39%jm_append_1(' steering - movementAngle: ')
        jtemp37 => jtemp38%jm_append_1(j_movementAngle%f_name)
        jtemp36 => jtemp37%jm_append_1(this%f_commonSeps%f_FORWARD_SLASH)
        jtemp35 => jtemp36%jm_appendshort_1(j_movementAngle%jm_getValue_0())
        call this%f_logUtil%jm_putF_3(jtemp35%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_noRotation_1(this, j_associatedAdvancedRTSGameLayer)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(StringMaker), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp43 => StringMaker_jnew_0()
        jtemp42 => jtemp43%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp41 => jtemp42%jm_append_1(' steering - Do not rotate')
        call this%f_logUtil%jm_putF_3(jtemp41%jm_toString_0(), this, this%f_TRACKTO_TURNTO)
  end subroutine

  recursive subroutine RTSLayerSelectedLogHelper_jm_notOnPath_4(this, j_associatedAdvancedRTSGameLayer, j_geographicMapCellHistory, j_currentGeographicMapCellPosition, j_pathList)
    class(RTSLayerSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_associatedAdvancedRTSGameLayer
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(GeographicMapCellPosition), target, optional :: j_currentGeographicMapCellPosition
    class(BasicArrayList), target, optional :: j_pathList
    class(StringUtil), pointer :: j_stringUtil
    class(StringMaker), pointer :: jtemp44
    class(StringMaker), pointer :: jtemp45
    class(StringMaker), pointer :: jtemp46
    class(StringMaker), pointer :: jtemp47
    class(StringMaker), pointer :: jtemp48
    class(StringMaker), pointer :: jtemp49
    class(StringMaker), pointer :: jtemp50
    class(StringMaker), pointer :: jtemp51
    class(CommonSeps), pointer :: jtemp52
    class(CommonSeps), pointer :: jtemp53
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        jtemp52 => CommonSeps_jm_getInstance_0()
        jtemp51 => StringMaker_jnew_0()
        jtemp50 => jtemp51%jm_append_1(j_associatedAdvancedRTSGameLayer%jm_getName_0())
        jtemp53 => CommonSeps_jm_getInstance_0()
        jtemp49 => jtemp50%jm_append_1(jtemp52%f_SPACE)
        jtemp48 => jtemp49%jm_appendint_1(j_geographicMapCellHistory%jm_getTotalVisited_0())
        jtemp47 => jtemp48%jm_append_1(jtemp53%f_SPACE)
        jtemp46 => jtemp47%jm_append_1(j_stringUtil%jm_toString_1(j_currentGeographicMapCellPosition))
        jtemp45 => jtemp46%jm_append_1(' - trying to move but not on path: ')
        jtemp44 => jtemp45%jm_append_1(j_stringUtil%jm_toString_1(j_pathList))
        call this%f_logUtil%jm_putF_3(jtemp44%jm_toString_0(), this, 'turnTo')
  end subroutine
end module RTSLayerSelectedLogHelper_m

function RTSLayerSelectedLogHelper_jnew_0_jext() result(this)
  use RTSLayerSelectedLogHelper_m, only: JObject, RTSLayerSelectedLogHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RTSLayerSelectedLogHelper_jnew_0()
end function

