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
module RaceTrackInfo_m
  use JR_m
  use BasicColor_m
  use Integer_m
  use RaceTrackFrictionProperties_m
  implicit none

  type, extends(JObject) :: RaceTrackInfo
    integer(4) :: f_id = 0
    character(len=:), allocatable :: f_name
    class(RaceTrackFrictionProperties), pointer :: f_raceTrackFrictionProperties => null()
    class(BasicColor), pointer :: f_foregroundBasicColor => null()
    class(BasicColor), pointer :: f_backgroundBasicColor => null()
    integer(4) :: f_qualifyTime = 0
    integer(4) :: f_worstContinuePosition = 0
    integer(4) :: f_totalLaps = 0
  contains
    procedure :: jm_getId_0 => RaceTrackInfo_jm_getId_0
    procedure :: jm_setId_1 => RaceTrackInfo_jm_setId_1
    procedure :: jm_getName_0 => RaceTrackInfo_jm_getName_0
    procedure :: jm_setName_1 => RaceTrackInfo_jm_setName_1
    procedure :: jm_getQualifyTime_0 => RaceTrackInfo_jm_getQualifyTime_0
    procedure :: jm_setQualifyTime_1 => RaceTrackInfo_jm_setQualifyTime_1
    procedure :: jm_getWorstContinuePosition_0 => RaceTrackInfo_jm_getWorstContinuePosition_0
    procedure :: jm_setWorstContinuePosition_1 => RaceTrackInfo_jm_setWorstContinuePosition_1
    procedure :: jm_getTotalLaps_0 => RaceTrackInfo_jm_getTotalLaps_0
    procedure :: jm_setTotalLaps_1 => RaceTrackInfo_jm_setTotalLaps_1
    procedure :: jm_getForegroundBasicColor_0 => RaceTrackInfo_jm_getForegroundBasicColor_0
    procedure :: jm_setForegroundBasicColor_1 => RaceTrackInfo_jm_setForegroundBasicColor_1
    procedure :: jm_getBackgroundBasicColor_0 => RaceTrackInfo_jm_getBackgroundBasicColor_0
    procedure :: jm_setBackgroundBasicColor_1 => RaceTrackInfo_jm_setBackgroundBasicColor_1
    procedure :: jm_getRaceTrackFrictionProperties_0 => RaceTrackInfo_jm_getRaceTrackFrictionProperties_0
    procedure :: jm_setRaceTrackFrictionProperties_1 => RaceTrackInfo_jm_setRaceTrackFrictionProperties_1
  end type


contains

  function RaceTrackInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackInfo)
      jresult => object
    end select
  end function

  recursive function RaceTrackInfo_jnew_8(j_id, j_name, j_raceTrackFrictionProperties, j_foregroundBasicColor, j_backgroundBasicColor, j_qualifyTime, j_worstContinuePosition, j_totalLaps) result(this)
    integer(4), value :: j_id
    character(len=*), intent(in) :: j_name
    class(RaceTrackFrictionProperties), target, optional :: j_raceTrackFrictionProperties
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(BasicColor), target, optional :: j_backgroundBasicColor
    integer(4), value :: j_qualifyTime
    integer(4), value :: j_worstContinuePosition
    integer(4), value :: j_totalLaps
    class(RaceTrackInfo), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackInfo'
    this%f_name = ''
    
    
    
    
    
    
    
    
        this%f_id = j_id
        this%f_name = j_name
        this%f_raceTrackFrictionProperties => j_raceTrackFrictionProperties
        this%f_backgroundBasicColor => j_backgroundBasicColor
        this%f_foregroundBasicColor => j_foregroundBasicColor
        this%f_qualifyTime = j_qualifyTime
        this%f_worstContinuePosition = j_worstContinuePosition
        this%f_totalLaps = j_totalLaps
  end function

  recursive function RaceTrackInfo_jm_getId_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_id
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setId_1(this, j_id)
    class(RaceTrackInfo), target :: this
    integer(4), value :: j_id
        this%f_id = j_id
  end subroutine

  recursive function RaceTrackInfo_jm_getName_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setName_1(this, j_name)
    class(RaceTrackInfo), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function RaceTrackInfo_jm_getQualifyTime_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_qualifyTime
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setQualifyTime_1(this, j_qualifyTime)
    class(RaceTrackInfo), target :: this
    integer(4), value :: j_qualifyTime
        this%f_qualifyTime = j_qualifyTime
  end subroutine

  recursive function RaceTrackInfo_jm_getWorstContinuePosition_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_worstContinuePosition
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setWorstContinuePosition_1(this, j_worstContinuePosition)
    class(RaceTrackInfo), target :: this
    integer(4), value :: j_worstContinuePosition
        this%f_worstContinuePosition = j_worstContinuePosition
  end subroutine

  recursive function RaceTrackInfo_jm_getTotalLaps_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_totalLaps
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setTotalLaps_1(this, j_totalLaps)
    class(RaceTrackInfo), target :: this
    integer(4), value :: j_totalLaps
        this%f_totalLaps = j_totalLaps
  end subroutine

  recursive function RaceTrackInfo_jm_getForegroundBasicColor_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_foregroundBasicColor
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setForegroundBasicColor_1(this, j_foregroundBasicColor)
    class(RaceTrackInfo), target :: this
    class(BasicColor), target, optional :: j_foregroundBasicColor
        this%f_foregroundBasicColor => j_foregroundBasicColor
  end subroutine

  recursive function RaceTrackInfo_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_backgroundBasicColor
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setBackgroundBasicColor_1(this, j_backgroundBasicColor)
    class(RaceTrackInfo), target :: this
    class(BasicColor), target, optional :: j_backgroundBasicColor
        this%f_backgroundBasicColor => j_backgroundBasicColor
  end subroutine

  recursive function RaceTrackInfo_jm_getRaceTrackFrictionProperties_0(this) result(jresult)
    class(RaceTrackInfo), target :: this
    class(RaceTrackFrictionProperties), pointer :: jresult
        jresult => this%f_raceTrackFrictionProperties
        return
  end function

  recursive subroutine RaceTrackInfo_jm_setRaceTrackFrictionProperties_1(this, j_raceTrackFrictionProperties)
    class(RaceTrackInfo), target :: this
    class(RaceTrackFrictionProperties), target, optional :: j_raceTrackFrictionProperties
        this%f_raceTrackFrictionProperties => j_raceTrackFrictionProperties
  end subroutine
end module RaceTrackInfo_m

