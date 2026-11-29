!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.osgi
module OSGIActivatorUtil_m
  use JR_m
  use StdUtil_m
  use ABHashtable_m
  use BundleContext_m
  use NullServiceReferenceFactory_m
  use ServiceReference_m
  use ServiceRegistration_m
  implicit none

  type, extends(JObject) :: OSGIActivatorUtil
  end type


contains

  function OSGIActivatorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OSGIActivatorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OSGIActivatorUtil)
      jresult => object
    end select
  end function

  recursive function OSGIActivatorUtil_jnew_0() result(this)
    class(OSGIActivatorUtil), pointer :: this
    allocate(this)
    this%jclass = 'OSGIActivatorUtil'
        continue
  end function

  recursive subroutine OSGIActivatorUtil_jm_registerAsService_3(j_bundleContext, j_anyType, j_serviceName)
    class(BundleContext), target, optional :: j_bundleContext
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_serviceName
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        call OSGIActivatorUtil_jm_registerAsService_4(j_bundleContext, j_anyType, j_serviceName, jtemp1%jm_createHashtable_0())
  end subroutine

  recursive subroutine OSGIActivatorUtil_jm_registerAsService_4(j_bundleContext, j_anyType, j_serviceName, j_properties)
    class(BundleContext), target, optional :: j_bundleContext
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_serviceName
    class(ABHashtable), target, optional :: j_properties
    class(ServiceRegistration), pointer :: j_serviceRegistration
    class(ServiceReference), pointer :: j_serviceReference
    class(NullServiceReferenceFactory), pointer :: jtemp2
        j_serviceRegistration => j_bundleContext%jm_registerService_3(j_serviceName, j_anyType, j_properties)
        j_serviceReference => j_serviceRegistration%jm_getReference_0()
        j_serviceReference => j_bundleContext%jm_getServiceReference_1(j_serviceName)
        jtemp2 => NullServiceReferenceFactory_jm_getInstance_0()
        if (JR_same(j_serviceReference, jtemp2%f_NULL_SERVICE_REFERENCE)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine
end module OSGIActivatorUtil_m

