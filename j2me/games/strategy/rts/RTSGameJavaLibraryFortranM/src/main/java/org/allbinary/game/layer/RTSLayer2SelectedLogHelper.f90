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
module RTSLayer2SelectedLogHelper_m
  use JR_m
  use LogUtil_m
  use StringMaker_m
  use RTSLayer2LogHelper_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(RTSLayer2LogHelper) :: RTSLayer2SelectedLogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_TRACK_TO_FIRE_OR_MOVE
    character(len=:), allocatable :: f_BUILDING_CHASE
  contains
    procedure :: jm_steeringUp_1 => RTSLayer2SelectedLogHelper_jm_steeringUp_1
    procedure :: jm_steeringFireOrStop_1 => RTSLayer2SelectedLogHelper_jm_steeringFireOrStop_1
    procedure :: jm_buildingAbove_1 => RTSLayer2SelectedLogHelper_jm_buildingAbove_1
    procedure :: jm_buildingChaseLeft_2 => RTSLayer2SelectedLogHelper_jm_buildingChaseLeft_2
    procedure :: jm_buildingChaseRight_2 => RTSLayer2SelectedLogHelper_jm_buildingChaseRight_2
    procedure :: jm_buildingDown_1 => RTSLayer2SelectedLogHelper_jm_buildingDown_1
    procedure :: jm_buildingChaseDown_2 => RTSLayer2SelectedLogHelper_jm_buildingChaseDown_2
    procedure :: jm_buildingChaseUp_2 => RTSLayer2SelectedLogHelper_jm_buildingChaseUp_2
    procedure :: jm_buildingLeft_1 => RTSLayer2SelectedLogHelper_jm_buildingLeft_1
    procedure :: jm_buildingRight_1 => RTSLayer2SelectedLogHelper_jm_buildingRight_1
  end type

  class(RTSLayer2SelectedLogHelper), pointer, save :: RTSLayer2SelectedLogHelper_jcell_instanceC => null()
  logical, save :: RTSLayer2SelectedLogHelper_jset_instanceC = .false.

contains

  function RTSLayer2SelectedLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayer2SelectedLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayer2SelectedLogHelper)
      jresult => object
    end select
  end function

  function RTSLayer2SelectedLogHelper_jstatic_instanceC() result(jresult)
    class(RTSLayer2SelectedLogHelper), pointer :: jresult
    if (.not. RTSLayer2SelectedLogHelper_jset_instanceC) then
      RTSLayer2SelectedLogHelper_jset_instanceC = .true.
      RTSLayer2SelectedLogHelper_jcell_instanceC => RTSLayer2SelectedLogHelper_jnew_0()
    end if
    jresult => RTSLayer2SelectedLogHelper_jcell_instanceC
  end function

  subroutine RTSLayer2SelectedLogHelper_jsetstatic_instanceC(jvalue)
    class(RTSLayer2SelectedLogHelper), target, optional :: jvalue
    RTSLayer2SelectedLogHelper_jset_instanceC = .true.
    if (present(jvalue)) then
      RTSLayer2SelectedLogHelper_jcell_instanceC => jvalue
    else
      RTSLayer2SelectedLogHelper_jcell_instanceC => null()
    end if
  end subroutine

  function RTSLayer2SelectedLogHelper_jnew_0() result(this)
    class(RTSLayer2SelectedLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayer2SelectedLogHelper'
    this%f_TRACK_TO_FIRE_OR_MOVE = ''
    this%f_BUILDING_CHASE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_TRACK_TO_FIRE_OR_MOVE = 'trackTo:fireOrMove'
    this%f_BUILDING_CHASE = 'buildingChase'
  end function

  recursive function RTSLayer2SelectedLogHelper_jm_getInstance_0() result(jresult)
    class(RTSLayer2SelectedLogHelper), pointer :: jresult
        jresult => RTSLayer2SelectedLogHelper_jstatic_instanceC()
        return
  end function

  recursive subroutine RTSLayer2SelectedLogHelper_jm_steeringUp_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StringMaker_jnew_0()
        jtemp2 => jtemp3%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp1 => jtemp2%jm_append_1(' steering - Up')
        call this%f_logUtil%jm_putF_3(jtemp1%jm_toString_0(), this, this%f_TRACK_TO_FIRE_OR_MOVE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_steeringFireOrStop_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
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
        jtemp5 => jtemp6%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp4 => jtemp5%jm_append_1(' steering - Fire/All Stop')
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, this%f_TRACK_TO_FIRE_OR_MOVE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingAbove_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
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
        jtemp8 => jtemp9%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp7 => jtemp8%jm_append_1(' Building Above')
        call this%f_logUtil%jm_putF_3(jtemp7%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingChaseLeft_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    class(StringMaker), pointer :: jtemp10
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
        jtemp12 => jtemp13%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp11 => jtemp12%jm_append_1(' steering - Going Left: ')
        jtemp10 => jtemp11%jm_appendint_1(j_angle)
        call this%f_logUtil%jm_putF_3(jtemp10%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingChaseRight_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => StringMaker_jnew_0()
        jtemp16 => jtemp17%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp15 => jtemp16%jm_append_1(' steering - Going Right: ')
        jtemp14 => jtemp15%jm_appendint_1(j_angle)
        call this%f_logUtil%jm_putF_3(jtemp14%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingDown_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp20 => StringMaker_jnew_0()
        jtemp19 => jtemp20%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp18 => jtemp19%jm_append_1(' Building Below')
        call this%f_logUtil%jm_putF_3(jtemp18%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingChaseDown_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp24 => StringMaker_jnew_0()
        jtemp23 => jtemp24%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp22 => jtemp23%jm_append_1(' steering - Going Down: ')
        jtemp21 => jtemp22%jm_appendint_1(j_angle)
        call this%f_logUtil%jm_putF_3(jtemp21%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingChaseUp_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    class(StringMaker), pointer :: jtemp25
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
        jtemp27 => jtemp28%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp26 => jtemp27%jm_append_1(' steering - Going Up: ')
        jtemp25 => jtemp26%jm_appendint_1(j_angle)
        call this%f_logUtil%jm_putF_3(jtemp25%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingLeft_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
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
        jtemp30 => jtemp31%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp29 => jtemp30%jm_append_1(' Building Left')
        call this%f_logUtil%jm_putF_3(jtemp29%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine

  recursive subroutine RTSLayer2SelectedLogHelper_jm_buildingRight_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2SelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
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
        jtemp33 => jtemp34%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp32 => jtemp33%jm_append_1(' Building Right')
        call this%f_logUtil%jm_putF_3(jtemp32%jm_toString_0(), this, this%f_BUILDING_CHASE)
  end subroutine
end module RTSLayer2SelectedLogHelper_m

function RTSLayer2SelectedLogHelper_jnew_0_jext() result(this)
  use RTSLayer2SelectedLogHelper_m, only: JObject, RTSLayer2SelectedLogHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RTSLayer2SelectedLogHelper_jnew_0()
end function

