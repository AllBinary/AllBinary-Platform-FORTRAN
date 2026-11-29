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
! package org.allbinary.game.view
module TileLayerPositionIntoViewPosition_m
  use JR_m
  use AllBinaryTiledLayer_m
  use ABLayer_m
  use NullLayer_m
  use ViewPosition_m
  implicit none

  type, extends(ViewPosition) :: TileLayerPositionIntoViewPosition
    class(ABLayer), pointer :: f_tiledLayer => null()
  contains
    procedure :: jm_getX_0 => TileLayerPositionIntoViewPosition_jm_getX_0
    procedure :: jm_getY_0 => TileLayerPositionIntoViewPosition_jm_getY_0
    procedure :: jm_getZ_0 => TileLayerPositionIntoViewPosition_jm_getZ_0
    procedure :: jm_setTiledLayer_1 => TileLayerPositionIntoViewPosition_jm_setTiledLayer_1
  end type


contains

  function TileLayerPositionIntoViewPosition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TileLayerPositionIntoViewPosition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TileLayerPositionIntoViewPosition)
      jresult => object
    end select
  end function

  recursive function TileLayerPositionIntoViewPosition_jnew_0() result(this)
    class(TileLayerPositionIntoViewPosition), pointer :: this
    allocate(this)
    this%jclass = 'TileLayerPositionIntoViewPosition'
    this%f_tiledLayer => NullLayer_jm_getInstance_0()
        continue ! super()
  end function

  recursive function TileLayerPositionIntoViewPosition_jm_getX_0(this) result(jresult)
    class(TileLayerPositionIntoViewPosition), target :: this
    integer(4) :: jresult
        jresult = (this%ViewPosition%jm_getX_0() - this%f_tiledLayer%jm_getXP_0())
        return
  end function

  recursive function TileLayerPositionIntoViewPosition_jm_getY_0(this) result(jresult)
    class(TileLayerPositionIntoViewPosition), target :: this
    integer(4) :: jresult
        jresult = (this%ViewPosition%jm_getY_0() - this%f_tiledLayer%jm_getYP_0())
        return
  end function

  recursive function TileLayerPositionIntoViewPosition_jm_getZ_0(this) result(jresult)
    class(TileLayerPositionIntoViewPosition), target :: this
    integer(4) :: jresult
        jresult = (this%ViewPosition%jm_getZ_0() - this%f_tiledLayer%jm_getZP_0())
        return
  end function

  recursive subroutine TileLayerPositionIntoViewPosition_jm_setTiledLayer_1(this, j_tiledLayer)
    class(TileLayerPositionIntoViewPosition), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
        this%f_tiledLayer => j_tiledLayer
  end subroutine
end module TileLayerPositionIntoViewPosition_m

function TileLayerPositionIntoViewPosition_jnew_0_jext() result(this)
  use TileLayerPositionIntoViewPosition_m, only: JObject, TileLayerPositionIntoViewPosition_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TileLayerPositionIntoViewPosition_jnew_0()
end function

