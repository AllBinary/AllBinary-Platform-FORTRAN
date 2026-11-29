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
! package org.allbinary.logic.system.security.licensing.registration
module LicenseRegistrationUtil_m
  use JR_m
  use CommonStrings_m
  use PreLogUtil_m
  use AbeClientInformationInterface_m
  use SpecialMessageUtil_m
  use CommonLabels_m
  use ABHashtable_m
  use RegistrationConfiguration_m
  use XmlRpcRemoteLicenseRegistrationClient_m
  implicit none

  type, extends(JObject) :: LicenseRegistrationUtil
  end type


contains

  function LicenseRegistrationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseRegistrationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseRegistrationUtil)
      jresult => object
    end select
  end function

  recursive function LicenseRegistrationUtil_jnew_0() result(this)
    class(LicenseRegistrationUtil), pointer :: this
    allocate(this)
    this%jclass = 'LicenseRegistrationUtil'
        continue
  end function

  recursive subroutine LicenseRegistrationUtil_jm_process_2(j_abeClientInformation, j_registrationId)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_registrationId
    class(CommonStrings), pointer :: j_commonStrings
    class(RegistrationConfiguration), pointer :: j_registrationConfiguration
    class(ABHashtable), pointer :: j_hashtable
    class(CommonLabels), pointer :: jtemp1
    class(RegistrationConfiguration), pointer :: jtemp2
    class(SpecialMessageUtil), pointer :: jtemp3
    class(XmlRpcRemoteLicenseRegistrationClient), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_commonStrings => CommonStrings_jm_getInstance_0()
            jtemp1 => CommonLabels_jm_getInstance_0()
            call PreLogUtil_jm_put_3((jtemp1%f_START_LABEL // 'License Registration'), 'LicenseRegistrationUtil', j_commonStrings%f_PROCESS)
            j_registrationConfiguration => RegistrationConfiguration_jm_getInstance_0()
            call j_registrationConfiguration%jm_setRegistrationCode_1(j_registrationId)
            call j_registrationConfiguration%jm_write_0()
            j_hashtable => j_abeClientInformation%jm_toHashtable_0()
            jtemp2 => RegistrationConfiguration_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(jtemp2%f_NAME, j_registrationId)
            jtemp3 => SpecialMessageUtil_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2('message', jtemp3%jm_get_0())
            jtemp4 => XmlRpcRemoteLicenseRegistrationClient_jnew_1(j_abeClientInformation)
            jdiscardRef => jtemp4%jm_get_1(j_hashtable)
  end subroutine
end module LicenseRegistrationUtil_m

