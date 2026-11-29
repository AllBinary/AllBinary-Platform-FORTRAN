! Generated Code Do Not Modify
! package org.osgi.framework
module Bundle_m
  use JR_m
  use BundleException_m
  implicit none

  type, extends(JObject) :: Bundle
  contains
    procedure :: jm_getSymbolicName_0 => Bundle_jm_getSymbolicName_0
    procedure :: jm_start_0 => Bundle_jm_start_0
    procedure :: jm_start_1 => Bundle_jm_start_1
  end type


contains

  function Bundle_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Bundle), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Bundle)
      jresult => object
    end select
  end function

  function Bundle_jnew_0() result(this)
    class(Bundle), pointer :: this
    allocate(this)
    this%jclass = 'Bundle'
  end function

  recursive function Bundle_jm_getSymbolicName_0(this) result(jresult)
    class(Bundle), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: Bundle.getSymbolicName'
  end function

  recursive subroutine Bundle_jm_start_0(this)
    class(Bundle), target :: this
    error stop 'AbstractMethodError: Bundle.start'
  end subroutine

  recursive subroutine Bundle_jm_start_1(this, j_options)
    class(Bundle), target :: this
    integer(4), value :: j_options
    error stop 'AbstractMethodError: Bundle.start'
  end subroutine
end module Bundle_m

