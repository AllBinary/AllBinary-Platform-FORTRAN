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
module Driver_m
  use JR_m
  use SmallIntegerSingletonFactory_m
  use Integer_m
  use Aggression_m
  implicit none

  type, extends(JObject) :: Driver
    integer(4) :: f_turnSpeed = 0
    integer(4) :: f_trackPathSelectionSkill = 0
    class(Aggression), pointer :: f_aggression => null()
  contains
    procedure :: jm_getTurnSpeed_0 => Driver_jm_getTurnSpeed_0
    procedure :: jm_setTurnSpeed_1 => Driver_jm_setTurnSpeed_1
    procedure :: jm_getTrackPathSelectionSkill_0 => Driver_jm_getTrackPathSelectionSkill_0
    procedure :: jm_setTrackPathSelectionSkill_1 => Driver_jm_setTrackPathSelectionSkill_1
    procedure :: jm_getAggression_0 => Driver_jm_getAggression_0
    procedure :: jm_setAggression_1 => Driver_jm_setAggression_1
  end type

  class(Driver), pointer, save :: Driver_jcell_NULL_DRIVER => null()
  logical, save :: Driver_jset_NULL_DRIVER = .false.

contains

  function Driver_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Driver), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Driver)
      jresult => object
    end select
  end function

  function Driver_jstatic_NULL_DRIVER() result(jresult)
    class(Driver), pointer :: jresult
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
    class(SmallIntegerSingletonFactory), pointer :: jtemp3
    class(SmallIntegerSingletonFactory), pointer :: jtemp4
    class(SmallIntegerSingletonFactory), pointer :: jtemp5
    if (.not. Driver_jset_NULL_DRIVER) then
      Driver_jset_NULL_DRIVER = .true.
      jtemp3 => SmallIntegerSingletonFactory_jm_getInstance_0()
    jtemp4 => SmallIntegerSingletonFactory_jm_getInstance_0()
    jtemp5 => SmallIntegerSingletonFactory_jm_getInstance_0()
    jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
    jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
    Driver_jcell_NULL_DRIVER => Driver_jnew_3(jtemp1%jm_getAt_1(0), jtemp2%jm_getAt_1(0), Aggression_jnew_3(jtemp3%jm_getAt_1(0), jtemp4%jm_getAt_1(0), jtemp5%jm_getAt_1(0)))
    end if
    jresult => Driver_jcell_NULL_DRIVER
  end function

  subroutine Driver_jsetstatic_NULL_DRIVER(jvalue)
    class(Driver), target, optional :: jvalue
    Driver_jset_NULL_DRIVER = .true.
    if (present(jvalue)) then
      Driver_jcell_NULL_DRIVER => jvalue
    else
      Driver_jcell_NULL_DRIVER => null()
    end if
  end subroutine

  recursive function Driver_jnew_3(j_turnSpeed, j_trackPathSelectionSkill, j_aggression) result(this)
    integer(4), value :: j_turnSpeed
    integer(4), value :: j_trackPathSelectionSkill
    class(Aggression), target, optional :: j_aggression
    class(Driver), pointer :: this
    class(SmallIntegerSingletonFactory), pointer :: jtemp6
    class(SmallIntegerSingletonFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Driver'
    jtemp6 => SmallIntegerSingletonFactory_jm_getInstance_0()
    this%f_turnSpeed = jtemp6%jm_getAt_1(0)
    jtemp7 => SmallIntegerSingletonFactory_jm_getInstance_0()
    this%f_trackPathSelectionSkill = jtemp7%jm_getAt_1(0)
    
        call this%jm_setTurnSpeed_1(j_turnSpeed)
        call this%jm_setTrackPathSelectionSkill_1(j_trackPathSelectionSkill)
        this%f_aggression => j_aggression
  end function

  recursive function Driver_jm_getTurnSpeed_0(this) result(jresult)
    class(Driver), target :: this
    integer(4) :: jresult
        jresult = this%f_turnSpeed
        return
  end function

  recursive subroutine Driver_jm_setTurnSpeed_1(this, j_turnSpeed)
    class(Driver), target :: this
    integer(4), value :: j_turnSpeed
        this%f_turnSpeed = j_turnSpeed
  end subroutine

  recursive function Driver_jm_getTrackPathSelectionSkill_0(this) result(jresult)
    class(Driver), target :: this
    integer(4) :: jresult
        jresult = this%f_trackPathSelectionSkill
        return
  end function

  recursive subroutine Driver_jm_setTrackPathSelectionSkill_1(this, j_trackPathSelectionSkill)
    class(Driver), target :: this
    integer(4), value :: j_trackPathSelectionSkill
        this%f_trackPathSelectionSkill = j_trackPathSelectionSkill
  end subroutine

  recursive function Driver_jm_getAggression_0(this) result(jresult)
    class(Driver), target :: this
    class(Aggression), pointer :: jresult
        jresult => this%f_aggression
        return
  end function

  recursive subroutine Driver_jm_setAggression_1(this, j_aggression)
    class(Driver), target :: this
    class(Aggression), target, optional :: j_aggression
        this%f_aggression => j_aggression
  end subroutine
end module Driver_m

