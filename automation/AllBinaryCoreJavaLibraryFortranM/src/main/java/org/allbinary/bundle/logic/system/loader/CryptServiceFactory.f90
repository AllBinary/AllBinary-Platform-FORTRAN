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
! package org.allbinary.bundle.logic.system.loader
module CryptServiceFactory_m
  use JR_m
  use Bundle_m
  use ServiceFactory_m
  use ServiceRegistration_m
  use LogUtil_m
  use CommonStrings_m
  use CryptService_m
  implicit none

  type, extends(ServiceFactory) :: CryptServiceFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CryptService), pointer :: f_cryptService => null()
  contains
    procedure :: jm_getService_2 => CryptServiceFactory_jm_getService_2
    procedure :: jm_ungetService_3 => CryptServiceFactory_jm_ungetService_3
  end type


contains

  function CryptServiceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CryptServiceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CryptServiceFactory)
      jresult => object
    end select
  end function

  recursive function CryptServiceFactory_jnew_0() result(this)
    class(CryptServiceFactory), pointer :: this
    allocate(this)
    this%jclass = 'CryptServiceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_cryptService => CryptService_jnew_0()
        continue
  end function

  recursive function CryptServiceFactory_jm_getService_2(this, j_bundle, j_registration) result(jresult)
    class(CryptServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getService')
        jresult => this%f_cryptService
        return
  end function

  recursive subroutine CryptServiceFactory_jm_ungetService_3(this, j_bundle, j_registration, j_service)
    class(CryptServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), target, optional :: j_service
    continue
  end subroutine
end module CryptServiceFactory_m

