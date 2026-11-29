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
module AndroidSystemProperties_m
  use JR_m
  use Context_m
  use Build_m
  use ResourceUtil_m
  use StringUtil_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: AndroidSystemProperties
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getDeviceId_0 => AndroidSystemProperties_jm_getDeviceId_0
    procedure :: jm_getDeviceSoftwareVersion_0 => AndroidSystemProperties_jm_getDeviceSoftwareVersion_0
    procedure :: jm_getLine1Number_0 => AndroidSystemProperties_jm_getLine1Number_0
    procedure :: jm_getNetworkCountryIso_0 => AndroidSystemProperties_jm_getNetworkCountryIso_0
    procedure :: jm_getNetworkOperator_0 => AndroidSystemProperties_jm_getNetworkOperator_0
    procedure :: jm_getNetworkOperatorName_0 => AndroidSystemProperties_jm_getNetworkOperatorName_0
    procedure :: jm_getSimCountryIso_0 => AndroidSystemProperties_jm_getSimCountryIso_0
    procedure :: jm_getSimOperator_0 => AndroidSystemProperties_jm_getSimOperator_0
    procedure :: jm_getSimOperatorName_0 => AndroidSystemProperties_jm_getSimOperatorName_0
    procedure :: jm_getSimSerialNumber_0 => AndroidSystemProperties_jm_getSimSerialNumber_0
    procedure :: jm_getSubscriberId_0 => AndroidSystemProperties_jm_getSubscriberId_0
    procedure :: jm_getVoiceMailAlphaTag_0 => AndroidSystemProperties_jm_getVoiceMailAlphaTag_0
    procedure :: jm_getVoiceMailNumber_0 => AndroidSystemProperties_jm_getVoiceMailNumber_0
    procedure :: jm_getNetworkType_0 => AndroidSystemProperties_jm_getNetworkType_0
    procedure :: jm_getPhoneType_0 => AndroidSystemProperties_jm_getPhoneType_0
    procedure :: jm_getBoard_0 => AndroidSystemProperties_jm_getBoard_0
    procedure :: jm_getBrand_0 => AndroidSystemProperties_jm_getBrand_0
    procedure :: jm_getDevice_0 => AndroidSystemProperties_jm_getDevice_0
    procedure :: jm_getFingerprint_0 => AndroidSystemProperties_jm_getFingerprint_0
    procedure :: jm_getHost_0 => AndroidSystemProperties_jm_getHost_0
    procedure :: jm_getId_0 => AndroidSystemProperties_jm_getId_0
    procedure :: jm_getModel_0 => AndroidSystemProperties_jm_getModel_0
    procedure :: jm_getProduct_0 => AndroidSystemProperties_jm_getProduct_0
    procedure :: jm_getTags_0 => AndroidSystemProperties_jm_getTags_0
    procedure :: jm_getTime_0 => AndroidSystemProperties_jm_getTime_0
    procedure :: jm_getType_0 => AndroidSystemProperties_jm_getType_0
    procedure :: jm_getUser_0 => AndroidSystemProperties_jm_getUser_0
  end type

  class(AndroidSystemProperties), pointer, save :: AndroidSystemProperties_jcell_SINGLETON => null()
  logical, save :: AndroidSystemProperties_jset_SINGLETON = .false.

contains

  function AndroidSystemProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidSystemProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidSystemProperties)
      jresult => object
    end select
  end function

  function AndroidSystemProperties_jstatic_SINGLETON() result(jresult)
    class(AndroidSystemProperties), pointer :: jresult
    class(ResourceUtil), pointer :: jtemp1
    if (.not. AndroidSystemProperties_jset_SINGLETON) then
      AndroidSystemProperties_jset_SINGLETON = .true.
      jtemp1 => ResourceUtil_jm_getInstance_0()
    AndroidSystemProperties_jcell_SINGLETON => AndroidSystemProperties_jnew_1(jtemp1%jm_getContext_0())
    end if
    jresult => AndroidSystemProperties_jcell_SINGLETON
  end function

  subroutine AndroidSystemProperties_jsetstatic_SINGLETON(jvalue)
    class(AndroidSystemProperties), target, optional :: jvalue
    AndroidSystemProperties_jset_SINGLETON = .true.
    if (present(jvalue)) then
      AndroidSystemProperties_jcell_SINGLETON => jvalue
    else
      AndroidSystemProperties_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function AndroidSystemProperties_jnew_1(j_context) result(this)
    class(Context), target, optional :: j_context
    class(AndroidSystemProperties), pointer :: this
    allocate(this)
    this%jclass = 'AndroidSystemProperties'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function AndroidSystemProperties_jm_getInstance_0() result(jresult)
    class(AndroidSystemProperties), pointer :: jresult
        jresult => AndroidSystemProperties_jstatic_SINGLETON()
        return
  end function

  recursive function AndroidSystemProperties_jm_getDeviceId_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp2
        jtemp2 => StringUtil_jm_getInstance_0()
        jresult = jtemp2%f_EMPTY_STRING
        return
  end function

  recursive function AndroidSystemProperties_jm_getDeviceSoftwareVersion_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getLine1Number_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getNetworkCountryIso_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getNetworkOperator_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getNetworkOperatorName_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getSimCountryIso_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getSimOperator_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getSimOperatorName_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getSimSerialNumber_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getSubscriberId_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getVoiceMailAlphaTag_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getVoiceMailNumber_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_DISABLE
        return
  end function

  recursive function AndroidSystemProperties_jm_getNetworkType_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function AndroidSystemProperties_jm_getPhoneType_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function AndroidSystemProperties_jm_getBoard_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_BOARD()
        return
  end function

  recursive function AndroidSystemProperties_jm_getBrand_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_BRAND()
        return
  end function

  recursive function AndroidSystemProperties_jm_getDevice_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_DEVICE()
        return
  end function

  recursive function AndroidSystemProperties_jm_getFingerprint_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_FINGERPRINT()
        return
  end function

  recursive function AndroidSystemProperties_jm_getHost_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_HOST()
        return
  end function

  recursive function AndroidSystemProperties_jm_getId_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_ID()
        return
  end function

  recursive function AndroidSystemProperties_jm_getModel_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_MODEL()
        return
  end function

  recursive function AndroidSystemProperties_jm_getProduct_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_PRODUCT()
        return
  end function

  recursive function AndroidSystemProperties_jm_getTags_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_TAGS()
        return
  end function

  recursive function AndroidSystemProperties_jm_getTime_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    integer(8) :: jresult
        jresult = Build_jstatic_TIME()
        return
  end function

  recursive function AndroidSystemProperties_jm_getType_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_TYPE()
        return
  end function

  recursive function AndroidSystemProperties_jm_getUser_0(this) result(jresult)
    class(AndroidSystemProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = Build_jstatic_USER()
        return
  end function
end module AndroidSystemProperties_m

