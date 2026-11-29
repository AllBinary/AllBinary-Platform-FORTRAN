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
! package org.allbinary.game.view
module TileLayerPositionIntoViewPositionUtil_m
  use JR_m
  use TileLayerPositionIntoViewPosition_m
  use AllBinaryGameCanvas_m
  use AllBinaryTiledLayer_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  implicit none

  type, extends(JObject) :: TileLayerPositionIntoViewPositionUtil
  end type


contains

  function TileLayerPositionIntoViewPositionUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TileLayerPositionIntoViewPositionUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TileLayerPositionIntoViewPositionUtil)
      jresult => object
    end select
  end function

  function TileLayerPositionIntoViewPositionUtil_jnew_0() result(this)
    class(TileLayerPositionIntoViewPositionUtil), pointer :: this
    allocate(this)
    this%jclass = 'TileLayerPositionIntoViewPositionUtil'
  end function

  recursive subroutine TileLayerPositionIntoViewPositionUtil_jm_init_2(j_gameCanvasInterface, j_viewPosition)
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvasInterface
    class(TileLayerPositionIntoViewPosition), target, optional :: j_viewPosition
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_gameCanvasInterface%jm_getLayerManager_0())
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        call j_viewPosition%jm_setTiledLayer_1(j_tiledLayer)
  end subroutine
end module TileLayerPositionIntoViewPositionUtil_m

