! Generated Code Do Not Modify
! package org.osgi.framework
module BundleException_m
  use JR_m
  implicit none

  type, extends(JObject) :: BundleException
  end type


contains

  function BundleException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BundleException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BundleException)
      jresult => object
    end select
  end function

  function BundleException_jnew_0() result(this)
    class(BundleException), pointer :: this
    allocate(this)
    this%jclass = 'BundleException'
  end function
end module BundleException_m

function BundleException_jnew_0_jext() result(this)
  use BundleException_m, only: JObject, BundleException_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BundleException_jnew_0()
end function

