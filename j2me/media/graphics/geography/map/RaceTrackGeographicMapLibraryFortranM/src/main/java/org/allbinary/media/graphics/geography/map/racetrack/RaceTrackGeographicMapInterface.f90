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
module RaceTrackGeographicMapInterface_m
  use JR_m
  use GeographicMapInterface_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  implicit none

  type, extends(GeographicMapInterface) :: RaceTrackGeographicMapInterface
  contains
    procedure :: jm_getRaceTrackInfo_0 => RaceTrackGeographicMapInterface_jm_getRaceTrackInfo_0
    procedure :: jm_setRaceTrackInfo_1 => RaceTrackGeographicMapInterface_jm_setRaceTrackInfo_1
    procedure :: jm_getRaceTrackData_0 => RaceTrackGeographicMapInterface_jm_getRaceTrackData_0
    procedure :: jm_setRaceTrackData_1 => RaceTrackGeographicMapInterface_jm_setRaceTrackData_1
  end type


contains

  function RaceTrackGeographicMapInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapInterface)
      jresult => object
    end select
  end function

  function RaceTrackGeographicMapInterface_jnew_0() result(this)
    class(RaceTrackGeographicMapInterface), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackGeographicMapInterface'
  end function

  recursive function RaceTrackGeographicMapInterface_jm_getRaceTrackInfo_0(this) result(jresult)
    class(RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackInfo), pointer :: jresult
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterface.getRaceTrackInfo'
  end function

  recursive subroutine RaceTrackGeographicMapInterface_jm_setRaceTrackInfo_1(this, j_aRaceTrackInfo)
    class(RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackInfo), target, optional :: j_aRaceTrackInfo
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterface.setRaceTrackInfo'
  end subroutine

  recursive function RaceTrackGeographicMapInterface_jm_getRaceTrackData_0(this) result(jresult)
    class(RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackData), pointer :: jresult
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterface.getRaceTrackData'
  end function

  recursive subroutine RaceTrackGeographicMapInterface_jm_setRaceTrackData_1(this, j_raceTrackData)
    class(RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    error stop 'AbstractMethodError: RaceTrackGeographicMapInterface.setRaceTrackData'
  end subroutine
end module RaceTrackGeographicMapInterface_m

