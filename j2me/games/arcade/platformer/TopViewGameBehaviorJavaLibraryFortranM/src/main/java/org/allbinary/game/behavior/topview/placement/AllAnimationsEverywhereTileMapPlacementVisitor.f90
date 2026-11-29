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
module AllAnimationsEverywhereTileMapPlacementVisitor_m
  use JR_m
  use TiledMap_m
  use TileMapPlacementVisitor_m
  implicit none

  type, extends(TileMapPlacementVisitor) :: AllAnimationsEverywhereTileMapPlacementVisitor
  contains
    procedure :: jm_visit_2 => AllAnimationsEverywhereTileMapPlacementVisitor_jm_visit_2
  end type


contains

  function AllAnimationsEverywhereTileMapPlacementVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllAnimationsEverywhereTileMapPlacementVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllAnimationsEverywhereTileMapPlacementVisitor)
      jresult => object
    end select
  end function

  function AllAnimationsEverywhereTileMapPlacementVisitor_jnew_0() result(this)
    class(AllAnimationsEverywhereTileMapPlacementVisitor), pointer :: this
    allocate(this)
    this%jclass = 'AllAnimationsEverywhereTileMapPlacementVisitor'
  end function

  recursive subroutine AllAnimationsEverywhereTileMapPlacementVisitor_jm_visit_2(this, j_lastMap, j_mapData)
    class(AllAnimationsEverywhereTileMapPlacementVisitor), target :: this
    class(TiledMap), target, optional :: j_lastMap
    integer(4) :: j_mapData(:,:)
    integer(4) :: j_size
    integer(4) :: j_size2
    integer(4) :: j_index2
    integer(4) :: j_index
        j_size = size(j_mapData, 1)
        j_size2 = (size(j_mapData((0) + 1, :), 1) - 7)
        j_index = 0
        do while ((j_index < j_size))
            j_index2 = 0
            do while ((j_index2 < j_size2))
                j_mapData((j_index) + 1, (j_index2) + 1) = 1
                j_mapData((j_index) + 1, ((j_index2 + 1)) + 1) = 17
                j_mapData((j_index) + 1, ((j_index2 + 2)) + 1) = 33
                j_mapData((j_index) + 1, ((j_index2 + 3)) + 1) = 49
                j_mapData((j_index) + 1, ((j_index2 + 4)) + 1) = 65
                j_mapData((j_index) + 1, ((j_index2 + 5)) + 1) = 81
                j_mapData((j_index) + 1, ((j_index2 + 6)) + 1) = 97
                j_index2 = (j_index2 + 7)
            end do
            j_index = j_index + 1
        end do
  end subroutine
end module AllAnimationsEverywhereTileMapPlacementVisitor_m

function AllAnimationsEverywhereTileMapPlacementVisitor_jnew_0_jext() result(this)
  use AllAnimationsEverywhereTileMapPlacementVisitor_m, only: JObject, AllAnimationsEverywhereTileMapPlacementVisitor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AllAnimationsEverywhereTileMapPlacementVisitor_jnew_0()
end function

