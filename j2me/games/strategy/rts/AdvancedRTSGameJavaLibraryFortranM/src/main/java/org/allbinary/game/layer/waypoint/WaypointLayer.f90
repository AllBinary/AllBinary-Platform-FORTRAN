! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
module WaypointLayer_m
  use JR_m
  use Graphics_m
  use AnimationInterfaceFactoryInterface_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use Health_m
  use Group_m
  use NullRTSFormInputFactory_m
  use AdvancedRTSGameLayer_m
  use AdvancedRTSProperties_m
  use PathFindingLayerInterface_m
  use TileLayerPositionIntoViewPosition_m
  use Rectangle_m
  use AllBinaryLayerManager_m
  use RTSPlayerLayerInterface_m
  use RemoteInfo_m
  use AttackSound_m
  use CollidableWaypointBehavior_m
  use Waypoint_m
  use WaypointCellPositionHistory_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(AdvancedRTSGameLayer) :: WaypointLayer
  contains
    procedure :: jm_construct_1 => WaypointLayer_jm_construct_1
    procedure :: jm_paint_1 => WaypointLayer_jm_paint_1
    procedure :: jm_processTick_1 => WaypointLayer_jm_processTick_1
    procedure :: jm_damage_2 => WaypointLayer_jm_damage_2
    procedure :: jm_getDamage_1 => WaypointLayer_jm_getDamage_1
    procedure :: jm_setDestroyed_1 => WaypointLayer_jm_setDestroyed_1
    procedure :: jm_getType_0 => WaypointLayer_jm_getType_0
    procedure :: jm_isSelfUpgradeable_0 => WaypointLayer_jm_isSelfUpgradeable_0
  end type


contains

  function WaypointLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointLayer)
      jresult => object
    end select
  end function

  recursive function WaypointLayer_jnew_10(j_remoteInfo, j_parentLayer, j_groupInterface, j_rootName, j_name, j_animationInterfaceFactoryInterface, j_proceduralAnimationInterfaceFactoryInterface, j_rectangle, j_x, j_y) result(this)
    class(RemoteInfo), target, optional :: j_remoteInfo
    class(PathFindingLayerInterface), target, optional :: j_parentLayer
    type(JRef) :: j_groupInterface(:)
    character(len=*), intent(in) :: j_rootName
    character(len=*), intent(in) :: j_name
    class(AnimationInterfaceFactoryInterface), target, optional :: j_animationInterfaceFactoryInterface
    class(ProceduralAnimationInterfaceFactoryInterface), target, optional :: j_proceduralAnimationInterfaceFactoryInterface
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(WaypointLayer), pointer :: this
    class(WaypointBehaviorBase), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WaypointLayer'
        continue ! super()
        call this%jm_setCollidableInferface_1(CollidableWaypointBehavior_jnew_1(.true.))
        jtemp1 => this%jm_getWaypointBehavior_0()
        call jtemp1%jm_setWaypoint_1(Waypoint_jnew_2(this, AttackSound_jm_getInstance_0()))
        call this%jm_setAnimationInterface_1(this%f_indexedButShouldBeRotationAnimationInterface)
  end function

  recursive subroutine WaypointLayer_jm_construct_1(this, j_rtsPlayerLayerInterface)
    class(WaypointLayer), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_percentCompleteP = 100
        call this%jm_initVisibility_1(j_rtsPlayerLayerInterface)
  end subroutine

  recursive subroutine WaypointLayer_jm_paint_1(this, j_graphics)
    class(WaypointLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%jm_isVisible_0()) then
            call this%AdvancedRTSGameLayer%jm_paint_1(j_graphics)
        end if
  end subroutine

  recursive subroutine WaypointLayer_jm_processTick_1(this, j_allBinaryLayerManager)
    class(WaypointLayer), target :: this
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
            call this%f_indexedButShouldBeRotationAnimationInterface%jm_nextFrame_0()
  end subroutine

  recursive subroutine WaypointLayer_jm_damage_2(this, j_damage, j_damageType)
    class(WaypointLayer), target :: this
    integer(4), value :: j_damage
    integer(4), value :: j_damageType
    continue
  end subroutine

  recursive function WaypointLayer_jm_getDamage_1(this, j_damageType) result(jresult)
    class(WaypointLayer), target :: this
    integer(4), value :: j_damageType
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive subroutine WaypointLayer_jm_setDestroyed_1(this, j_destroyed)
    class(WaypointLayer), target :: this
    logical, value :: j_destroyed
    class(WaypointCellPositionHistory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AdvancedRTSGameLayer%jm_setDestroyed_1(j_destroyed)
        if (this%jm_isDestroyed_0()) then
            jtemp2 => WaypointCellPositionHistory_jm_getInstance_0()
            call jtemp2%jm_removeLayer_1(this)
        end if
  end subroutine

  recursive function WaypointLayer_jm_getType_0(this) result(jresult)
    class(WaypointLayer), target :: this
    integer(4) :: jresult
        jresult = WaypointLayer_jm_getStaticType_0()
        return
  end function

  recursive function WaypointLayer_jm_getStaticType_0() result(jresult)
    integer(4) :: jresult
        jresult = 4
        return
  end function

  recursive function WaypointLayer_jm_isSelfUpgradeable_0(this) result(jresult)
    class(WaypointLayer), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function
end module WaypointLayer_m

