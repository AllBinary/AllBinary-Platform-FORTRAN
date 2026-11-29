! Generated Code Do Not Modify
! package org.osgi.framework
module ServiceRegistration_m
  use JR_m
  use ServiceReference_m
  implicit none

  type, extends(JObject) :: ServiceRegistration
  contains
    procedure :: jm_getReference_0 => ServiceRegistration_jm_getReference_0
  end type


contains

  function ServiceRegistration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServiceRegistration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServiceRegistration)
      jresult => object
    end select
  end function

  function ServiceRegistration_jnew_0() result(this)
    class(ServiceRegistration), pointer :: this
    allocate(this)
    this%jclass = 'ServiceRegistration'
  end function

  recursive function ServiceRegistration_jm_getReference_0(this) result(jresult)
    class(ServiceRegistration), target :: this
    class(ServiceReference), pointer :: jresult
    error stop 'AbstractMethodError: ServiceRegistration.getReference'
  end function
end module ServiceRegistration_m

