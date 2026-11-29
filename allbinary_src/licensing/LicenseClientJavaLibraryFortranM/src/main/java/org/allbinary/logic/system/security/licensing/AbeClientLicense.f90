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
module AbeClientLicense_m
  use JR_m
  use StdUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AbeLicenseInterface_m
  use LicenseType_m
  use AbeClientInformationData_m
  use LicenseTypeFactory_m
  implicit none

  type, extends(AbeLicenseInterface) :: AbeClientLicense
    class(ABHashtable), pointer :: f_hashtable => null()
    character(len=:), allocatable :: f_id
    class(BasicArrayList), pointer :: f_servers => null()
    character(len=:), allocatable :: f_special
    class(LicenseType), pointer :: f_licenseType => null()
  contains
    procedure :: jm_hasKey_0 => AbeClientLicense_jm_hasKey_0
    procedure :: jm_getKey_1 => AbeClientLicense_jm_getKey_1
    procedure :: jm_getLicenseId_0 => AbeClientLicense_jm_getLicenseId_0
    procedure :: jm_getServers_0 => AbeClientLicense_jm_getServers_0
    procedure :: jm_isValid_0 => AbeClientLicense_jm_isValid_0
    procedure :: jm_toString_0 => AbeClientLicense_jm_toString_0
    procedure :: jm_setSpecial_1 => AbeClientLicense_jm_setSpecial_1
    procedure :: jm_getSpecial_0 => AbeClientLicense_jm_getSpecial_0
    procedure :: jm_getLicenseType_0 => AbeClientLicense_jm_getLicenseType_0
  end type


contains

  function AbeClientLicense_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeClientLicense), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeClientLicense)
      jresult => object
    end select
  end function

  recursive function AbeClientLicense_jnew_1(j_hashtable) result(this)
    class(ABHashtable), target, optional :: j_hashtable
    class(AbeClientLicense), pointer :: this
    class(AbeClientInformationData), pointer :: j_abeClientInformationData
    class(JObject), pointer :: j_keyValue
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    integer(4) :: j_index
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_licenseTypeString
    class(StdUtil), pointer :: jtemp1
    class(LicenseTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AbeClientLicense'
    this%f_id = ''
    this%f_special = ''
    
    
    
    
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_hashtable => jtemp1%jm_createHashtable_0()
        j_abeClientInformationData => AbeClientInformationData_jm_getInstance_0()
        j_keyValue => j_hashtable%jm_get_1(JR_boxString(j_abeClientInformationData%f_KEY))
        if (associated(j_keyValue)) then
            if ((JR_className(j_keyValue) == 'String')) then
                jdiscardRef => this%f_hashtable%jm_put_2(j_abeClientInformationData%f_KEY, j_keyValue)
            end if
        end if
        this%f_id = JR_toString(j_hashtable%jm_get_1(JR_boxString(j_abeClientInformationData%f_LICENSEID)))
        j_vector => BasicArrayList_jcast(j_hashtable%jm_get_1(JR_boxString(j_abeClientInformationData%f_LICENSESERVERS)))
        this%f_servers => BasicArrayListD_jnew_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            jdiscardBoolean = this%f_servers%jm_add_1(j_vector%jm_get_1(j_index))
            j_index = j_index + 1
        end do
        j_stringUtil => StringUtil_jm_getInstance_0()
        call this%jm_setSpecial_1(j_stringUtil%jm_getNonNull_1(JR_toString(j_hashtable%jm_get_1(JR_boxString(j_abeClientInformationData%f_SPECIAL)))))
        j_licenseTypeString = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashtable%jm_get_1(JR_boxString(j_abeClientInformationData%f_LICENSE_TYPE))))
        jtemp2 => LicenseTypeFactory_jm_getInstance_0()
        this%f_licenseType => jtemp2%jm_getInstance_1(j_licenseTypeString)
  end function

  recursive function AbeClientLicense_jm_hasRequiredKeys_1(j_resultHashtable) result(jresult)
    class(ABHashtable), target, optional :: j_resultHashtable
    logical :: jresult
    class(AbeClientInformationData), pointer :: j_abeClientInformationData
    logical :: jsc_N69670
    logical :: jsc_N69674
    logical :: jsc_N69678
        j_abeClientInformationData => AbeClientInformationData_jm_getInstance_0()
        jsc_N69678 = j_resultHashtable%jm_containsKey_1(JR_boxString(j_abeClientInformationData%f_LICENSEID))
        if (jsc_N69678) then
            jsc_N69678 = j_resultHashtable%jm_containsKey_1(JR_boxString(j_abeClientInformationData%f_LICENSESERVERS))
        end if
        jsc_N69674 = jsc_N69678
        if (jsc_N69674) then
            jsc_N69674 = j_resultHashtable%jm_containsKey_1(JR_boxString(j_abeClientInformationData%f_KEY))
        end if
        jsc_N69670 = jsc_N69674
        if (jsc_N69670) then
            jsc_N69670 = j_resultHashtable%jm_containsKey_1(JR_boxString(j_abeClientInformationData%f_LICENSE_TYPE))
        end if
        if (jsc_N69670) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function AbeClientLicense_jm_hasKey_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    logical :: jresult
        jresult = this%jm_isValid_0()
        return
  end function

  recursive function AbeClientLicense_jm_getKey_1(this, j_keyName) result(jresult)
    class(AbeClientLicense), target :: this
    character(len=*), intent(in) :: j_keyName
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_hashtable%jm_get_1(JR_boxString(j_keyName)))
        return
  end function

  recursive function AbeClientLicense_jm_getLicenseId_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_id
        return
  end function

  recursive function AbeClientLicense_jm_getServers_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_servers
        return
  end function

  recursive function AbeClientLicense_jm_isValid_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    logical :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(AbeClientInformationData), pointer :: jtemp3
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        jtemp3 => AbeClientInformationData_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(this%jm_getKey_1(jtemp3%f_KEY)))) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AbeClientLicense_jm_toString_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_BREAK
    class(BasicArrayList), pointer :: j_serverVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextServerString
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_BREAK = '<br/>'
        jdiscardRef => j_stringBuffer%jm_append_1('License Id: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getLicenseId_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_BREAK)
        jdiscardRef => j_stringBuffer%jm_append_1('Is Valid: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isValid_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_BREAK)
        jdiscardRef => j_stringBuffer%jm_append_1('Keys: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_hashtable%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_BREAK)
        j_serverVector => this%jm_getServers_0()
        j_size = j_serverVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_nextServerString = JR_toString(j_serverVector%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_append_1('Server: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_nextServerString)
            jdiscardRef => j_stringBuffer%jm_append_1(j_BREAK)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine AbeClientLicense_jm_setSpecial_1(this, j_special)
    class(AbeClientLicense), target :: this
    character(len=*), intent(in) :: j_special
        this%f_special = j_special
  end subroutine

  recursive function AbeClientLicense_jm_getSpecial_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special
        return
  end function

  recursive function AbeClientLicense_jm_getLicenseType_0(this) result(jresult)
    class(AbeClientLicense), target :: this
    class(LicenseType), pointer :: jresult
        jresult => this%f_licenseType
        return
  end function
end module AbeClientLicense_m

