! Generated Code Do Not Modify
! package org.allbinary.media.graphics.geography.map.racetrack
module AllBinaryTiledLayerFactoryInterface_m
  use JR_m
  use AllBinaryTiledLayer_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  implicit none

  type, extends(JObject) :: AllBinaryTiledLayerFactoryInterface
  contains
    procedure :: jm_getInstance_2 => AllBinaryTiledLayerFactoryInterface_jm_getInstance_2
    procedure :: jm_getMiniInstance_1 => AllBinaryTiledLayerFactoryInterface_jm_getMiniInstance_1
  end type


contains

  function AllBinaryTiledLayerFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryTiledLayerFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryTiledLayerFactoryInterface)
      jresult => object
    end select
  end function

  function AllBinaryTiledLayerFactoryInterface_jnew_0() result(this)
    class(AllBinaryTiledLayerFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryTiledLayerFactoryInterface'
  end function

  recursive function AllBinaryTiledLayerFactoryInterface_jm_getInstance_2(this, j_raceTrackInfo, j_raceTrackData) result(jresult)
    class(AllBinaryTiledLayerFactoryInterface), target :: this
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), pointer :: jresult
    error stop 'AbstractMethodError: AllBinaryTiledLayerFactoryInterface.getInstance'
  end function

  recursive function AllBinaryTiledLayerFactoryInterface_jm_getMiniInstance_1(this, j_raceTrackData) result(jresult)
    class(AllBinaryTiledLayerFactoryInterface), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), pointer :: jresult
    error stop 'AbstractMethodError: AllBinaryTiledLayerFactoryInterface.getMiniInstance'
  end function
end module AllBinaryTiledLayerFactoryInterface_m

