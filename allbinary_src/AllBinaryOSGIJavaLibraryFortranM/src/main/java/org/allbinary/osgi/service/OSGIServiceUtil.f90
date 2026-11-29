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
! package org.allbinary.osgi.service
module OSGIServiceUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BundleContext_m
  use ServiceReference_m
  use LogUtil_m
  use OSGIServiceInterface_m
  implicit none

  type, extends(JObject) :: OSGIServiceUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getServicesObjectVector_2 => OSGIServiceUtil_jm_getServicesObjectVector_2
  end type

  class(OSGIServiceUtil), pointer, save :: OSGIServiceUtil_jcell_instance => null()
  logical, save :: OSGIServiceUtil_jset_instance = .false.

contains

  function OSGIServiceUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OSGIServiceUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OSGIServiceUtil)
      jresult => object
    end select
  end function

  function OSGIServiceUtil_jstatic_instance() result(jresult)
    class(OSGIServiceUtil), pointer :: jresult
    if (.not. OSGIServiceUtil_jset_instance) then
      OSGIServiceUtil_jset_instance = .true.
      OSGIServiceUtil_jcell_instance => OSGIServiceUtil_jnew_0()
    end if
    jresult => OSGIServiceUtil_jcell_instance
  end function

  subroutine OSGIServiceUtil_jsetstatic_instance(jvalue)
    class(OSGIServiceUtil), target, optional :: jvalue
    OSGIServiceUtil_jset_instance = .true.
    if (present(jvalue)) then
      OSGIServiceUtil_jcell_instance => jvalue
    else
      OSGIServiceUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function OSGIServiceUtil_jnew_0() result(this)
    class(OSGIServiceUtil), pointer :: this
    allocate(this)
    this%jclass = 'OSGIServiceUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function OSGIServiceUtil_jm_getInstance_0() result(jresult)
    class(OSGIServiceUtil), pointer :: jresult
        jresult => OSGIServiceUtil_jstatic_instance()
        return
  end function

  recursive function OSGIServiceUtil_jm_getServicesObjectVector_2(this, j_bundleContext, j_serviceReferences) result(jresult)
    class(OSGIServiceUtil), target :: this
    class(BundleContext), target, optional :: j_bundleContext
    type(JRef) :: j_serviceReferences(:)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(ServiceReference), pointer :: j_serviceReference
    class(OSGIServiceInterface), pointer :: j_osgiServiceInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        if (.true.) then
            j_size = size(j_serviceReferences, 1)
            call this%f_logUtil%jm_putF_3(('Service References: ' // JR_intString(j_size)), this, 'getServicesObjectVector')
            j_index = 0
            do while ((j_index < j_size))
                j_serviceReference => ServiceReference_jcast(j_serviceReferences((j_index) + 1)%v)
                if (associated(j_serviceReference)) then
                    j_osgiServiceInterface => OSGIServiceInterface_jcast(j_bundleContext%jm_getService_1(j_serviceReference))
                    if ((.not. associated(j_osgiServiceInterface))) then
                        error stop JR_toString(JR_newJObject('Exception'))
                    end if
                    jdiscardBoolean = j_vector%jm_add_1(j_osgiServiceInterface)
                end if
                j_index = j_index + 1
            end do
        end if
        jresult => j_vector
        return
  end function
end module OSGIServiceUtil_m

