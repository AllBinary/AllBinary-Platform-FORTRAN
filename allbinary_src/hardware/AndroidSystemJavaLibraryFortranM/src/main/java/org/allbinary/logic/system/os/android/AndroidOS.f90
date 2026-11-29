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
! package org.allbinary.logic.system.os.android
module AndroidOS_m
  use JR_m
  use AndroidInfoFactory_m
  use StringMaker_m
  use GenericOperatingSystem_m
  use CommonSeps_m
  use AndroidSystemProperties_m
  use String_m
  implicit none

  type, extends(GenericOperatingSystem) :: AndroidOS
    class(StringMaker), pointer :: f_stringBuffer => null()
    character(len=:), allocatable :: f_DEVICE_ID
    character(len=:), allocatable :: f_DEVICE_SOFTWARE_VERSION
    character(len=:), allocatable :: f_LINE_1_NUMBER
    character(len=:), allocatable :: f_OUYA
  contains
    procedure :: jm_isOverScan_0 => AndroidOS_jm_isOverScan_0
    procedure :: jm_getOverScanXPercent_0 => AndroidOS_jm_getOverScanXPercent_0
    procedure :: jm_getOverScanYPercent_0 => AndroidOS_jm_getOverScanYPercent_0
    procedure :: jm_toString_0 => AndroidOS_jm_toString_0
  end type


contains

  function AndroidOS_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidOS), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidOS)
      jresult => object
    end select
  end function

  recursive function AndroidOS_jnew_0() result(this)
    class(AndroidOS), pointer :: this
    integer(4) :: j_SDK_VERSION
    class(AndroidSystemProperties), pointer :: j_properties
    class(CommonSeps), pointer :: j_commonStrings
    class(AndroidInfoFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AndroidOS'
    this%f_DEVICE_ID = ''
    this%f_DEVICE_SOFTWARE_VERSION = ''
    this%f_LINE_1_NUMBER = ''
    this%f_OUYA = ''
    this%f_stringBuffer => StringMaker_jnew_0()
    this%f_DEVICE_ID = 'DeviceId'
    this%f_DEVICE_SOFTWARE_VERSION = 'DeviceSoftwareVersion'
    this%f_LINE_1_NUMBER = 'Line1Number'
    this%f_OUYA = 'ouya'
        jtemp1 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp1%jm_getVersion_0()
        if ((j_SDK_VERSION > 10)) then
            this%f_scalable = .true.
        end if
        j_properties => AndroidSystemProperties_jm_getInstance_0()
        j_commonStrings => CommonSeps_jm_getInstance_0()
        jdiscardRef => this%f_stringBuffer%jm_append_1(this%f_DEVICE_ID)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getDeviceId_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1(this%f_DEVICE_SOFTWARE_VERSION)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getDeviceSoftwareVersion_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1(this%f_LINE_1_NUMBER)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getLine1Number_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('NetworkCountryIso')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getNetworkCountryIso_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('NetworkOperator')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getNetworkOperator_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('NetworkOperatorName')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getNetworkOperatorName_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('NetworkType')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_appendint_1(j_properties%jm_getNetworkType_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('PhoneType')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_appendint_1(j_properties%jm_getPhoneType_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('SimCountryIso')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getSimCountryIso_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('SimOperator')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getSimOperator_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('SimOperatorName')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getSimOperatorName_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('SimSerialNumber')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getSimSerialNumber_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('SubscriberId')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getSubscriberId_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('VoiceMailAlphaTag')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getVoiceMailAlphaTag_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
        jdiscardRef => this%f_stringBuffer%jm_append_1('VoiceMailNumber')
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_EQUALS)
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_properties%jm_getVoiceMailNumber_0())
        jdiscardRef => this%f_stringBuffer%jm_append_1(j_commonStrings%f_SPACE)
  end function

  recursive function AndroidOS_jm_isOverScan_0(this) result(jresult)
    class(AndroidOS), target :: this
    logical :: jresult
    class(AndroidSystemProperties), pointer :: j_properties
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
        j_properties => AndroidSystemProperties_jm_getInstance_0()
        jtemp3 = j_properties%jm_getDevice_0()
        jtemp2 = JR_toLowerCase(jtemp3)
        if ((JR_indexOf(jtemp2, this%f_OUYA) >= 0)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidOS_jm_getOverScanXPercent_0(this) result(jresult)
    class(AndroidOS), target :: this
    integer(4) :: jresult
        jresult = 90
        return
  end function

  recursive function AndroidOS_jm_getOverScanYPercent_0(this) result(jresult)
    class(AndroidOS), target :: this
    integer(4) :: jresult
        jresult = 90
        return
  end function

  recursive function AndroidOS_jm_toString_0(this) result(jresult)
    class(AndroidOS), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_osBuffer
    class(CommonSeps), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_osBuffer => StringMaker_jnew_0()
        jdiscardRef => j_osBuffer%jm_append_1(this%GenericOperatingSystem%jm_toString_0())
        jtemp4 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_osBuffer%jm_append_1(jtemp4%f_SPACE)
        jdiscardRef => j_osBuffer%jm_append_1(JR_unescape('Other System Info: \n'))
        jdiscardRef => j_osBuffer%jm_append_1(this%f_stringBuffer%jm_toString_0())
        jresult = j_osBuffer%jm_toString_0()
        return
  end function
end module AndroidOS_m

function AndroidOS_jnew_0_jext() result(this)
  use AndroidOS_m, only: JObject, AndroidOS_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidOS_jnew_0()
end function

