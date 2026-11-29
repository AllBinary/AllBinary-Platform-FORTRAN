! Generated Code Do Not Modify
! package org.allbinary.time
module TimeTypeTest_m
  use JR_m
  use Calendar_m
  use Assertions_m
  use TimeTypeUtil_m
  implicit none

  type, extends(JObject) :: TimeTypeTest
  contains
    procedure :: jm_isNight_returnsTrue_for_hours_less_than_6_0 => TimeTypeTest_jm_isNight_returnsTrue_for_hours_less_than_6_0
    procedure :: jm_isNight_returnsTrue_for_hours_greater_than_18_0 => TimeTypeTest_jm_isNight_returnsTrue_for_hours_greater_than_18_0
    procedure :: jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0 => TimeTypeTest_jm_isNight_returnsFalse_for_boundary_hour_4c8b8940
    procedure :: jm_getNightOrDay_returns_expected_label_0 => TimeTypeTest_jm_getNightOrDay_returns_expected_label_0
    procedure :: jm_getHourOfDay_long_converts_epoch_to_local_hour_0 => TimeTypeTest_jm_getHourOfDay_long_converts_epoch_to_lo_713b70bd
    procedure :: jm_isNight_long_expected_ranges_0 => TimeTypeTest_jm_isNight_long_expected_ranges_0
    procedure :: jm_getNightOrDay_long_consistency_0 => TimeTypeTest_jm_getNightOrDay_long_consistency_0
    procedure :: jm_boundaries_day_for_long_based_api_0 => TimeTypeTest_jm_boundaries_day_for_long_based_api_0
    procedure :: jm_constants_accessible_and_stable_0 => TimeTypeTest_jm_constants_accessible_and_stable_0
    procedure :: jm_getInstance_returns_same_singleton_0 => TimeTypeTest_jm_getInstance_returns_same_singleton_0
  end type


contains

  function TimeTypeTest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeTypeTest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeTypeTest)
      jresult => object
    end select
  end function

  function TimeTypeTest_jnew_0() result(this)
    class(TimeTypeTest), pointer :: this
    allocate(this)
    this%jclass = 'TimeTypeTest'
  end function

  recursive function TimeTypeTest_jm_millisForHourLocal_1(j_hour) result(jresult)
    integer(4), value :: j_hour
    integer(8) :: jresult
    class(Calendar), pointer :: j_cal
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cal => Calendar_jm_getInstance_0()
        call j_cal%jm_set_2(Calendar_jstatic_HOUR_OF_DAY(), j_hour)
        call j_cal%jm_set_2(Calendar_jstatic_MINUTE(), 0)
        call j_cal%jm_set_2(Calendar_jstatic_SECOND(), 0)
        call j_cal%jm_set_2(Calendar_jstatic_MILLISECOND(), 0)
        jresult = j_cal%jm_getTimeInMillis_0()
        return
  end function

  recursive subroutine TimeTypeTest_jm_isNight_returnsTrue_for_hours_less_than_6_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_isNight_returnsTrue_for_hours_greater_than_18_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_isNight_returnsFalse_for_boundary_hour_4c8b8940(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_getNightOrDay_returns_expected_label_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_nightUtil
    class(TimeTypeUtil), pointer :: j_dayUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_nightUtil => TestableTimeTypeUtil_jnew_1(0)
        call Assertions_jm_assertEquals_2(j_nightUtil%f_NIGHT, j_nightUtil%jm_getNightOrDay_0())
        j_dayUtil => TestableTimeTypeUtil_jnew_1(12)
        call Assertions_jm_assertEquals_2(j_dayUtil%f_DAY, j_dayUtil%jm_getNightOrDay_0())
  end subroutine

  recursive subroutine TimeTypeTest_jm_getHourOfDay_long_converts_epoch_to_lo_713b70bd(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(8) :: j_millis
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_util => TimeTypeUtil_jnew_0()
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_isNight_long_expected_ranges_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(8) :: j_millis
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_util => TimeTypeUtil_jnew_0()
        continue ! Otherwise - statement - ForEachStmt
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_getNightOrDay_long_consistency_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(8) :: j_nightMillis
    integer(8) :: j_dayMillis
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_util => TimeTypeUtil_jnew_0()
        j_nightMillis = TimeTypeTest_jm_millisForHourLocal_1(0)
        j_dayMillis = TimeTypeTest_jm_millisForHourLocal_1(12)
        call Assertions_jm_assertEquals_2(j_util%f_NIGHT, j_util%jm_getNightOrDay_1(j_nightMillis))
        call Assertions_jm_assertEquals_2(j_util%f_DAY, j_util%jm_getNightOrDay_1(j_dayMillis))
  end subroutine

  recursive subroutine TimeTypeTest_jm_boundaries_day_for_long_based_api_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    integer(8) :: j_millis
    integer(4) :: j_h
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_util => TimeTypeUtil_jnew_0()
        continue ! Otherwise - statement - ForEachStmt
  end subroutine

  recursive subroutine TimeTypeTest_jm_constants_accessible_and_stable_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_util
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_util => TimeTypeUtil_jnew_0()
        call Assertions_jm_assertEquals_2('Night', j_util%f_NIGHT)
        call Assertions_jm_assertEquals_2('Day', j_util%f_DAY)
  end subroutine

  recursive subroutine TimeTypeTest_jm_getInstance_returns_same_singleton_0(this)
    class(TimeTypeTest), target :: this
    class(TimeTypeUtil), pointer :: j_a
    class(TimeTypeUtil), pointer :: j_b
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_a => TimeTypeUtil_jm_getInstance_0()
        j_b => TimeTypeUtil_jm_getInstance_0()
        call Assertions_jm_assertSame_2(j_a, j_b)
  end subroutine
end module TimeTypeTest_m

