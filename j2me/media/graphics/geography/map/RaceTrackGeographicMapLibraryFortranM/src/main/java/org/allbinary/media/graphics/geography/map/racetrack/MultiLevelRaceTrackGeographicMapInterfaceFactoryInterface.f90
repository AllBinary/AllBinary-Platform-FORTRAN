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
module MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_m
  use JR_m
  use RaceTrackGeographicMapInterfaceFactoryInterface_m
  implicit none

  type, extends(RaceTrackGeographicMapInterfaceFactoryInterface) :: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
  contains
    procedure :: jm_getFirstWaveWithTrack_1 => MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_9f54dff5
    procedure :: jm_getTotalTracks_0 => MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_79905496
    procedure :: jm_getTotalLevels_0 => MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_aec853bd
  end type


contains

  function MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_4c3f5114() result(this)
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface'
  end function

  recursive function MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_9f54dff5(this, j_track) result(jresult)
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), target :: this
    integer(4), value :: j_track
    integer(4) :: jresult
    error stop 'AbstractMethodError: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack'
  end function

  recursive function MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_79905496(this) result(jresult)
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.getTotalTracks'
  end function

  recursive function MultiLevelRaceTrackGeographicMapInterfaceFactoryInterf_aec853bd(this) result(jresult)
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.getTotalLevels'
  end function
end module MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_m

