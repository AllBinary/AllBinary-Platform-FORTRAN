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
! package org.allbinary
module AllBinaryAndroidGameInitializationUtil_m
  use JR_m
  use LicenseInitInfoUtil_m
  use ResourceUtil_m
  use PartnerIdentifierFileUtil_m
  use Integer_m
  use AndroidResources_m
  implicit none

  type, extends(JObject) :: AllBinaryAndroidGameInitializationUtil
  end type


contains

  function AllBinaryAndroidGameInitializationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryAndroidGameInitializationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryAndroidGameInitializationUtil)
      jresult => object
    end select
  end function

  function AllBinaryAndroidGameInitializationUtil_jnew_0() result(this)
    class(AllBinaryAndroidGameInitializationUtil), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryAndroidGameInitializationUtil'
  end function

  recursive subroutine AllBinaryAndroidGameInitializationUtil_jm_init_0()
    class(ResourceUtil), pointer :: j_resourceUtil
    class(AndroidResources), pointer :: j_androidResources
    class(LicenseInitInfoUtil), pointer :: j_licenseInitInfoUtil
    class(PartnerIdentifierFileUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_resourceUtil => ResourceUtil_jm_getInstance_0()
        j_androidResources => AndroidResources_jm_getInstance_0()
        j_licenseInitInfoUtil => LicenseInitInfoUtil_jm_getInstance_0()
        call j_resourceUtil%jm_addResource_2(j_licenseInitInfoUtil%f_INITFILENAME, JR_intString(j_androidResources%f_raw%f_licenseinitdata))
        jtemp1 => PartnerIdentifierFileUtil_jm_getInstance_0()
        call j_resourceUtil%jm_addResource_2(jtemp1%f_FILE_NAME, JR_intString(j_androidResources%f_raw%f_partner))
        call j_resourceUtil%jm_addResource_2(j_licenseInitInfoUtil%f_ABOUT, JR_intString(j_androidResources%f_raw%f_about))
  end subroutine
end module AllBinaryAndroidGameInitializationUtil_m

