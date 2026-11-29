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
module RTSLayer2LogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(JObject) :: RTSLayer2LogHelper
  contains
    procedure :: jm_steeringUp_1 => RTSLayer2LogHelper_jm_steeringUp_1
    procedure :: jm_steeringFireOrStop_1 => RTSLayer2LogHelper_jm_steeringFireOrStop_1
    procedure :: jm_buildingAbove_1 => RTSLayer2LogHelper_jm_buildingAbove_1
    procedure :: jm_buildingChaseLeft_2 => RTSLayer2LogHelper_jm_buildingChaseLeft_2
    procedure :: jm_buildingChaseRight_2 => RTSLayer2LogHelper_jm_buildingChaseRight_2
    procedure :: jm_buildingDown_1 => RTSLayer2LogHelper_jm_buildingDown_1
    procedure :: jm_buildingChaseDown_2 => RTSLayer2LogHelper_jm_buildingChaseDown_2
    procedure :: jm_buildingChaseUp_2 => RTSLayer2LogHelper_jm_buildingChaseUp_2
    procedure :: jm_buildingLeft_0 => RTSLayer2LogHelper_jm_buildingLeft_0
    procedure :: jm_buildingRight_0 => RTSLayer2LogHelper_jm_buildingRight_0
  end type

  class(RTSLayer2LogHelper), pointer, save :: RTSLayer2LogHelper_jcell_instance => null()
  logical, save :: RTSLayer2LogHelper_jset_instance = .false.

contains

  function RTSLayer2LogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayer2LogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayer2LogHelper)
      jresult => object
    end select
  end function

  function RTSLayer2LogHelper_jstatic_instance() result(jresult)
    class(RTSLayer2LogHelper), pointer :: jresult
    if (.not. RTSLayer2LogHelper_jset_instance) then
      RTSLayer2LogHelper_jset_instance = .true.
      RTSLayer2LogHelper_jcell_instance => RTSLayer2LogHelper_jnew_0()
    end if
    jresult => RTSLayer2LogHelper_jcell_instance
  end function

  subroutine RTSLayer2LogHelper_jsetstatic_instance(jvalue)
    class(RTSLayer2LogHelper), target, optional :: jvalue
    RTSLayer2LogHelper_jset_instance = .true.
    if (present(jvalue)) then
      RTSLayer2LogHelper_jcell_instance => jvalue
    else
      RTSLayer2LogHelper_jcell_instance => null()
    end if
  end subroutine

  function RTSLayer2LogHelper_jnew_0() result(this)
    class(RTSLayer2LogHelper), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayer2LogHelper'
  end function

  recursive function RTSLayer2LogHelper_jm_getInstance_0() result(jresult)
    class(RTSLayer2LogHelper), pointer :: jresult
        jresult => RTSLayer2LogHelper_jstatic_instance()
        return
  end function

  recursive subroutine RTSLayer2LogHelper_jm_steeringUp_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_steeringFireOrStop_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingAbove_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingChaseLeft_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingChaseRight_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingDown_1(this, j_pathFindingLayerInterface)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingChaseDown_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingChaseUp_2(this, j_pathFindingLayerInterface, j_angle)
    class(RTSLayer2LogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    integer(4), value :: j_angle
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingLeft_0(this)
    class(RTSLayer2LogHelper), target :: this
    continue
  end subroutine

  recursive subroutine RTSLayer2LogHelper_jm_buildingRight_0(this)
    class(RTSLayer2LogHelper), target :: this
    continue
  end subroutine
end module RTSLayer2LogHelper_m

