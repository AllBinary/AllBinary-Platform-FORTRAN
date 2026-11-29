! Generated Code Do Not Modify
! package org.osgi.framework
module ServiceFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: ServiceFactory
  end type


contains

  function ServiceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServiceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServiceFactory)
      jresult => object
    end select
  end function

  function ServiceFactory_jnew_0() result(this)
    class(ServiceFactory), pointer :: this
    allocate(this)
    this%jclass = 'ServiceFactory'
  end function
end module ServiceFactory_m

