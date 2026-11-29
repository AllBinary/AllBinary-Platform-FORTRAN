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
module FinalPositionRaceTrackFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: FinalPositionRaceTrackFactory
  end type

  integer(4), save :: FinalPositionRaceTrackFactory_jcell_FIRST_POSITION
  logical, save :: FinalPositionRaceTrackFactory_jset_FIRST_POSITION = .false.
  integer(4), save :: FinalPositionRaceTrackFactory_jcell_index
  logical, save :: FinalPositionRaceTrackFactory_jset_index = .false.

contains

  function FinalPositionRaceTrackFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FinalPositionRaceTrackFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FinalPositionRaceTrackFactory)
      jresult => object
    end select
  end function

  function FinalPositionRaceTrackFactory_jstatic_FIRST_POSITION() result(jresult)
    integer(4) :: jresult
    if (.not. FinalPositionRaceTrackFactory_jset_FIRST_POSITION) then
      FinalPositionRaceTrackFactory_jset_FIRST_POSITION = .true.
      FinalPositionRaceTrackFactory_jcell_FIRST_POSITION = 1
    end if
    jresult = FinalPositionRaceTrackFactory_jcell_FIRST_POSITION
  end function

  subroutine FinalPositionRaceTrackFactory_jsetstatic_FIRST_POSITION(jvalue)
    integer(4), value :: jvalue
    FinalPositionRaceTrackFactory_jset_FIRST_POSITION = .true.
    FinalPositionRaceTrackFactory_jcell_FIRST_POSITION = jvalue
  end subroutine

  function FinalPositionRaceTrackFactory_jstatic_index() result(jresult)
    integer(4) :: jresult
    if (.not. FinalPositionRaceTrackFactory_jset_index) then
      FinalPositionRaceTrackFactory_jset_index = .true.
      FinalPositionRaceTrackFactory_jcell_index = FinalPositionRaceTrackFactory_jstatic_FIRST_POSITION()
    end if
    jresult = FinalPositionRaceTrackFactory_jcell_index
  end function

  subroutine FinalPositionRaceTrackFactory_jsetstatic_index(jvalue)
    integer(4), value :: jvalue
    FinalPositionRaceTrackFactory_jset_index = .true.
    FinalPositionRaceTrackFactory_jcell_index = jvalue
  end subroutine

  recursive function FinalPositionRaceTrackFactory_jnew_0() result(this)
    class(FinalPositionRaceTrackFactory), pointer :: this
    allocate(this)
    this%jclass = 'FinalPositionRaceTrackFactory'
        continue
  end function

  recursive function FinalPositionRaceTrackFactory_jm_getInstance_0() result(jresult)
    integer(4) :: jresult
    integer(4) :: jtemp1
        jtemp1 = FinalPositionRaceTrackFactory_jstatic_index()
        call FinalPositionRaceTrackFactory_jsetstatic_index(FinalPositionRaceTrackFactory_jstatic_index() + 1)
        jresult = jtemp1
        return
  end function

  recursive subroutine FinalPositionRaceTrackFactory_jm_reset_0()
        call FinalPositionRaceTrackFactory_jsetstatic_index(FinalPositionRaceTrackFactory_jstatic_FIRST_POSITION())
  end subroutine
end module FinalPositionRaceTrackFactory_m

