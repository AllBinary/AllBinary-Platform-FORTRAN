! Generated Code Do Not Modify
! package org.osgi.framework
module ServiceReference_m
  use JR_m
  implicit none

  type, extends(JObject) :: ServiceReference
  contains
    procedure :: jm_getProperty_1 => ServiceReference_jm_getProperty_1
    procedure :: jm_getPropertyKeys_0 => ServiceReference_jm_getPropertyKeys_0
  end type


contains

  function ServiceReference_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServiceReference), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServiceReference)
      jresult => object
    end select
  end function

  function ServiceReference_jnew_0() result(this)
    class(ServiceReference), pointer :: this
    allocate(this)
    this%jclass = 'ServiceReference'
  end function

  recursive function ServiceReference_jm_getProperty_1(this, j_key) result(jresult)
    class(ServiceReference), target :: this
    character(len=*), intent(in) :: j_key
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: ServiceReference.getProperty'
  end function

  recursive function ServiceReference_jm_getPropertyKeys_0(this) result(jresult)
    class(ServiceReference), target :: this
    type(JString), allocatable :: jresult(:)
    error stop 'AbstractMethodError: ServiceReference.getPropertyKeys'
  end function
end module ServiceReference_m

