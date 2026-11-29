! Generated Code Do Not Modify
module AppTest_m
  use JR_m
  use Assertions_m
  implicit none

  type, extends(JObject) :: AppTest
  contains
    procedure :: jm_testAddition_0 => AppTest_jm_testAddition_0
    procedure :: jm_testStringEquality_0 => AppTest_jm_testStringEquality_0
    procedure :: jm_testBooleanAssertions_0 => AppTest_jm_testBooleanAssertions_0
  end type


contains

  function AppTest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AppTest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AppTest)
      jresult => object
    end select
  end function

  function AppTest_jnew_0() result(this)
    class(AppTest), pointer :: this
    allocate(this)
    this%jclass = 'AppTest'
  end function

  recursive subroutine AppTest_jm_testAddition_0(this)
    class(AppTest), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call Assertions_jm_assertEquals_2(2, (1 + 1))
  end subroutine

  recursive subroutine AppTest_jm_testStringEquality_0(this)
    class(AppTest), target :: this
    character(len=:), allocatable :: j_expected
    character(len=:), allocatable :: j_actual
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_expected = 'Hello World!'
        j_actual = 'Hello World!'
        call Assertions_jm_assertEquals_2(j_expected, j_actual)
  end subroutine

  recursive subroutine AppTest_jm_testBooleanAssertions_0(this)
    class(AppTest), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call Assertions_jm_assertTrue_1(.true.)
        call Assertions_jm_assertFalse_1(.false.)
  end subroutine
end module AppTest_m

