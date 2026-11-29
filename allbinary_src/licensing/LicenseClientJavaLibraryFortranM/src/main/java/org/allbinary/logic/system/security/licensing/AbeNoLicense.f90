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
module AbeNoLicense_m
  use JR_m
  use StringUtil_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AbeLicenseInterface_m
  use LicenseTypeFactory_m
  use LicenseType_m
  implicit none

  type, extends(AbeLicenseInterface) :: AbeNoLicense
    class(BasicArrayList), pointer :: f_serverVector => null()
  contains
    procedure :: jm_hasKey_0 => AbeNoLicense_jm_hasKey_0
    procedure :: jm_getKey_1 => AbeNoLicense_jm_getKey_1
    procedure :: jm_getLicenseId_0 => AbeNoLicense_jm_getLicenseId_0
    procedure :: jm_getSpecial_0 => AbeNoLicense_jm_getSpecial_0
    procedure :: jm_getServers_0 => AbeNoLicense_jm_getServers_0
    procedure :: jm_isValid_0 => AbeNoLicense_jm_isValid_0
    procedure :: jm_getLicenseType_0 => AbeNoLicense_jm_getLicenseType_0
  end type

  class(AbeNoLicense), pointer, save :: AbeNoLicense_jcell_abeNoLicense => null()
  logical, save :: AbeNoLicense_jset_abeNoLicense = .false.

contains

  function AbeNoLicense_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeNoLicense), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeNoLicense)
      jresult => object
    end select
  end function

  function AbeNoLicense_jstatic_abeNoLicense() result(jresult)
    class(AbeNoLicense), pointer :: jresult
    if (.not. AbeNoLicense_jset_abeNoLicense) then
      AbeNoLicense_jset_abeNoLicense = .true.
      AbeNoLicense_jcell_abeNoLicense => AbeNoLicense_jnew_0()
    end if
    jresult => AbeNoLicense_jcell_abeNoLicense
  end function

  subroutine AbeNoLicense_jsetstatic_abeNoLicense(jvalue)
    class(AbeNoLicense), target, optional :: jvalue
    AbeNoLicense_jset_abeNoLicense = .true.
    if (present(jvalue)) then
      AbeNoLicense_jcell_abeNoLicense => jvalue
    else
      AbeNoLicense_jcell_abeNoLicense => null()
    end if
  end subroutine

  recursive function AbeNoLicense_jnew_0() result(this)
    class(AbeNoLicense), pointer :: this
    allocate(this)
    this%jclass = 'AbeNoLicense'
    this%f_serverVector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function AbeNoLicense_jm_getInstance_0() result(jresult)
    class(AbeNoLicense), pointer :: jresult
        jresult => AbeNoLicense_jstatic_abeNoLicense()
        return
  end function

  recursive function AbeNoLicense_jm_hasKey_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function AbeNoLicense_jm_getKey_1(this, j_keyName) result(jresult)
    class(AbeNoLicense), target :: this
    character(len=*), intent(in) :: j_keyName
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp1
        jtemp1 => StringUtil_jm_getInstance_0()
        jresult = jtemp1%f_EMPTY_STRING
        return
  end function

  recursive function AbeNoLicense_jm_getLicenseId_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp2
        jtemp2 => StringUtil_jm_getInstance_0()
        jresult = jtemp2%f_EMPTY_STRING
        return
  end function

  recursive function AbeNoLicense_jm_getSpecial_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp3
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult = jtemp3%f_EMPTY_STRING
        return
  end function

  recursive function AbeNoLicense_jm_getServers_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_serverVector
        return
  end function

  recursive function AbeNoLicense_jm_isValid_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function AbeNoLicense_jm_getLicenseType_0(this) result(jresult)
    class(AbeNoLicense), target :: this
    class(LicenseType), pointer :: jresult
    class(LicenseTypeFactory), pointer :: jtemp4
        jtemp4 => LicenseTypeFactory_jm_getInstance_0()
        jresult => jtemp4%f_UNKNOWN
        return
  end function
end module AbeNoLicense_m

