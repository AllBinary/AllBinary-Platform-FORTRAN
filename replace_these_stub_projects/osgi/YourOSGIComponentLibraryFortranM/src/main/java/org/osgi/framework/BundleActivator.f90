! Generated Code Do Not Modify
! package org.osgi.framework
module BundleActivator_m
  use JR_m
  implicit none

  type, extends(JObject) :: BundleActivator
  end type


contains

  function BundleActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BundleActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BundleActivator)
      jresult => object
    end select
  end function

  function BundleActivator_jnew_0() result(this)
    class(BundleActivator), pointer :: this
    allocate(this)
    this%jclass = 'BundleActivator'
  end function
end module BundleActivator_m

