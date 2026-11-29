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
! package org.allbinary.media.graphics.geography.map.racetrack
module TiledLayerFactory_m
  use JR_m
  use TiledLayer_m
  use RaceTrackData_m
  implicit none

  type, extends(JObject) :: TiledLayerFactory
  contains
    procedure :: jm_getInstance_1 => TiledLayerFactory_jm_getInstance_1
    procedure :: jm_getMiniInstance_1 => TiledLayerFactory_jm_getMiniInstance_1
  end type


contains

  function TiledLayerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TiledLayerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TiledLayerFactory)
      jresult => object
    end select
  end function

  function TiledLayerFactory_jnew_0() result(this)
    class(TiledLayerFactory), pointer :: this
    allocate(this)
    this%jclass = 'TiledLayerFactory'
  end function

  recursive function TiledLayerFactory_jm_getInstance_1(this, j_raceTrackData) result(jresult)
    class(TiledLayerFactory), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(TiledLayer), pointer :: jresult
    integer(4), allocatable :: j_mapArray(:,:)
        j_mapArray = j_raceTrackData%jm_getMapArray_0()
        jresult => TiledLayer_jnew_5(size(j_mapArray((0) + 1, :), 1), size(j_mapArray, 1), j_raceTrackData%jm_getTileSetImage_0(), j_raceTrackData%jm_getCellWidth_0(), j_raceTrackData%jm_getCellHeight_0())
        return
  end function

  recursive function TiledLayerFactory_jm_getMiniInstance_1(this, j_raceTrackData) result(jresult)
    class(TiledLayerFactory), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(TiledLayer), pointer :: jresult
    integer(4), allocatable :: j_mapArray(:,:)
        j_mapArray = j_raceTrackData%jm_getMapArray_0()
        jresult => TiledLayer_jnew_5(size(j_mapArray((0) + 1, :), 1), size(j_mapArray, 1), j_raceTrackData%jm_getMiniTileSetImage_0(), j_raceTrackData%jm_getMiniCellWidth_0(), j_raceTrackData%jm_getMiniCellHeight_0())
        return
  end function
end module TiledLayerFactory_m

