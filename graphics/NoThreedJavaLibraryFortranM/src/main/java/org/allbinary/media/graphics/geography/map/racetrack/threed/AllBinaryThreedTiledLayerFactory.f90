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
! package org.allbinary.media.graphics.geography.map.racetrack.threed
module AllBinaryThreedTiledLayerFactory_m
  use JR_m
  use AllBinaryTiledLayer_m
  use RaceTrackData_m
  use RaceTrackInfo_m
  implicit none

  type, extends(JObject) :: AllBinaryThreedTiledLayerFactory
  contains
    procedure :: jm_getInstance_2 => AllBinaryThreedTiledLayerFactory_jm_getInstance_2
  end type

  class(AllBinaryThreedTiledLayerFactory), pointer, save :: AllBinaryThreedTiledLayerFactory_jcell_instance => null()
  logical, save :: AllBinaryThreedTiledLayerFactory_jset_instance = .false.

contains

  function AllBinaryThreedTiledLayerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryThreedTiledLayerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryThreedTiledLayerFactory)
      jresult => object
    end select
  end function

  function AllBinaryThreedTiledLayerFactory_jstatic_instance() result(jresult)
    class(AllBinaryThreedTiledLayerFactory), pointer :: jresult
    if (.not. AllBinaryThreedTiledLayerFactory_jset_instance) then
      AllBinaryThreedTiledLayerFactory_jset_instance = .true.
      AllBinaryThreedTiledLayerFactory_jcell_instance => AllBinaryThreedTiledLayerFactory_jnew_0()
    end if
    jresult => AllBinaryThreedTiledLayerFactory_jcell_instance
  end function

  subroutine AllBinaryThreedTiledLayerFactory_jsetstatic_instance(jvalue)
    class(AllBinaryThreedTiledLayerFactory), target, optional :: jvalue
    AllBinaryThreedTiledLayerFactory_jset_instance = .true.
    if (present(jvalue)) then
      AllBinaryThreedTiledLayerFactory_jcell_instance => jvalue
    else
      AllBinaryThreedTiledLayerFactory_jcell_instance => null()
    end if
  end subroutine

  function AllBinaryThreedTiledLayerFactory_jnew_0() result(this)
    class(AllBinaryThreedTiledLayerFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryThreedTiledLayerFactory'
  end function

  recursive function AllBinaryThreedTiledLayerFactory_jm_getInstance_0() result(jresult)
    class(AllBinaryThreedTiledLayerFactory), pointer :: jresult
        jresult => AllBinaryThreedTiledLayerFactory_jstatic_instance()
        return
  end function

  recursive function AllBinaryThreedTiledLayerFactory_jm_getInstance_2(this, j_raceTrackInfo, j_raceTrackData) result(jresult)
    class(AllBinaryThreedTiledLayerFactory), target :: this
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), pointer :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module AllBinaryThreedTiledLayerFactory_m

