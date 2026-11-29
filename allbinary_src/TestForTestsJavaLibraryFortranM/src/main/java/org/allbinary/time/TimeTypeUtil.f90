! Generated Code Do Not Modify
! package org.allbinary.time
module TimeTypeUtil_m
  use JR_m
  use Calendar_m
  implicit none

  type, extends(JObject) :: TimeTypeUtil
    character(len=:), allocatable :: f_NIGHT
    character(len=:), allocatable :: f_DAY
  contains
    procedure :: jm_isNight_0 => TimeTypeUtil_jm_isNight_0
    procedure :: jm_getHourOfDay_0 => TimeTypeUtil_jm_getHourOfDay_0
    procedure :: jm_getNightOrDay_0 => TimeTypeUtil_jm_getNightOrDay_0
    procedure :: jm_getHourOfDay_1 => TimeTypeUtil_jm_getHourOfDay_1
    procedure :: jm_isNight_1 => TimeTypeUtil_jm_isNight_1
    procedure :: jm_getNightOrDay_1 => TimeTypeUtil_jm_getNightOrDay_1
  end type

  class(TimeTypeUtil), pointer, save :: TimeTypeUtil_jcell_instance => null()
  logical, save :: TimeTypeUtil_jset_instance = .false.

contains

  function TimeTypeUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeTypeUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeTypeUtil)
      jresult => object
    end select
  end function

  function TimeTypeUtil_jstatic_instance() result(jresult)
    class(TimeTypeUtil), pointer :: jresult
    if (.not. TimeTypeUtil_jset_instance) then
      TimeTypeUtil_jset_instance = .true.
      TimeTypeUtil_jcell_instance => TimeTypeUtil_jnew_0()
    end if
    jresult => TimeTypeUtil_jcell_instance
  end function

  subroutine TimeTypeUtil_jsetstatic_instance(jvalue)
    class(TimeTypeUtil), target, optional :: jvalue
    TimeTypeUtil_jset_instance = .true.
    if (present(jvalue)) then
      TimeTypeUtil_jcell_instance => jvalue
    else
      TimeTypeUtil_jcell_instance => null()
    end if
  end subroutine

  function TimeTypeUtil_jnew_0() result(this)
    class(TimeTypeUtil), pointer :: this
    allocate(this)
    this%jclass = 'TimeTypeUtil'
    this%f_NIGHT = ''
    this%f_DAY = ''
    this%f_NIGHT = 'Night'
    this%f_DAY = 'Day'
  end function

  recursive function TimeTypeUtil_jm_getInstance_0() result(jresult)
    class(TimeTypeUtil), pointer :: jresult
        jresult => TimeTypeUtil_jstatic_instance()
        return
  end function

  recursive function TimeTypeUtil_jm_isNight_0(this) result(jresult)
    class(TimeTypeUtil), target :: this
    logical :: jresult
    integer(4) :: j_hoursOfDay
        j_hoursOfDay = this%jm_getHourOfDay_0()
        jresult = ((j_hoursOfDay < 6) .or. (j_hoursOfDay > 18))
        return
  end function

  recursive function TimeTypeUtil_jm_getHourOfDay_0(this) result(jresult)
    class(TimeTypeUtil), target :: this
    integer(4) :: jresult
    class(Calendar), pointer :: j_calendar
        j_calendar => Calendar_jm_getInstance_0()
        jresult = j_calendar%jm_get_1(Calendar_jstatic_HOUR_OF_DAY())
        return
  end function

  recursive function TimeTypeUtil_jm_getNightOrDay_0(this) result(jresult)
    class(TimeTypeUtil), target :: this
    character(len=:), allocatable :: jresult
        jresult = merge(this%f_NIGHT, this%f_DAY, this%jm_isNight_0())
        return
  end function

  recursive function TimeTypeUtil_jm_getHourOfDay_1(this, j_timeInMillis) result(jresult)
    class(TimeTypeUtil), target :: this
    integer(8), value :: j_timeInMillis
    integer(4) :: jresult
    class(Calendar), pointer :: j_calendar
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_calendar => Calendar_jm_getInstance_0()
        call j_calendar%jm_setTimeInMillis_1(j_timeInMillis)
        jresult = j_calendar%jm_get_1(Calendar_jstatic_HOUR_OF_DAY())
        return
  end function

  recursive function TimeTypeUtil_jm_isNight_1(this, j_timeInMillis) result(jresult)
    class(TimeTypeUtil), target :: this
    integer(8), value :: j_timeInMillis
    logical :: jresult
    integer(4) :: j_hoursOfDay
        j_hoursOfDay = this%jm_getHourOfDay_1(j_timeInMillis)
        jresult = ((j_hoursOfDay < 6) .or. (j_hoursOfDay > 18))
        return
  end function

  recursive function TimeTypeUtil_jm_getNightOrDay_1(this, j_timeInMillis) result(jresult)
    class(TimeTypeUtil), target :: this
    integer(8), value :: j_timeInMillis
    character(len=:), allocatable :: jresult
        jresult = merge(this%f_NIGHT, this%f_DAY, this%jm_isNight_1(j_timeInMillis))
        return
  end function
end module TimeTypeUtil_m

