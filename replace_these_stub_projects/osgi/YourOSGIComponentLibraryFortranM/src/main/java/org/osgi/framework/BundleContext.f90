! Generated Code Do Not Modify
! package org.osgi.framework
module BundleContext_m
  use JR_m
  use Dictionary_m
  use Bundle_m
  use BundleException_m
  use ServiceRegistration_m
  use ServiceReference_m
  use InvalidSyntaxException_m
  implicit none

  type, extends(JObject) :: BundleContext
  contains
    procedure :: jm_getBundles_0 => BundleContext_jm_getBundles_0
    procedure :: jm_installBundle_1 => BundleContext_jm_installBundle_1
    procedure :: jm_registerService_3 => BundleContext_jm_registerService_3
    procedure :: jm_getService_1 => BundleContext_jm_getService_1
    procedure :: jm_getServiceReferences_2 => BundleContext_jm_getServiceReferences_2
    procedure :: jm_getServiceReference_1 => BundleContext_jm_getServiceReference_1
  end type


contains

  function BundleContext_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BundleContext), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BundleContext)
      jresult => object
    end select
  end function

  function BundleContext_jnew_0() result(this)
    class(BundleContext), pointer :: this
    allocate(this)
    this%jclass = 'BundleContext'
  end function

  recursive function BundleContext_jm_getBundles_0(this) result(jresult)
    class(BundleContext), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: BundleContext.getBundles'
  end function

  recursive function BundleContext_jm_installBundle_1(this, j_location) result(jresult)
    class(BundleContext), target :: this
    character(len=*), intent(in) :: j_location
    class(Bundle), pointer :: jresult
    error stop 'AbstractMethodError: BundleContext.installBundle'
  end function

  recursive function BundleContext_jm_registerService_3(this, j_clazz, j_service, j_properties) result(jresult)
    class(BundleContext), target :: this
    character(len=*), intent(in) :: j_clazz
    class(JObject), target, optional :: j_service
    class(Dictionary), target, optional :: j_properties
    class(ServiceRegistration), pointer :: jresult
    error stop 'AbstractMethodError: BundleContext.registerService'
  end function

  recursive function BundleContext_jm_getService_1(this, j_reference) result(jresult)
    class(BundleContext), target :: this
    class(ServiceReference), target, optional :: j_reference
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: BundleContext.getService'
  end function

  recursive function BundleContext_jm_getServiceReferences_2(this, j_clazz, j_filter) result(jresult)
    class(BundleContext), target :: this
    character(len=*), intent(in) :: j_clazz
    character(len=*), intent(in) :: j_filter
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: BundleContext.getServiceReferences'
  end function

  recursive function BundleContext_jm_getServiceReference_1(this, j_clazz) result(jresult)
    class(BundleContext), target :: this
    character(len=*), intent(in) :: j_clazz
    class(ServiceReference), pointer :: jresult
    error stop 'AbstractMethodError: BundleContext.getServiceReference'
  end function
end module BundleContext_m

