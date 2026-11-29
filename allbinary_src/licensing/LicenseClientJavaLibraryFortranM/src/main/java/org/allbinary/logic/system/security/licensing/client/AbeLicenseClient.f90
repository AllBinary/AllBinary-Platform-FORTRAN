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
! package org.allbinary.logic.system.security.licensing.client
module AbeLicenseClient_m
  use JR_m
  use LicenseInitInfo_m
  use LicenseInitInfoUtil_m
  use LogUtil_m
  use XmlRpcAbeClient_m
  use StringValidationUtil_m
  use AbeClientInformationInterface_m
  use AbeLicenseInterface_m
  use CommonStrings_m
  use BasicArrayList_m
  use XmlRpcAbeLicenseRetrievalClient_m
  implicit none

  type, extends(JObject) :: AbeLicenseClient
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(4) :: f_MINSERVERS = 0
  contains
    procedure :: jm_get_1 => AbeLicenseClient_jm_get_1
  end type


contains

  function AbeLicenseClient_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeLicenseClient), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeLicenseClient)
      jresult => object
    end select
  end function

  recursive function AbeLicenseClient_jnew_0() result(this)
    class(AbeLicenseClient), pointer :: this
    allocate(this)
    this%jclass = 'AbeLicenseClient'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_MINSERVERS = 3
        continue
  end function

  recursive function AbeLicenseClient_jm_get_1(this, j_abeClientInformation) result(jresult)
    class(AbeLicenseClient), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(AbeLicenseInterface), pointer :: jresult
    class(XmlRpcAbeClient), pointer :: j_xmlRpcAbeLicenseClient
    class(AbeLicenseInterface), pointer :: j_abeLicenseInterface
    character(len=:), allocatable :: j_licenseId
    class(BasicArrayList), pointer :: j_servers
    logical :: j_isNewLicenseId
    logical :: j_isBetterServerList
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(LicenseInitInfo), pointer :: j_initInfo
    class(LicenseInitInfoUtil), pointer :: jtemp1
    class(LicenseInitInfoUtil), pointer :: jtemp2
    logical :: jsc_N69791
    logical :: jsc_N69895
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_GET)
            j_xmlRpcAbeLicenseClient => XmlRpcAbeLicenseRetrievalClient_jnew_1(j_abeClientInformation)
            j_abeLicenseInterface => AbeLicenseInterface_jcast(j_xmlRpcAbeLicenseClient%jm_get_1(null()))
            j_licenseId = j_abeLicenseInterface%jm_getLicenseId_0()
            j_servers => j_abeLicenseInterface%jm_getServers_0()
            j_isNewLicenseId = .false.
            j_isBetterServerList = .false.
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N69791 = j_stringValidationUtil%jm_isEmpty_1(j_abeClientInformation%jm_getLicenseId_0())
            if (jsc_N69791) then
                jsc_N69791 = (.not. j_abeClientInformation%jm_isSameId_1(j_licenseId))
            end if
            if (jsc_N69791) then
                j_isNewLicenseId = .true.
            end if
            jsc_N69895 = (j_servers%jm_size_0() >= this%f_MINSERVERS)
            if (jsc_N69895) then
                jsc_N69895 = j_abeClientInformation%jm_isLargerOrDifferentServerList_1(j_servers)
            end if
            if (jsc_N69895) then
                j_isBetterServerList = .true.
            end if
            if ((j_isBetterServerList .or. j_isNewLicenseId)) then
                jtemp1 => LicenseInitInfoUtil_jm_getInstance_0()
                j_initInfo => jtemp1%jm_read_0()
                call j_initInfo%jm_setLicenseId_1(j_licenseId)
                call j_initInfo%jm_setServerList_1(j_servers)
                jtemp2 => LicenseInitInfoUtil_jm_getInstance_0()
                call jtemp2%jm_write_1(j_initInfo)
                call j_abeClientInformation%jm_init_0()
            end if
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_GET)
            jresult => j_abeLicenseInterface
            return
  end function
end module AbeLicenseClient_m

