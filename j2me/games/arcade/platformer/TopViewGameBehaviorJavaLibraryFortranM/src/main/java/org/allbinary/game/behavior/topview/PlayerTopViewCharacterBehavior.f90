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
! package org.allbinary.game.behavior.topview
module PlayerTopViewCharacterBehavior_m
  use JR_m
  use Direction_m
  use AllBinaryTiledLayer_m
  use TrackingEventCircularStaticPool_m
  use TrackingEventHandler_m
  use DisplayInfoSingleton_m
  use AllBinaryLayer_m
  use LogUtil_m
  use BasicGeographicMap_m
  use BasicGeographicMapUtil_m
  use GeographicMapCellPosition_m
  use TopViewCharacterBehavior_m
  implicit none

  type, extends(TopViewCharacterBehavior) :: PlayerTopViewCharacterBehavior
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_terrainEvent_6 => PlayerTopViewCharacterBehavior_jm_terrainEvent_6
    procedure :: jm_terrainMove_4 => PlayerTopViewCharacterBehavior_jm_terrainMove_4
    procedure :: jm_moveIfOnScreen_3 => PlayerTopViewCharacterBehavior_jm_moveIfOnScreen_3
    procedure :: jm_isTiledLayerMoveable_3 => PlayerTopViewCharacterBehavior_jm_isTiledLayerMoveable_3
  end type


contains

  function PlayerTopViewCharacterBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PlayerTopViewCharacterBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PlayerTopViewCharacterBehavior)
      jresult => object
    end select
  end function

  function PlayerTopViewCharacterBehavior_jnew_0() result(this)
    class(PlayerTopViewCharacterBehavior), pointer :: this
    allocate(this)
    this%jclass = 'PlayerTopViewCharacterBehavior'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive subroutine PlayerTopViewCharacterBehavior_jm_terrainEvent_6(this, j_layer, j_direction, j_x, j_y, j_geographicMapInterfaceArray, j_geographicMapCellPosition)
    class(PlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    class(Direction), target, optional :: j_direction
    integer(4), value :: j_x
    integer(4), value :: j_y
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(TrackingEventHandler), pointer :: jtemp1
    class(TrackingEventCircularStaticPool), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => TrackingEventCircularStaticPool_jm_getInstance_0()
        jtemp1 => TrackingEventHandler_jm_getInstance_0()
        call jtemp1%jm_fireEvent_1(jtemp2%jm_getNextInstance_1(j_layer))
  end subroutine

  recursive subroutine PlayerTopViewCharacterBehavior_jm_terrainMove_4(this, j_layer, j_geographicMapInterfaceArray, j_x, j_y)
    class(PlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    type(JRef) :: j_geographicMapInterfaceArray(:)
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BasicGeographicMapUtil), pointer :: j_basicGeographicMapUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_basicGeographicMapUtil => BasicGeographicMapUtil_jm_getInstance_0()
        call j_basicGeographicMapUtil%jm_setPosition_3(j_geographicMapInterfaceArray, j_x, j_y)
  end subroutine

  recursive subroutine PlayerTopViewCharacterBehavior_jm_moveIfOnScreen_3(this, j_layer, j_ax, j_ay)
    class(PlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_ax
    integer(4), value :: j_ay
    continue
  end subroutine

  recursive function PlayerTopViewCharacterBehavior_jm_isTiledLayerMoveable_3(this, j_terrainTiledLayer, j_x, j_y) result(jresult)
    class(PlayerTopViewCharacterBehavior), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_terrainTiledLayer
    integer(4), value :: j_x
    integer(4), value :: j_y
    logical :: jresult
    class(DisplayInfoSingleton), pointer :: jtemp3
    logical :: jsc_N72495
        jtemp3 => DisplayInfoSingleton_jm_getInstance_0()
        jsc_N72495 = ((((j_terrainTiledLayer%jm_getXP_0() + jtemp3%jm_getLastWidth_0()) < j_terrainTiledLayer%jm_getWidth_0()) .or. (j_x < 0)))
        if (jsc_N72495) then
            jsc_N72495 = (((j_terrainTiledLayer%jm_getXP_0() > 0) .or. (j_x > 0)))
        end if
        jresult = jsc_N72495
        return
  end function
end module PlayerTopViewCharacterBehavior_m

function PlayerTopViewCharacterBehavior_jnew_0_jext() result(this)
  use PlayerTopViewCharacterBehavior_m, only: JObject, PlayerTopViewCharacterBehavior_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PlayerTopViewCharacterBehavior_jnew_0()
end function

