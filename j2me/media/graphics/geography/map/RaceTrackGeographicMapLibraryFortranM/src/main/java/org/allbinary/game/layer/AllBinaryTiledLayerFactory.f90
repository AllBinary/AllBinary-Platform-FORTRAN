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
! package org.allbinary.game.layer
module AllBinaryTiledLayerFactory_m
  use JR_m
  use TiledLayer_m
  use BasicColorFactory_m
  use SmallIntegerSingletonFactory_m
  use AllBinaryTiledLayerFactoryInterface_m
  use RaceTrackData_m
  use RaceTrackInfo_m
  use TiledLayerFactory_m
  use AllBinaryTiledLayer_m
  use AllBinaryJ2METiledLayer_m
  use Integer_m
  implicit none

  type, extends(AllBinaryTiledLayerFactoryInterface) :: AllBinaryTiledLayerFactory
  contains
    procedure :: jm_getInstance_2 => AllBinaryTiledLayerFactory_jm_getInstance_2
    procedure :: jm_getMiniInstance_1 => AllBinaryTiledLayerFactory_jm_getMiniInstance_1
  end type


contains

  function AllBinaryTiledLayerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryTiledLayerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryTiledLayerFactory)
      jresult => object
    end select
  end function

  function AllBinaryTiledLayerFactory_jnew_0() result(this)
    class(AllBinaryTiledLayerFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryTiledLayerFactory'
  end function

  recursive function AllBinaryTiledLayerFactory_jm_getInstance_2(this, j_raceTrackInfo, j_raceTrackData) result(jresult)
    class(AllBinaryTiledLayerFactory), target :: this
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: j_allbinaryTiledLayer
    class(TiledLayer), pointer :: j_tiledLayer
    class(TiledLayerFactory), pointer :: jtemp1
    class(BasicColorFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        jtemp1 => TiledLayerFactory_jnew_0()
        j_tiledLayer => jtemp1%jm_getInstance_1(j_raceTrackData)
        jtemp2 => BasicColorFactory_jm_getInstance_0()
        j_allbinaryTiledLayer => AllBinaryJ2METiledLayer_jnew_4(j_raceTrackData%jm_getId_0(), j_tiledLayer, j_raceTrackData%jm_getMapArray_0(), jtemp2%f_RED%jm_intValue_0())
        call j_allbinaryTiledLayer%jm_setCells_1(j_raceTrackData%jm_getMapArray_0())
        jresult => j_allbinaryTiledLayer
        return
  end function

  recursive function AllBinaryTiledLayerFactory_jm_getMiniInstance_1(this, j_raceTrackData) result(jresult)
    class(AllBinaryTiledLayerFactory), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), pointer :: jresult
    class(SmallIntegerSingletonFactory), pointer :: j_smallIntegerSingletonFactory
    class(TiledLayer), pointer :: j_tiledLayer
    class(AllBinaryTiledLayer), pointer :: j_allbinaryTiledLayer
    class(TiledLayerFactory), pointer :: jtemp3
    integer(4) :: jtemp4
    class(BasicColorFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp3 => TiledLayerFactory_jnew_0()
        j_tiledLayer => jtemp3%jm_getMiniInstance_1(j_raceTrackData)
        jtemp4 = j_raceTrackData%jm_getId_0()
        jtemp5 => BasicColorFactory_jm_getInstance_0()
        j_allbinaryTiledLayer => AllBinaryJ2METiledLayer_jnew_4(j_smallIntegerSingletonFactory%jm_getAt_1(((int(jtemp4, 4) + 100) + 1)), j_tiledLayer, j_raceTrackData%jm_getMapArray_0(), jtemp5%f_RED%jm_intValue_0())
        call j_allbinaryTiledLayer%jm_setCells_1(j_raceTrackData%jm_getMapArray_0())
        jresult => j_allbinaryTiledLayer
        return
  end function
end module AllBinaryTiledLayerFactory_m

