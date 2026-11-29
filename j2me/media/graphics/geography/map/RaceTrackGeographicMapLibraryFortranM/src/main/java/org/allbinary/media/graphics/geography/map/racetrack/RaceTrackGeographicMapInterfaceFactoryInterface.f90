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
module RaceTrackGeographicMapInterfaceFactoryInterface_m
  use JR_m
  use Integer_m
  use RaceTrackGeographicMap_m
  implicit none

  type, extends(JObject) :: RaceTrackGeographicMapInterfaceFactoryInterface
  contains
    procedure :: jm_getLevelInstance_1 => RaceTrackGeographicMapInterfaceFactoryInterface_jm_get_8120696f
    procedure :: jm_getTrackInstance_1 => RaceTrackGeographicMapInterfaceFactoryInterface_jm_get_93377276
  end type


contains

  function RaceTrackGeographicMapInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function RaceTrackGeographicMapInterfaceFactoryInterface_jnew_0() result(this)
    class(RaceTrackGeographicMapInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackGeographicMapInterfaceFactoryInterface'
  end function

  recursive function RaceTrackGeographicMapInterfaceFactoryInterface_jm_get_8120696f(this, j_id) result(jresult)
    class(RaceTrackGeographicMapInterfaceFactoryInterface), target :: this
    integer(4), value :: j_id
    class(RaceTrackGeographicMap), pointer :: jresult
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterfaceFactoryInterface.getLevelInstance'
  end function

  recursive function RaceTrackGeographicMapInterfaceFactoryInterface_jm_get_93377276(this, j_id) result(jresult)
    class(RaceTrackGeographicMapInterfaceFactoryInterface), target :: this
    integer(4), value :: j_id
    class(RaceTrackGeographicMap), pointer :: jresult
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance'
  end function
end module RaceTrackGeographicMapInterfaceFactoryInterface_m

