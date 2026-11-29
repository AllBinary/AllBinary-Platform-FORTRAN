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
! package org.allbinary.debug
module AndroidDebug_m
  use JR_m
  use Debug_m
  use System_m
  use Long_m
  use DebugInterface_m
  implicit none

  type, extends(DebugInterface) :: AndroidDebug
    integer(8) :: f_startTime = 0_8
    logical :: f_running = .false.
    integer(4) :: f_bufferSize = 0
  contains
    procedure :: jm_start_0 => AndroidDebug_jm_start_0
    procedure :: jm_stop_0 => AndroidDebug_jm_stop_0
    procedure :: jm_getMaxTime_0 => AndroidDebug_jm_getMaxTime_0
    procedure :: jm_setStartTime_1 => AndroidDebug_jm_setStartTime_1
    procedure :: jm_getStartTime_0 => AndroidDebug_jm_getStartTime_0
    procedure :: jm_setRunning_1 => AndroidDebug_jm_setRunning_1
    procedure :: jm_isRunning_0 => AndroidDebug_jm_isRunning_0
  end type


contains

  function AndroidDebug_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidDebug), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidDebug)
      jresult => object
    end select
  end function

  function AndroidDebug_jnew_0() result(this)
    class(AndroidDebug), pointer :: this
    allocate(this)
    this%jclass = 'AndroidDebug'
    this%f_startTime = Long_jstatic_MAX_VALUE()
    this%f_running = .false.
    this%f_bufferSize = ((32 * 1024) * 1024)
  end function

  recursive subroutine AndroidDebug_jm_start_0(this)
    class(AndroidDebug), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setStartTime_1(JR_currentTimeMillis())
        call Debug_jm_startMethodTracing_2('trace', this%f_bufferSize)
        call this%jm_setRunning_1(.true.)
  end subroutine

  recursive subroutine AndroidDebug_jm_stop_0(this)
    class(AndroidDebug), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_startTime = Long_jstatic_MAX_VALUE()
        call Debug_jm_stopMethodTracing_0()
        call this%jm_setRunning_1(.false.)
  end subroutine

  recursive function AndroidDebug_jm_getMaxTime_0(this) result(jresult)
    class(AndroidDebug), target :: this
    integer(8) :: jresult
        jresult = 120000_8
        return
  end function

  recursive subroutine AndroidDebug_jm_setStartTime_1(this, j_startTime)
    class(AndroidDebug), target :: this
    integer(8), value :: j_startTime
        this%f_startTime = j_startTime
  end subroutine

  recursive function AndroidDebug_jm_getStartTime_0(this) result(jresult)
    class(AndroidDebug), target :: this
    integer(8) :: jresult
        jresult = this%f_startTime
        return
  end function

  recursive subroutine AndroidDebug_jm_setRunning_1(this, j_running)
    class(AndroidDebug), target :: this
    logical, value :: j_running
        this%f_running = j_running
  end subroutine

  recursive function AndroidDebug_jm_isRunning_0(this) result(jresult)
    class(AndroidDebug), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function
end module AndroidDebug_m

