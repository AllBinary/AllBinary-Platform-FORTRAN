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
module BasicGeographicMapFactory_m
  use JR_m
  use BasicColorFactory_m
  use SmallIntegerSingletonFactory_m
  use BasicGeographicMap_m
  use GeographicMapCellPositionBaseFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellTypeFactory_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  use AllBinaryTiledLayerFactoryInterface_m
  use Integer_m
  implicit none

  type, extends(JObject) :: BasicGeographicMapFactory
  contains
    procedure :: jm_getInstance_5 => BasicGeographicMapFactory_jm_getInstance_5
  end type


contains

  function BasicGeographicMapFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMapFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMapFactory)
      jresult => object
    end select
  end function

  function BasicGeographicMapFactory_jnew_0() result(this)
    class(BasicGeographicMapFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGeographicMapFactory'
  end function

  recursive function BasicGeographicMapFactory_jm_getInstance_5(this, j_raceTrackInfo, j_raceTrackData, j_tiledLayerFactoryInterface, j_geographicMapCellPositionFactoryInterface, j_geographicMapCellTypeFactory) result(jresult)
    class(BasicGeographicMapFactory), target :: this
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayerFactoryInterface), target, optional :: j_tiledLayerFactoryInterface
    class(GeographicMapCellPositionFactoryInterface), target, optional :: j_geographicMapCellPositionFactoryInterface
    class(GeographicMapCellTypeFactory), target, optional :: j_geographicMapCellTypeFactory
    class(BasicGeographicMap), pointer :: jresult
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    integer(4) :: jtemp2
    class(BasicColorFactory), pointer :: jtemp3
    class(BasicColorFactory), pointer :: jtemp4
        jtemp2 = j_raceTrackInfo%jm_getId_0()
        jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp3 => BasicColorFactory_jm_getInstance_0()
        jtemp4 => BasicColorFactory_jm_getInstance_0()
        jresult => BasicGeographicMap_jnew_9(jtemp1%jm_getAt_1(((int(jtemp2, 4) + 100) + 1)), j_raceTrackInfo%jm_getName_0(), j_raceTrackData%jm_getCellTypeIdToGeographicMapCellTypeArray_0(), j_tiledLayerFactoryInterface%jm_getMiniInstance_1(j_raceTrackData), jtemp3%f_CLEAR_COLOR, jtemp4%f_CLEAR_COLOR, j_geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory_jnew_0(), j_geographicMapCellTypeFactory)
        return
  end function
end module BasicGeographicMapFactory_m

