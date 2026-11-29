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
module RaceTrackFrictionProperties_m
  use JR_m
  use FrictionData_m
  implicit none

  type, extends(JObject) :: RaceTrackFrictionProperties
    integer(4) :: f_ROAD_FRICTION_NOMINATOR = 0
    integer(4) :: f_GROUND_FRICTION_NOMINATOR = 0
  contains
    procedure :: jm_getRoadFrictionNominator_0 => RaceTrackFrictionProperties_jm_getRoadFrictionNominator_0
    procedure :: jm_getGroundFrictionNominator_0 => RaceTrackFrictionProperties_jm_getGroundFrictionNominator_0
  end type


contains

  function RaceTrackFrictionProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackFrictionProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackFrictionProperties)
      jresult => object
    end select
  end function

  recursive function RaceTrackFrictionProperties_jnew_2(j_roadFriction, j_groundFriction) result(this)
    integer(4), value :: j_roadFriction
    integer(4), value :: j_groundFriction
    class(RaceTrackFrictionProperties), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackFrictionProperties'
    
    
        this%f_ROAD_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_roadFriction)
        this%f_GROUND_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_groundFriction)
  end function

  recursive function RaceTrackFrictionProperties_jm_getRoadFrictionNominator_0(this) result(jresult)
    class(RaceTrackFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_ROAD_FRICTION_NOMINATOR
        return
  end function

  recursive function RaceTrackFrictionProperties_jm_getGroundFrictionNominator_0(this) result(jresult)
    class(RaceTrackFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_GROUND_FRICTION_NOMINATOR
        return
  end function
end module RaceTrackFrictionProperties_m

