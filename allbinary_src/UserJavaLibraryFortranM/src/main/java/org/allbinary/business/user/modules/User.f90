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
! package org.allbinary.business.user.modules
module User_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use UserData_m
  use UserInterface_m
  use UserConfigurationDomDocumentMapping_m
  use UserConfigurationInterface_m
  use UserConfigurationInterfaceFactory_m
  use Password_m
  use UserRole_m
  use UserRoleB_m
  use UserRoleData_m
  use UserName_m
  use StdUtil_m
  use RequestParams_m
  use WeblisketSessionData_m
  use WeblisketSessionInterface_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use Boolean_m
  use Long_m
  implicit none

  type, extends(UserInterface) :: User
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_prefixName
    character(len=:), allocatable :: f_firstName
    character(len=:), allocatable :: f_lastName
    character(len=:), allocatable :: f_middleName
    character(len=:), allocatable :: f_suffixName
    character(len=:), allocatable :: f_company
    character(len=:), allocatable :: f_positionAtCompany
    character(len=:), allocatable :: f_mainEmail
    character(len=:), allocatable :: f_secondaryEmail
    character(len=:), allocatable :: f_homePhone
    character(len=:), allocatable :: f_cellPhone
    character(len=:), allocatable :: f_workPhone
    character(len=:), allocatable :: f_otherContact
    character(len=:), allocatable :: f_electronicDevice
    character(len=:), allocatable :: f_fax
    class(UserRole), pointer :: f_role => null()
    character(len=:), allocatable :: f_encryption
    character(len=:), allocatable :: f_secret
    class(Password), pointer :: f_password => null()
    character(len=:), allocatable :: f_enable
    character(len=:), allocatable :: f_permissions
    class(UserConfigurationInterface), pointer :: f_userConfigurationInterface => null()
  contains
    procedure :: jm_getFormData_1 => User_jm_getFormData_1
    procedure :: jm_isValid_0 => User_jm_isValid_0
    procedure :: jm_validationInfo_0 => User_jm_validationInfo_0
    procedure :: jm_setUserName_1 => User_jm_setUserName_1
    procedure :: jm_setPrefixName_1 => User_jm_setPrefixName_1
    procedure :: jm_setFirstName_1 => User_jm_setFirstName_1
    procedure :: jm_setLastName_1 => User_jm_setLastName_1
    procedure :: jm_setMiddleName_1 => User_jm_setMiddleName_1
    procedure :: jm_setSuffixName_1 => User_jm_setSuffixName_1
    procedure :: jm_setCompany_1 => User_jm_setCompany_1
    procedure :: jm_setPositionAtCompany_1 => User_jm_setPositionAtCompany_1
    procedure :: jm_setMainEmail_1 => User_jm_setMainEmail_1
    procedure :: jm_setSecondaryEmail_1 => User_jm_setSecondaryEmail_1
    procedure :: jm_setHomePhone_1 => User_jm_setHomePhone_1
    procedure :: jm_setCellPhone_1 => User_jm_setCellPhone_1
    procedure :: jm_setWorkPhone_1 => User_jm_setWorkPhone_1
    procedure :: jm_setOtherContact_1 => User_jm_setOtherContact_1
    procedure :: jm_setElectronicContact_1 => User_jm_setElectronicContact_1
    procedure :: jm_setFax_1 => User_jm_setFax_1
    procedure :: jm_setRole_1 => User_jm_setRole_1
    procedure :: jm_setPermissions_1 => User_jm_setPermissions_1
    procedure :: jm_setEncryption_1 => User_jm_setEncryption_1
    procedure :: jm_setSecret_1 => User_jm_setSecret_1
    procedure :: jm_setPassword_1 => User_jm_setPassword_1
    procedure :: jm_enable_0 => User_jm_enable_0
    procedure :: jm_disable_0 => User_jm_disable_0
    procedure :: jm_setEnable_1 => User_jm_setEnable_1
    procedure :: jm_getUserName_0 => User_jm_getUserName_0
    procedure :: jm_getPrefixName_0 => User_jm_getPrefixName_0
    procedure :: jm_getFirstName_0 => User_jm_getFirstName_0
    procedure :: jm_getLastName_0 => User_jm_getLastName_0
    procedure :: jm_getMiddleName_0 => User_jm_getMiddleName_0
    procedure :: jm_getSuffixName_0 => User_jm_getSuffixName_0
    procedure :: jm_getCompany_0 => User_jm_getCompany_0
    procedure :: jm_getPositionAtCompany_0 => User_jm_getPositionAtCompany_0
    procedure :: jm_getMainEmail_0 => User_jm_getMainEmail_0
    procedure :: jm_getSecondaryEmail_0 => User_jm_getSecondaryEmail_0
    procedure :: jm_getHomePhone_0 => User_jm_getHomePhone_0
    procedure :: jm_getCellPhone_0 => User_jm_getCellPhone_0
    procedure :: jm_getWorkPhone_0 => User_jm_getWorkPhone_0
    procedure :: jm_getOtherContact_0 => User_jm_getOtherContact_0
    procedure :: jm_getElectronicContact_0 => User_jm_getElectronicContact_0
    procedure :: jm_getFax_0 => User_jm_getFax_0
    procedure :: jm_getRole_0 => User_jm_getRole_0
    procedure :: jm_getPermissions_0 => User_jm_getPermissions_0
    procedure :: jm_getEncryption_0 => User_jm_getEncryption_0
    procedure :: jm_getSecret_0 => User_jm_getSecret_0
    procedure :: jm_getPassword_0 => User_jm_getPassword_0
    procedure :: jm_toVector_0 => User_jm_toVector_0
    procedure :: jm_toHashMap_0 => User_jm_toHashMap_0
    procedure :: jm_toPasswordHashMap_0 => User_jm_toPasswordHashMap_0
    procedure :: jm_validateSession_1 => User_jm_validateSession_1
    procedure :: jm_updateSession_1 => User_jm_updateSession_1
    procedure :: jm_isSessionValid_0 => User_jm_isSessionValid_0
    procedure :: jm_getKey_0 => User_jm_getKey_0
    procedure :: jm_toValidationInfoDoc_0 => User_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => User_jm_toValidationInfoNode_1
    procedure :: jm_getUserConfigurationInterface_0 => User_jm_getUserConfigurationInterface_0
    procedure :: jm_setUserConfigurationInterface_1 => User_jm_setUserConfigurationInterface_1
  end type


