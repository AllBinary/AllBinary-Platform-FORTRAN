!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.game.layer.pickup
module RaceTrackPickupLayer_m
  use JR_m
  use NullAnimationFactory_m
  use AllBinaryTiledLayer_m
  use RemoteInfo_m
  use TileLayerPositionIntoViewPosition_m
  use PointFactory_m
  use Rectangle_m
  use AllBinaryLayer_m
  use ViewPositionEventHandler_m
  use PickupLayer_m
  use CountedPickedUpLayerInterfaceFactory_m
  implicit none

  type, extends(PickupLayer) :: RaceTrackPickupLayer
    class(ViewPositionEventHandler), pointer :: f_viewPositionEventHandler => null()
  contains
    procedure :: jm_setTiledLayer_1 => RaceTrackPickupLayer_jm_setTiledLayer_1
    procedure :: jm_setDestroyed_1 => RaceTrackPickupLayer_jm_setDestroyed_1
  end type

  character(len=:), allocatable, save :: RaceTrackPickupLayer_jcell_NAME
  logical, save :: RaceTrackPickupLayer_jset_NAME = .false.

contains

  function RaceTrackPickupLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackPickupLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackPickupLayer)
      jresult => object
    end select
  end function

  function RaceTrackPickupLayer_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RaceTrackPickupLayer_jset_NAME) then
      RaceTrackPickupLayer_jset_NAME = .true.
      RaceTrackPickupLayer_jcell_NAME = 'RaceTrackPickupLayer'
    end if
    jresult = RaceTrackPickupLayer_jcell_NAME
  end function

  subroutine RaceTrackPickupLayer_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    RaceTrackPickupLayer_jset_NAME = .true.
    RaceTrackPickupLayer_jcell_NAME = jvalue
  end subroutine

  recursive function RaceTrackPickupLayer_jnew_0() result(this)
    class(RaceTrackPickupLayer), pointer :: this
    class(NullAnimationFactory), pointer :: jtemp1
    class(PointFactory), pointer :: jtemp2
    allocate(this)
    this%jclass = 'RaceTrackPickupLayer'
    this%f_viewPositionEventHandler => ViewPositionEventHandler_jm_getInstance_0()
        jtemp2 => PointFactory_jm_getInstance_0()
        jtemp1 => NullAnimationFactory_jm_getFactoryInstance_0()
        continue ! super()
  end function

  recursive subroutine RaceTrackPickupLayer_jm_setTiledLayer_1(this, j_tiledLayer)
    class(RaceTrackPickupLayer), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(TileLayerPositionIntoViewPosition), pointer :: j_viewPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_viewPosition => TileLayerPositionIntoViewPosition_jcast(this%jm_getViewPosition_0())
        call j_viewPosition%jm_setTiledLayer_1(j_tiledLayer)
        call this%f_viewPositionEventHandler%jm_addListener_1(AllBinaryLayer_jcast(this))
  end subroutine

  recursive subroutine RaceTrackPickupLayer_jm_setDestroyed_1(this, j_destroyed)
    class(RaceTrackPickupLayer), target :: this
    logical, value :: j_destroyed
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%PickupLayer%jm_setDestroyed_1(j_destroyed)
        if (this%jm_isDestroyed_0()) then
            call this%f_viewPositionEventHandler%jm_removeListener_1(this)
        end if
  end subroutine
end module RaceTrackPickupLayer_m

function RaceTrackPickupLayer_jnew_0_jext() result(this)
  use RaceTrackPickupLayer_m, only: JObject, RaceTrackPickupLayer_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RaceTrackPickupLayer_jnew_0()
end function

