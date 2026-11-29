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
! package org.allbinary.bundle.logic.preloader
module AllBinaryPreloaderActivator_m
  use JR_m
  use BundleActivator_m
  use BundleContext_m
  use ServiceReference_m
  use ServiceRegistration_m
  use CryptServiceFactory_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use ABHashtable_m
  implicit none

  type, extends(BundleActivator) :: AllBinaryPreloaderActivator
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_start_1 => AllBinaryPreloaderActivator_jm_start_1
    procedure :: jm_registerAsService_0 => AllBinaryPreloaderActivator_jm_registerAsService_0
    procedure :: jm_stop_1 => AllBinaryPreloaderActivator_jm_stop_1
  end type

  class(BundleContext), pointer, save :: AllBinaryPreloaderActivator_jcell_context => null()
  logical, save :: AllBinaryPreloaderActivator_jset_context = .false.
  character(len=:), allocatable, save :: AllBinaryPreloaderActivator_jcell_CRYPT_REGISTRY_NAME
  logical, save :: AllBinaryPreloaderActivator_jset_CRYPT_REGISTRY_NAME = .false.

contains

  function AllBinaryPreloaderActivator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryPreloaderActivator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryPreloaderActivator)
      jresult => object
    end select
  end function

  function AllBinaryPreloaderActivator_jstatic_context() result(jresult)
    class(BundleContext), pointer :: jresult
    if (.not. AllBinaryPreloaderActivator_jset_context) then
      AllBinaryPreloaderActivator_jset_context = .true.
    end if
    jresult => AllBinaryPreloaderActivator_jcell_context
  end function

  subroutine AllBinaryPreloaderActivator_jsetstatic_context(jvalue)
    class(BundleContext), target, optional :: jvalue
    AllBinaryPreloaderActivator_jset_context = .true.
    if (present(jvalue)) then
      AllBinaryPreloaderActivator_jcell_context => jvalue
    else
      AllBinaryPreloaderActivator_jcell_context => null()
    end if
  end subroutine

  function AllBinaryPreloaderActivator_jstatic_CRYPT_REGISTRY_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AllBinaryPreloaderActivator_jset_CRYPT_REGISTRY_NAME) then
      AllBinaryPreloaderActivator_jset_CRYPT_REGISTRY_NAME = .true.
      AllBinaryPreloaderActivator_jcell_CRYPT_REGISTRY_NAME = 'bundle.abcs.logic.system.loader.CryptService'
    end if
    jresult = AllBinaryPreloaderActivator_jcell_CRYPT_REGISTRY_NAME
  end function

  subroutine AllBinaryPreloaderActivator_jsetstatic_CRYPT_REGISTRY_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AllBinaryPreloaderActivator_jset_CRYPT_REGISTRY_NAME = .true.
    AllBinaryPreloaderActivator_jcell_CRYPT_REGISTRY_NAME = jvalue
  end subroutine

  recursive function AllBinaryPreloaderActivator_jnew_0() result(this)
    class(AllBinaryPreloaderActivator), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryPreloaderActivator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function AllBinaryPreloaderActivator_jm_getBundleContext_0() result(jresult)
    class(BundleContext), pointer :: jresult
        jresult => AllBinaryPreloaderActivator_jstatic_context()
        return
  end function

  recursive subroutine AllBinaryPreloaderActivator_jm_start_1(this, j_context)
    class(AllBinaryPreloaderActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'start')
            call AllBinaryPreloaderActivator_jsetstatic_context(j_context)
            call this%jm_registerAsService_0()
  end subroutine

  recursive subroutine AllBinaryPreloaderActivator_jm_registerAsService_0(this)
    class(AllBinaryPreloaderActivator), target :: this
    class(ABHashtable), pointer :: j_properties
    class(ServiceRegistration), pointer :: j_serviceRegistration
    class(ServiceReference), pointer :: j_serviceReference
    class(StdUtil), pointer :: jtemp1
        jtemp1 => StdUtil_jm_getInstance_0()
        j_properties => jtemp1%jm_createHashtable_0()
        associate (jstaticref1 => AllBinaryPreloaderActivator_jstatic_context())
        j_serviceRegistration => jstaticref1%jm_registerService_3(AllBinaryPreloaderActivator_jstatic_CRYPT_REGISTRY_NAME(), CryptServiceFactory_jnew_0(), j_properties)
        end associate
        j_serviceReference => j_serviceRegistration%jm_getReference_0()
        associate (jstaticref2 => AllBinaryPreloaderActivator_jstatic_context())
        j_serviceReference => jstaticref2%jm_getServiceReference_1(AllBinaryPreloaderActivator_jstatic_CRYPT_REGISTRY_NAME())
        end associate
        if ((.not. associated(j_serviceReference))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive subroutine AllBinaryPreloaderActivator_jm_stop_1(this, j_context)
    class(AllBinaryPreloaderActivator), target :: this
    class(BundleContext), target, optional :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'stop')
  end subroutine
end module AllBinaryPreloaderActivator_m

