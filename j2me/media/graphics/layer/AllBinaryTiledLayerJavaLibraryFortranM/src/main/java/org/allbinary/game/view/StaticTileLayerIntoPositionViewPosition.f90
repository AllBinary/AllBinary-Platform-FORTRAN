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
module StaticTileLayerIntoPositionViewPosition_m
  use JR_m
  use AllBinaryTiledLayer_m
  use AllBinaryLayer_m
  use ABLayer_m
  use NullLayer_m
  use ViewPosition_m
  implicit none

  type, extends(ViewPosition) :: StaticTileLayerIntoPositionViewPosition
  contains
    procedure :: jm_getX_0 => StaticTileLayerIntoPositionViewPosition_jm_getX_0
    procedure :: jm_getY_0 => StaticTileLayerIntoPositionViewPosition_jm_getY_0
    procedure :: jm_getZ_0 => StaticTileLayerIntoPositionViewPosition_jm_getZ_0
  end type

  class(ABLayer), pointer, save :: StaticTileLayerIntoPositionViewPosition_jcell_tiledLayer => null()
  logical, save :: StaticTileLayerIntoPositionViewPosition_jset_tiledLayer = .false.
  class(AllBinaryLayer), pointer, save :: StaticTileLayerIntoPositionViewPosition_jcell_layer => null()
  logical, save :: StaticTileLayerIntoPositionViewPosition_jset_layer = .false.

contains

  function StaticTileLayerIntoPositionViewPosition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticTileLayerIntoPositionViewPosition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticTileLayerIntoPositionViewPosition)
      jresult => object
    end select
  end function

  function StaticTileLayerIntoPositionViewPosition_jstatic_tiledLayer() result(jresult)
    class(ABLayer), pointer :: jresult
    if (.not. StaticTileLayerIntoPositionViewPosition_jset_tiledLayer) then
      StaticTileLayerIntoPositionViewPosition_jset_tiledLayer = .true.
      StaticTileLayerIntoPositionViewPosition_jcell_tiledLayer => NullLayer_jm_getInstance_0()
    end if
    jresult => StaticTileLayerIntoPositionViewPosition_jcell_tiledLayer
  end function

  subroutine StaticTileLayerIntoPositionViewPosition_jsetstatic_tiledLayer(jvalue)
    class(ABLayer), target, optional :: jvalue
    StaticTileLayerIntoPositionViewPosition_jset_tiledLayer = .true.
    if (present(jvalue)) then
      StaticTileLayerIntoPositionViewPosition_jcell_tiledLayer => jvalue
    else
      StaticTileLayerIntoPositionViewPosition_jcell_tiledLayer => null()
    end if
  end subroutine

  function StaticTileLayerIntoPositionViewPosition_jstatic_layer() result(jresult)
    class(AllBinaryLayer), pointer :: jresult
    if (.not. StaticTileLayerIntoPositionViewPosition_jset_layer) then
      StaticTileLayerIntoPositionViewPosition_jset_layer = .true.
      StaticTileLayerIntoPositionViewPosition_jcell_layer => AllBinaryLayer_jstatic_NULL_ALLBINARY_LAYER()
    end if
    jresult => StaticTileLayerIntoPositionViewPosition_jcell_layer
  end function

  subroutine StaticTileLayerIntoPositionViewPosition_jsetstatic_layer(jvalue)
    class(AllBinaryLayer), target, optional :: jvalue
    StaticTileLayerIntoPositionViewPosition_jset_layer = .true.
    if (present(jvalue)) then
      StaticTileLayerIntoPositionViewPosition_jcell_layer => jvalue
    else
      StaticTileLayerIntoPositionViewPosition_jcell_layer => null()
    end if
  end subroutine

  recursive function StaticTileLayerIntoPositionViewPosition_jnew_0() result(this)
    class(StaticTileLayerIntoPositionViewPosition), pointer :: this
    allocate(this)
    this%jclass = 'StaticTileLayerIntoPositionViewPosition'
        continue ! super()
  end function

  recursive function StaticTileLayerIntoPositionViewPosition_jm_getX_0(this) result(jresult)
    class(StaticTileLayerIntoPositionViewPosition), target :: this
    integer(4) :: jresult
        associate (jstaticref1 => StaticTileLayerIntoPositionViewPosition_jstatic_tiledLayer())
        jresult = (this%ViewPosition%jm_getX_0() - jstaticref1%jm_getXP_0())
        end associate
        return
  end function

  recursive function StaticTileLayerIntoPositionViewPosition_jm_getY_0(this) result(jresult)
    class(StaticTileLayerIntoPositionViewPosition), target :: this
    integer(4) :: jresult
        associate (jstaticref2 => StaticTileLayerIntoPositionViewPosition_jstatic_tiledLayer())
        jresult = (this%ViewPosition%jm_getY_0() - jstaticref2%jm_getYP_0())
        end associate
        return
  end function

  recursive function StaticTileLayerIntoPositionViewPosition_jm_getZ_0(this) result(jresult)
    class(StaticTileLayerIntoPositionViewPosition), target :: this
    integer(4) :: jresult
        associate (jstaticref3 => StaticTileLayerIntoPositionViewPosition_jstatic_tiledLayer())
        jresult = (this%ViewPosition%jm_getZ_0() - jstaticref3%jm_getZP_0())
        end associate
        return
  end function

  recursive subroutine StaticTileLayerIntoPositionViewPosition_jm_setTiledLayer_1(j_tiledLayer)
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
        call StaticTileLayerIntoPositionViewPosition_jsetstatic_tiledLayer(j_tiledLayer)
  end subroutine
end module StaticTileLayerIntoPositionViewPosition_m

function StaticTileLayerIntoPositionViewPosition_jnew_0_jext() result(this)
  use StaticTileLayerIntoPositionViewPosition_m, only: JObject, StaticTileLayerIntoPositionViewPosition_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StaticTileLayerIntoPositionViewPosition_jnew_0()
end function

