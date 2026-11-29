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
! package org.allbinary.game.layer
module TiledLayerUtil_m
  use JR_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(JObject) :: TiledLayerUtil
  contains
    procedure :: jm_keepOnBorderdMapX_4 => TiledLayerUtil_jm_keepOnBorderdMapX_4
    procedure :: jm_keepOnBorderdMapY_4 => TiledLayerUtil_jm_keepOnBorderdMapY_4
    procedure :: jm_keepOnMapX_3 => TiledLayerUtil_jm_keepOnMapX_3
    procedure :: jm_keepOnMapY_3 => TiledLayerUtil_jm_keepOnMapY_3
  end type

  class(TiledLayerUtil), pointer, save :: TiledLayerUtil_jcell_instance => null()
  logical, save :: TiledLayerUtil_jset_instance = .false.

contains

  function TiledLayerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TiledLayerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TiledLayerUtil)
      jresult => object
    end select
  end function

  function TiledLayerUtil_jstatic_instance() result(jresult)
    class(TiledLayerUtil), pointer :: jresult
    if (.not. TiledLayerUtil_jset_instance) then
      TiledLayerUtil_jset_instance = .true.
      TiledLayerUtil_jcell_instance => TiledLayerUtil_jnew_0()
    end if
    jresult => TiledLayerUtil_jcell_instance
  end function

  subroutine TiledLayerUtil_jsetstatic_instance(jvalue)
    class(TiledLayerUtil), target, optional :: jvalue
    TiledLayerUtil_jset_instance = .true.
    if (present(jvalue)) then
      TiledLayerUtil_jcell_instance => jvalue
    else
      TiledLayerUtil_jcell_instance => null()
    end if
  end subroutine

  function TiledLayerUtil_jnew_0() result(this)
    class(TiledLayerUtil), pointer :: this
    allocate(this)
    this%jclass = 'TiledLayerUtil'
  end function

  recursive function TiledLayerUtil_jm_getInstance_0() result(jresult)
    class(TiledLayerUtil), pointer :: jresult
        jresult => TiledLayerUtil_jstatic_instance()
        return
  end function

  recursive function TiledLayerUtil_jm_keepOnBorderdMapX_4(this, j_terrainTiledLayer, j_x, j_width, j_mapBorderBufferWidth) result(jresult)
    class(TiledLayerUtil), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_terrainTiledLayer
    integer(4), value :: j_x
    integer(4), value :: j_width
    integer(4), value :: j_mapBorderBufferWidth
    integer(4) :: jresult
    integer(4) :: j_newX
    integer(4) :: j_maxRight
        j_newX = j_x
        j_maxRight = ((j_terrainTiledLayer%jm_getWidth_0() - j_width) - j_mapBorderBufferWidth)
        if (((j_x + j_width) > j_maxRight)) then
            j_newX = j_maxRight
        end if
        if ((j_x < j_mapBorderBufferWidth)) then
            j_newX = j_mapBorderBufferWidth
        end if
        jresult = j_newX
        return
  end function

  recursive function TiledLayerUtil_jm_keepOnBorderdMapY_4(this, j_terrainTiledLayer, j_y, j_height, j_mapBorderBufferHeight) result(jresult)
    class(TiledLayerUtil), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_terrainTiledLayer
    integer(4), value :: j_y
    integer(4), value :: j_height
    integer(4), value :: j_mapBorderBufferHeight
    integer(4) :: jresult
    integer(4) :: j_newY
    integer(4) :: j_maxBottom
        j_newY = j_y
        j_maxBottom = ((j_terrainTiledLayer%jm_getHeight_0() - j_height) - j_mapBorderBufferHeight)
        if (((j_y + j_height) > j_maxBottom)) then
            j_newY = j_maxBottom
        end if
        if ((j_y < j_mapBorderBufferHeight)) then
            j_newY = j_mapBorderBufferHeight
        end if
        jresult = j_newY
        return
  end function

  recursive function TiledLayerUtil_jm_keepOnMapX_3(this, j_terrainTiledLayer, j_x, j_width) result(jresult)
    class(TiledLayerUtil), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_terrainTiledLayer
    integer(4), value :: j_x
    integer(4), value :: j_width
    integer(4) :: jresult
    integer(4) :: j_newX
    integer(4) :: j_maxRight
        j_newX = j_x
        j_maxRight = (j_terrainTiledLayer%jm_getWidth_0() - j_width)
        if ((j_x >= j_maxRight)) then
            j_newX = j_maxRight
        end if
        if ((j_x < 0)) then
            j_newX = 0
        end if
        jresult = j_newX
        return
  end function

  recursive function TiledLayerUtil_jm_keepOnMapY_3(this, j_terrainTiledLayer, j_y, j_height) result(jresult)
    class(TiledLayerUtil), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_terrainTiledLayer
    integer(4), value :: j_y
    integer(4), value :: j_height
    integer(4) :: jresult
    integer(4) :: j_newY
    integer(4) :: j_maxBottom
        j_newY = j_y
        j_maxBottom = (j_terrainTiledLayer%jm_getHeight_0() - j_height)
        if ((j_y >= j_maxBottom)) then
            j_newY = j_maxBottom
        end if
        if ((j_y < 0)) then
            j_newY = 0
        end if
        jresult = j_newY
        return
  end function
end module TiledLayerUtil_m

