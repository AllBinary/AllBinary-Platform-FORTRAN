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
module InputAutomationServiceConsumer_m
  use JR_m
  use BasicArrayList_m
  use BundleContext_m
  use ServiceReference_m
  use LogUtil_m
  use OSGIServiceInterface_m
  use OSGIServiceVisitorInterface_m
  use CommonStrings_m
  use OSGIServiceUtil_m
  implicit none

  type, extends(JObject) :: InputAutomationServiceConsumer
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(OSGIServiceUtil), pointer :: f_osgiServiceUtil => null()
    character(len=:), allocatable :: f_registryName
    class(BundleContext), pointer :: f_bundleContext => null()
    class(OSGIServiceVisitorInterface), pointer :: f_osgiServiceVisitorInterface => null()
  contains
    procedure :: jm_process_0 => InputAutomationServiceConsumer_jm_process_0
    procedure :: jm_getServiceReferences_0 => InputAutomationServiceConsumer_jm_getServiceReferences_0
    procedure :: jm_getBundleContext_0 => InputAutomationServiceConsumer_jm_getBundleContext_0
    procedure :: jm_setBundleContext_1 => InputAutomationServiceConsumer_jm_setBundleContext_1
    procedure :: jm_getRegistryName_0 => InputAutomationServiceConsumer_jm_getRegistryName_0
    procedure :: jm_setRegistryName_1 => InputAutomationServiceConsumer_jm_setRegistryName_1
    procedure :: jm_getOsgiServiceVisitorInterface_0 => InputAutomationServiceConsumer_jm_getOsgiServiceVisito_129ca2fc
    procedure :: jm_setOsgiServiceVisitorInterface_1 => InputAutomationServiceConsumer_jm_setOsgiServiceVisito_74dfa171
  end type


contains

  function InputAutomationServiceConsumer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationServiceConsumer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationServiceConsumer)
      jresult => object
    end select
  end function

  recursive function InputAutomationServiceConsumer_jnew_3(j_registryName, j_bundleContext, j_osgiServiceVisitorInterface) result(this)
    character(len=*), intent(in) :: j_registryName
    class(BundleContext), target, optional :: j_bundleContext
    class(OSGIServiceVisitorInterface), target, optional :: j_osgiServiceVisitorInterface
    class(InputAutomationServiceConsumer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationServiceConsumer'
    this%f_registryName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_osgiServiceUtil => OSGIServiceUtil_jm_getInstance_0()
    
    
    
        call this%jm_setRegistryName_1(j_registryName)
        call this%jm_setBundleContext_1(j_bundleContext)
        call this%jm_setOsgiServiceVisitorInterface_1(j_osgiServiceVisitorInterface)
  end function

  recursive subroutine InputAutomationServiceConsumer_jm_process_0(this)
    class(InputAutomationServiceConsumer), target :: this
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(OSGIServiceInterface), pointer :: j_osgiServiceInterface
    integer(4) :: j_index
    class(OSGIServiceVisitorInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_PROCESS)
        j_vector => this%f_osgiServiceUtil%jm_getServicesObjectVector_2(this%jm_getBundleContext_0(), this%jm_getServiceReferences_0())
        call this%f_logUtil%jm_putF_3((('Processing ' // JR_intString(j_vector%jm_size_0())) // ' Services'), this, this%f_commonStrings%f_PROCESS)
        j_size = j_vector%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_osgiServiceInterface => OSGIServiceInterface_jcast(j_vector%jm_get_1(j_index))
            jtemp1 => this%jm_getOsgiServiceVisitorInterface_0()
            if ((.not. jtemp1%jm_visit_1(j_osgiServiceInterface))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function InputAutomationServiceConsumer_jm_getServiceReferences_0(this) result(jresult)
    class(InputAutomationServiceConsumer), target :: this
    type(JRef), allocatable :: jresult(:)
    class(BundleContext), pointer :: jtemp2
        jtemp2 => this%jm_getBundleContext_0()
        jresult = jtemp2%jm_getServiceReferences_2(this%jm_getRegistryName_0(), null())
        return
  end function

  recursive function InputAutomationServiceConsumer_jm_getBundleContext_0(this) result(jresult)
    class(InputAutomationServiceConsumer), target :: this
    class(BundleContext), pointer :: jresult
        jresult => this%f_bundleContext
        return
  end function

  recursive subroutine InputAutomationServiceConsumer_jm_setBundleContext_1(this, j_aBundleContext)
    class(InputAutomationServiceConsumer), target :: this
    class(BundleContext), target, optional :: j_aBundleContext
        this%f_bundleContext => j_aBundleContext
  end subroutine

  recursive function InputAutomationServiceConsumer_jm_getRegistryName_0(this) result(jresult)
    class(InputAutomationServiceConsumer), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_registryName
        return
  end function

  recursive subroutine InputAutomationServiceConsumer_jm_setRegistryName_1(this, j_registryName)
    class(InputAutomationServiceConsumer), target :: this
    character(len=*), intent(in) :: j_registryName
        this%f_registryName = j_registryName
  end subroutine

  recursive function InputAutomationServiceConsumer_jm_getOsgiServiceVisito_129ca2fc(this) result(jresult)
    class(InputAutomationServiceConsumer), target :: this
    class(OSGIServiceVisitorInterface), pointer :: jresult
        jresult => this%f_osgiServiceVisitorInterface
        return
  end function

  recursive subroutine InputAutomationServiceConsumer_jm_setOsgiServiceVisito_74dfa171(this, j_osgiServiceVisitorInterface)
    class(InputAutomationServiceConsumer), target :: this
    class(OSGIServiceVisitorInterface), target, optional :: j_osgiServiceVisitorInterface
        this%f_osgiServiceVisitorInterface => j_osgiServiceVisitorInterface
  end subroutine
end module InputAutomationServiceConsumer_m

