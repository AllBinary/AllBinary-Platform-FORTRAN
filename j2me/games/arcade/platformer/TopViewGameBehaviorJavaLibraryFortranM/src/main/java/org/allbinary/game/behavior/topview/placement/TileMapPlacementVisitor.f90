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
! package org.allbinary.game.behavior.topview.placement
module TileMapPlacementVisitor_m
  use JR_m
  use TiledMap_m
  implicit none

  type, extends(JObject) :: TileMapPlacementVisitor
  contains
    procedure :: jm_visit_2 => TileMapPlacementVisitor_jm_visit_2
  end type


contains

  function TileMapPlacementVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TileMapPlacementVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TileMapPlacementVisitor)
      jresult => object
    end select
  end function

  function TileMapPlacementVisitor_jnew_0() result(this)
    class(TileMapPlacementVisitor), pointer :: this
    allocate(this)
    this%jclass = 'TileMapPlacementVisitor'
  end function

  recursive subroutine TileMapPlacementVisitor_jm_visit_2(this, j_lastMap, j_mapData)
    class(TileMapPlacementVisitor), target :: this
    class(TiledMap), target, optional :: j_lastMap
    integer(4) :: j_mapData(:,:)
    continue
  end subroutine
end module TileMapPlacementVisitor_m

