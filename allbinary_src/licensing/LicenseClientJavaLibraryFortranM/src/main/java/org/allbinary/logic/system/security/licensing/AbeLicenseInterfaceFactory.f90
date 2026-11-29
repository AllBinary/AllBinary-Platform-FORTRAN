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
! package org.allbinary.logic.system.security.licensing
module AbeLicenseInterfaceFactory_m
  use JR_m
  use IOException_m
  use Calendar_m
  use LogUtil_m
  use AbeLicenseClient_m
  use CommonStrings_m
  use AbeLicenseInterface_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use AbeNoLicense_m
  use AbeClientInformationData_m
  implicit none

  type, extends(JObject) :: AbeLicenseInterfaceFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(8) :: f_time = 0_8
    logical :: f_check = .false.
    integer(4) :: f_checkPeriod = 0
    class(AbeLicenseInterface), pointer :: f_abeLicenseInterface => null()
  contains
    procedure :: jm_getLicenseInstance_1 => AbeLicenseInterfaceFactory_jm_getLicenseInstance_1
    procedure :: jm_get_1 => AbeLicenseInterfaceFactory_jm_get_1
    procedure :: jm_isTimeToGetKey_0 => AbeLicenseInterfaceFactory_jm_isTimeToGetKey_0
    procedure :: jm_setCheck_1 => AbeLicenseInterfaceFactory_jm_setCheck_1
    procedure :: jm_isCheck_0 => AbeLicenseInterfaceFactory_jm_isCheck_0
  end type

  class(AbeLicenseInterfaceFactory), pointer, save :: AbeLicenseInterfaceFactory_jcell_SINGLETON => null()
  logical, save :: AbeLicenseInterfaceFactory_jset_SINGLETON = .false.

contains

  function AbeLicenseInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeLicenseInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeLicenseInterfaceFactory)
      jresult => object
    end select
  end function

  function AbeLicenseInterfaceFactory_jstatic_SINGLETON() result(jresult)
    class(AbeLicenseInterfaceFactory), pointer :: jresult
    if (.not. AbeLicenseInterfaceFactory_jset_SINGLETON) then
      AbeLicenseInterfaceFactory_jset_SINGLETON = .true.
      AbeLicenseInterfaceFactory_jcell_SINGLETON => AbeLicenseInterfaceFactory_jnew_0()
    end if
    jresult => AbeLicenseInterfaceFactory_jcell_SINGLETON
  end function

  subroutine AbeLicenseInterfaceFactory_jsetstatic_SINGLETON(jvalue)
    class(AbeLicenseInterfaceFactory), target, optional :: jvalue
    AbeLicenseInterfaceFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      AbeLicenseInterfaceFactory_jcell_SINGLETON => jvalue
    else
      AbeLicenseInterfaceFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function AbeLicenseInterfaceFactory_jnew_0() result(this)
    class(AbeLicenseInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'AbeLicenseInterfaceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_time = 0_8
    this%f_check = .false.
    this%f_checkPeriod = 36000000
    this%f_abeLicenseInterface => null()
        continue
  end function

  recursive function AbeLicenseInterfaceFactory_jm_getInstance_0() result(jresult)
    class(AbeLicenseInterfaceFactory), pointer :: jresult
        jresult => AbeLicenseInterfaceFactory_jstatic_SINGLETON()
        return
  end function

  recursive function AbeLicenseInterfaceFactory_jm_getLicenseInstance_1(this, j_abeClientInformation) result(jresult)
    class(AbeLicenseInterfaceFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(AbeLicenseInterface), pointer :: jresult
        if (this%jm_isTimeToGetKey_0()) then
            jresult => this%jm_get_1(j_abeClientInformation)
            return
        else
            jresult => this%f_abeLicenseInterface
            return
        end if
  end function

  recursive function AbeLicenseInterfaceFactory_jm_get_1(this, j_abeClientInformation) result(jresult)
    class(AbeLicenseInterfaceFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(AbeLicenseInterface), pointer :: jresult
    class(AbeLicenseClient), pointer :: j_licenseClient
    class(AbeClientInformationData), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Getting Keys', this, this%f_commonStrings%f_GET)
            this%f_abeLicenseInterface => AbeNoLicense_jm_getInstance_0()
            j_licenseClient => AbeLicenseClient_jnew_0()
            this%f_abeLicenseInterface => j_licenseClient%jm_get_1(j_abeClientInformation)
            if (associated(this%f_abeLicenseInterface)) then
                jtemp1 => AbeClientInformationData_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3(('Default Key: ' // this%f_abeLicenseInterface%jm_getKey_1(jtemp1%f_KEY)), this, this%f_commonStrings%f_GET)
            end if
            jresult => this%f_abeLicenseInterface
            return
  end function

  recursive function AbeLicenseInterfaceFactory_jm_isTimeToGetKey_0(this) result(jresult)
    class(AbeLicenseInterfaceFactory), target :: this
    logical :: jresult
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_currentTime
    logical :: jsc_N70114
    logical :: jsc_N70118
    logical :: jsc_N70122
        j_calendar => Calendar_jm_getInstance_0()
        j_currentTime = j_calendar%jm_getTimeInMillis_0()
        jsc_N70122 = (.not. associated(this%f_abeLicenseInterface))
        if (.not. jsc_N70122) then
            jsc_N70122 = JR_same(this%f_abeLicenseInterface, AbeNoLicense_jm_getInstance_0())
        end if
        jsc_N70118 = jsc_N70122
        if (.not. jsc_N70118) then
            jsc_N70118 = (.not. this%f_abeLicenseInterface%jm_hasKey_0())
        end if
        jsc_N70114 = jsc_N70118
        if (.not. jsc_N70114) then
            jsc_N70114 = this%jm_isCheck_0()
        end if
        if ((jsc_N70114 .or. ((j_currentTime - int(this%f_checkPeriod, 8)) > this%f_time))) then
            this%f_abeLicenseInterface => null()
            this%f_time = j_currentTime
            jresult = .true.
            return
        else
            jresult = .false.
        return
        end if
  end function

  recursive subroutine AbeLicenseInterfaceFactory_jm_setCheck_1(this, j_check)
    class(AbeLicenseInterfaceFactory), target :: this
    logical, value :: j_check
        this%f_check = j_check
  end subroutine

  recursive function AbeLicenseInterfaceFactory_jm_isCheck_0(this) result(jresult)
    class(AbeLicenseInterfaceFactory), target :: this
    logical :: jresult
        jresult = this%f_check
        return
  end function
end module AbeLicenseInterfaceFactory_m

