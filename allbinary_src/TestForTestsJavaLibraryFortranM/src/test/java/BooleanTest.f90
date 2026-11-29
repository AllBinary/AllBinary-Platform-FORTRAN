! Generated Code Do Not Modify
module BooleanTest_m
  use JR_m
  implicit none

  type, extends(JObject) :: BooleanTest
  end type


contains

  function BooleanTest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BooleanTest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BooleanTest)
      jresult => object
    end select
  end function

  function BooleanTest_jnew_0() result(this)
    class(BooleanTest), pointer :: this
    allocate(this)
    this%jclass = 'BooleanTest'
  end function
end module BooleanTest_m