contains

  function User_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(User), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (User)
      jresult => object
    end select
  end function

  recursive function User_jnew_0() result(this)
    class(User), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'User'
    this%f_userName = ''
    this%f_prefixName = ''
    this%f_firstName = ''
    this%f_lastName = ''
    this%f_middleName = ''
    this%f_suffixName = ''
    this%f_company = ''
    this%f_positionAtCompany = ''
    this%f_mainEmail = ''
    this%f_secondaryEmail = ''
    this%f_homePhone = ''
    this%f_cellPhone = ''
    this%f_workPhone = ''
    this%f_otherContact = ''
    this%f_electronicDevice = ''
    this%f_fax = ''
    this%f_encryption = ''
    this%f_secret = ''
    this%f_enable = ''
    this%f_permissions = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_userConfigurationInterface => UserConfigurationInterfaceFactory_jm_getInstance_0()
        jtemp1 => StringUtil_jm_getInstance_0()
        this%f_password => Password_jnew_1(jtemp1%f_EMPTY_STRING)
  end function

  recursive function User_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(User), pointer :: this
    class(RequestParams), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'User'
    this%f_userName = ''
    this%f_prefixName = ''
    this%f_firstName = ''
    this%f_lastName = ''
    this%f_middleName = ''
    this%f_suffixName = ''
    this%f_company = ''
    this%f_positionAtCompany = ''
    this%f_mainEmail = ''
    this%f_secondaryEmail = ''
    this%f_homePhone = ''
    this%f_cellPhone = ''
    this%f_workPhone = ''
    this%f_otherContact = ''
    this%f_electronicDevice = ''
    this%f_fax = ''
    this%f_encryption = ''
    this%f_secret = ''
    this%f_enable = ''
    this%f_permissions = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        jtemp2 => RequestParams_jnew_1(j_request)
        call this%jm_getFormData_1(jtemp2%jm_toHashMap_0())
        this%f_userConfigurationInterface => UserConfigurationInterfaceFactory_jm_getInstance_1(this%jm_getRole_0())
  end function

  recursive function User_jnew_1b(j_userHashMap) result(this)
    class(HashMap), target, optional :: j_userHashMap
    class(User), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'User'
    this%f_userName = ''
    this%f_prefixName = ''
    this%f_firstName = ''
    this%f_lastName = ''
    this%f_middleName = ''
    this%f_suffixName = ''
    this%f_company = ''
    this%f_positionAtCompany = ''
    this%f_mainEmail = ''
    this%f_secondaryEmail = ''
    this%f_homePhone = ''
    this%f_cellPhone = ''
    this%f_workPhone = ''
    this%f_otherContact = ''
    this%f_electronicDevice = ''
    this%f_fax = ''
    this%f_encryption = ''
    this%f_secret = ''
    this%f_enable = ''
    this%f_permissions = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_getFormData_1(j_userHashMap)
        this%f_userConfigurationInterface => UserConfigurationInterfaceFactory_jm_getInstance_1(this%jm_getRole_0())
  end function

  recursive subroutine User_jm_getFormData_1(this, j_userHashMap)
    class(User), target :: this
    class(HashMap), target, optional :: j_userHashMap
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_passwordString
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_encryption
    character(len=:), allocatable :: j_secret
    class(UserName), pointer :: jtemp3
    class(EntryData), pointer :: jtemp4
    class(StoreFrontData), pointer :: jtemp5
    class(StoreFrontData), pointer :: jtemp6
    class(EntryData), pointer :: jtemp7
    logical :: jsc_N77117
    logical :: jsc_N79066
        jtemp3 => UserName_jnew_1(j_userHashMap)
        this%f_userName = jtemp3%jm_get_0()
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_passwordString = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_PASSWORD())))
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        jsc_N77117 = j_stringValidationUtil%jm_isEmpty_1(this%f_userName)
        if (jsc_N77117) then
            jsc_N77117 = j_stringValidationUtil%jm_isEmpty_1(j_passwordString)
        end if
        if (jsc_N77117) then
            this%f_userName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())))
            j_passwordString = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(WeblisketSessionData_jstatic_REMOVABLEPASSWORD())))
        end if
        jtemp4 => EntryData_jm_getInstance_0()
        j_encryption = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(jtemp4%f_ENCRYPTION)))
        j_secret = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_SECRET())))
        this%f_password => Password_jnew_1(j_passwordString)
        this%f_prefixName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_PREFIXNAME())))
        this%f_firstName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_FIRSTNAME())))
        this%f_lastName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_LASTNAME())))
        this%f_middleName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_MIDDLENAME())))
        this%f_suffixName = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_SUFFIXNAME())))
        this%f_company = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_COMPANY())))
        this%f_positionAtCompany = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_POSITIONATCOMPANY())))
        this%f_mainEmail = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_MAINEMAIL())))
        this%f_secondaryEmail = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_SECONDARYEMAIL())))
        this%f_homePhone = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_HOMEPHONE())))
        this%f_cellPhone = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_CELLPHONE())))
        this%f_workPhone = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_WORKPHONE())))
        this%f_otherContact = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_OTHERCONTACT())))
        this%f_electronicDevice = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_ELECTRONICDEVICE())))
        this%f_fax = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_FAX())))
        associate (jstatic_N78945 => UserRoleData_jstatic_NAME())
        this%f_role => UserRoleB_jm_getRole_1(JR_toString(j_userHashMap%jm_get_1(JR_toString(jstatic_N78945))))
        end associate
        this%f_permissions = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(UserData_jstatic_PERMISSIONS())))
        jsc_N79066 = (.not. j_stringValidationUtil%jm_isEmpty_1(this%f_permissions))
        if (jsc_N79066) then
            jtemp5 => StoreFrontData_jm_getInstance_0()
            jsc_N79066 = (JR_compareTo(this%f_permissions, jtemp5%f_NAME) == 0)
        end if
        if (jsc_N79066) then
            jtemp6 => StoreFrontData_jm_getInstance_0()
        this%f_permissions = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(jtemp6%f_NAME)))
        else if (.false.) then
            this%f_permissions = 'No Permissions'
        end if
        jtemp7 => EntryData_jm_getInstance_0()
        this%f_enable = j_stringUtil%jm_getNonNull_1(JR_toString(j_userHashMap%jm_get_1(jtemp7%f_ENABLE)))
  end subroutine

  recursive function User_jm_isValid_0(this) result(jresult)
    class(User), target :: this
    logical :: jresult
    logical :: j_valid
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(CommonStrings), pointer :: j_commonStrings
    logical :: jtemp8
    class(UserName), pointer :: jtemp9
    logical :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    logical :: jsc_N79944
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            jtemp9 => UserName_jm_getInstance_0()
            jtemp8 = jtemp9%jm_isValid_1(this%f_userName)
            if ((.not. jtemp8)) then
                j_valid = .false.
            end if
            jtemp10 = this%f_password%jm_isValid_0()
            if ((.not. jtemp10)) then
                j_valid = .false.
            end if
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_firstName, 1, UserData_jstatic_MAXLEN()))) then
                j_valid = .false.
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_lastName, 1, UserData_jstatic_MAXLEN()))) then
                j_valid = .false.
            end if
            jsc_N79944 = (.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_mainEmail, 1, UserData_jstatic_MAXLEN()))
            if (.not. jsc_N79944) then
                jsc_N79944 = (JR_indexOf(this%f_mainEmail, '@') == (-1))
            end if
            if (jsc_N79944) then
                j_valid = .false.
            end if
            jresult = j_valid
            return
  end function

  recursive function User_jm_validationInfo_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp12
    logical :: jsc_N80738
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(UserName_jm_getValidationInfo_1(this%f_userName))
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_password%jm_getValidationInfo_0())
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_firstName, 1, UserData_jstatic_MAXLEN()))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid First Name.<br />')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_lastName, 1, UserData_jstatic_MAXLEN()))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid Last Name.<br />')
            end if
            jsc_N80738 = (.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_mainEmail, 1, UserData_jstatic_MAXLEN()))
            if (.not. jsc_N80738) then
                jsc_N80738 = (JR_indexOf(this%f_mainEmail, '@') == (-1))
            end if
            if (jsc_N80738) then
                jdiscardRef => j_stringBuffer%jm_append_1('Please enter a valid email address.<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive subroutine User_jm_setUserName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userName = j_value
  end subroutine

  recursive subroutine User_jm_setPrefixName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_prefixName = j_value
  end subroutine

  recursive subroutine User_jm_setFirstName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_firstName = j_value
  end subroutine

  recursive subroutine User_jm_setLastName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_lastName = j_value
  end subroutine

  recursive subroutine User_jm_setMiddleName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_middleName = j_value
  end subroutine

  recursive subroutine User_jm_setSuffixName_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_suffixName = j_value
  end subroutine

  recursive subroutine User_jm_setCompany_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_company = j_value
  end subroutine

  recursive subroutine User_jm_setPositionAtCompany_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_positionAtCompany = j_value
  end subroutine

  recursive subroutine User_jm_setMainEmail_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_mainEmail = j_value
  end subroutine

  recursive subroutine User_jm_setSecondaryEmail_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_secondaryEmail = j_value
  end subroutine

  recursive subroutine User_jm_setHomePhone_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_homePhone = j_value
  end subroutine

  recursive subroutine User_jm_setCellPhone_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_cellPhone = j_value
  end subroutine

  recursive subroutine User_jm_setWorkPhone_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_workPhone = j_value
  end subroutine

  recursive subroutine User_jm_setOtherContact_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_otherContact = j_value
  end subroutine

  recursive subroutine User_jm_setElectronicContact_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_electronicDevice = j_value
  end subroutine

  recursive subroutine User_jm_setFax_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_fax = j_value
  end subroutine

  recursive subroutine User_jm_setRole_1(this, j_aRole)
    class(User), target :: this
    class(UserRole), target, optional :: j_aRole
        this%f_role => j_aRole
  end subroutine

  recursive subroutine User_jm_setPermissions_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_permissions = j_value
  end subroutine

  recursive subroutine User_jm_setEncryption_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_encryption = j_value
  end subroutine

  recursive subroutine User_jm_setSecret_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
        this%f_secret = j_value
  end subroutine

  recursive subroutine User_jm_setPassword_1(this, j_value)
    class(User), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_password%jm_set_1(j_value)
  end subroutine

  recursive subroutine User_jm_enable_0(this)
    class(User), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setEnable_1('Yes')
  end subroutine

  recursive subroutine User_jm_disable_0(this)
    class(User), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setEnable_1('No')
  end subroutine

  recursive subroutine User_jm_setEnable_1(this, j_enable)
    class(User), target :: this
    character(len=*), intent(in) :: j_enable
        this%f_enable = j_enable
  end subroutine

  recursive function User_jm_getUserName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function User_jm_getPrefixName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_prefixName
        return
  end function

  recursive function User_jm_getFirstName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_firstName
        return
  end function

  recursive function User_jm_getLastName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_lastName
        return
  end function

  recursive function User_jm_getMiddleName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_middleName
        return
  end function

  recursive function User_jm_getSuffixName_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_suffixName
        return
  end function

  recursive function User_jm_getCompany_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_company
        return
  end function

  recursive function User_jm_getPositionAtCompany_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_positionAtCompany
        return
  end function

  recursive function User_jm_getMainEmail_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_mainEmail
        return
  end function

  recursive function User_jm_getSecondaryEmail_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_secondaryEmail
        return
  end function

  recursive function User_jm_getHomePhone_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_homePhone
        return
  end function

  recursive function User_jm_getCellPhone_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_cellPhone
        return
  end function

  recursive function User_jm_getWorkPhone_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_workPhone
        return
  end function

  recursive function User_jm_getOtherContact_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_otherContact
        return
  end function

  recursive function User_jm_getElectronicContact_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_electronicDevice
        return
  end function

  recursive function User_jm_getFax_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_fax
        return
  end function

  recursive function User_jm_getRole_0(this) result(jresult)
    class(User), target :: this
    class(UserRole), pointer :: jresult
        jresult => this%f_role
        return
  end function

  recursive function User_jm_getPermissions_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_permissions
        return
  end function

  recursive function User_jm_getEncryption_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_encryption
        return
  end function

  recursive function User_jm_getSecret_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_secret
        return
  end function

  recursive function User_jm_getPassword_0(this) result(jresult)
    class(User), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_password%jm_get_0()
        return
  end function

  recursive function User_jm_toVector_0(this) result(jresult)
    class(User), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_values
    class(UserConfigurationDomDocumentMapping), pointer :: j_userConfigurationDomDocumentMapping
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(UserRole), pointer :: jtemp13
    integer(8) :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_values => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_userName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_prefixName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_firstName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_lastName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_middleName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_suffixName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_company))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_positionAtCompany))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_mainEmail))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_secondaryEmail))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_homePhone))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_cellPhone))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_workPhone))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_otherContact))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_electronicDevice))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_fax))
        jtemp13 => this%jm_getRole_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(jtemp13%jm_toString_0()))
        j_userConfigurationDomDocumentMapping => UserConfigurationDomDocumentMapping_jnew_1(this%jm_getUserConfigurationInterface_0())
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_userConfigurationDomDocumentMapping%jm_toDomDocumentString_0()))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_permissions))
        jdiscardBoolean = j_values%jm_addAllList_1(this%f_password%jm_toVector_1(this%f_secret))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_enable))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp14 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp14%jm_toString_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jresult => j_values
        return
  end function

  recursive function User_jm_toHashMap_0(this) result(jresult)
    class(User), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_values
    class(UserConfigurationDomDocumentMapping), pointer :: j_userConfigurationDomDocumentMapping
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp15
    class(UserRole), pointer :: jtemp16
    class(EntryData), pointer :: jtemp17
    integer(8) :: jtemp18
    class(EntryData), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp15 => StdUtil_jm_getInstance_0()
        j_values => jtemp15%jm_createHashMap_0()
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_PREFIXNAME(), this%f_prefixName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_FIRSTNAME(), this%f_firstName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_LASTNAME(), this%f_lastName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_MIDDLENAME(), this%f_middleName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_SUFFIXNAME(), this%f_suffixName)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_COMPANY(), this%f_company)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_POSITIONATCOMPANY(), this%f_positionAtCompany)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_MAINEMAIL(), this%f_mainEmail)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_SECONDARYEMAIL(), this%f_secondaryEmail)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_HOMEPHONE(), this%f_homePhone)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_CELLPHONE(), this%f_cellPhone)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_WORKPHONE(), this%f_workPhone)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_OTHERCONTACT(), this%f_otherContact)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_ELECTRONICDEVICE(), this%f_electronicDevice)
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_FAX(), this%f_fax)
        if (associated(this%jm_getRole_0())) then
            associate (jstatic_N85668 => UserRoleData_jstatic_NAME())
            jtemp16 => this%jm_getRole_0()
            jdiscardRef => j_values%jm_put_2(JR_toString(jstatic_N85668), jtemp16%jm_toString_0())
            end associate
        end if
        j_userConfigurationDomDocumentMapping => UserConfigurationDomDocumentMapping_jnew_1(this%jm_getUserConfigurationInterface_0())
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_CONFIGURATION(), j_userConfigurationDomDocumentMapping%jm_toDomDocumentString_0())
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_PERMISSIONS(), this%f_permissions)
        call j_values%jm_putAll_1(this%f_password%jm_toHashMap_1(this%f_secret))
        jtemp17 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp17%f_ENABLE, this%f_enable)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp18 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp18%jm_toString_0()
        jtemp19 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp19%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function User_jm_toPasswordHashMap_0(this) result(jresult)
    class(User), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_password%jm_toHashMap_1(this%f_secret)
        return
  end function

  recursive subroutine User_jm_validateSession_1(this, j_weblisketSession)
    class(User), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_weblisketSession%jm_setAuthenticated_0()
        call j_weblisketSession%jm_setRole_1(this%jm_getRole_0())
        call j_weblisketSession%jm_setUserName_1(this%jm_getUserName_0())
  end subroutine

  recursive subroutine User_jm_updateSession_1(this, j_weblisketSession)
    class(User), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    continue
  end subroutine

  recursive function User_jm_isSessionValid_0(this) result(jresult)
    class(User), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function User_jm_getKey_0(this) result(jresult)
    class(User), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_userName
        return
  end function

  recursive function User_jm_toValidationInfoDoc_0(this) result(jresult)
    class(User), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function User_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(User), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function User_jm_getUserConfigurationInterface_0(this) result(jresult)
    class(User), target :: this
    class(UserConfigurationInterface), pointer :: jresult
        jresult => this%f_userConfigurationInterface
        return
  end function

  recursive subroutine User_jm_setUserConfigurationInterface_1(this, j_userConfigurationInterface)
    class(User), target :: this
    class(UserConfigurationInterface), target, optional :: j_userConfigurationInterface
        this%f_userConfigurationInterface => j_userConfigurationInterface
  end subroutine
end module User_m

