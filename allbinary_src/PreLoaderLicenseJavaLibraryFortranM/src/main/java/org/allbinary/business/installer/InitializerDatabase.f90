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
! package org.allbinary.business.installer
module InitializerDatabase_m
  use JR_m
  use HashMap_m
  use Map_m
  use Set_m
  use DatabaseConnectionInfoInterface_m
  use DbConnectionInfo_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use DynamicInitDb_m
  use InitializerData_m
  use Class_m
  implicit none

  type, extends(JObject) :: InitializerDatabase
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_adminDbUserName
    character(len=:), allocatable :: f_adminDbPassword
    character(len=:), allocatable :: f_adminJdbcDriver
    character(len=:), allocatable :: f_adminSchema
    character(len=:), allocatable :: f_adminServer
    character(len=:), allocatable :: f_adminPort
    class(DynamicInitDb), pointer :: f_initDb => null()
  contains
    procedure :: jm_getFormData_2 => InitializerDatabase_jm_getFormData_2
    procedure :: jm_isJdbcDriverValid_1 => InitializerDatabase_jm_isJdbcDriverValid_1
    procedure :: jm_isValid_0 => InitializerDatabase_jm_isValid_0
    procedure :: jm_getJdbcDriverValidationInfo_1 => InitializerDatabase_jm_getJdbcDriverValidationInfo_1
    procedure :: jm_getInvalidInfo_0 => InitializerDatabase_jm_getInvalidInfo_0
    procedure :: jm_createUsers_0 => InitializerDatabase_jm_createUsers_0
    procedure :: jm_createDatabases_0 => InitializerDatabase_jm_createDatabases_0
    procedure :: jm_createTables_0 => InitializerDatabase_jm_createTables_0
    procedure :: jm_getAdminDbUserName_0 => InitializerDatabase_jm_getAdminDbUserName_0
    procedure :: jm_setAdminDbUserName_1 => InitializerDatabase_jm_setAdminDbUserName_1
    procedure :: jm_getAdminDbPassword_0 => InitializerDatabase_jm_getAdminDbPassword_0
    procedure :: jm_setAdminDbPassword_1 => InitializerDatabase_jm_setAdminDbPassword_1
    procedure :: jm_getAdminJdbcDriver_0 => InitializerDatabase_jm_getAdminJdbcDriver_0
    procedure :: jm_setAdminJdbcDriver_1 => InitializerDatabase_jm_setAdminJdbcDriver_1
    procedure :: jm_getAdminSchema_0 => InitializerDatabase_jm_getAdminSchema_0
    procedure :: jm_setAdminSchema_1 => InitializerDatabase_jm_setAdminSchema_1
    procedure :: jm_getAdminServer_0 => InitializerDatabase_jm_getAdminServer_0
    procedure :: jm_setAdminServer_1 => InitializerDatabase_jm_setAdminServer_1
    procedure :: jm_getAdminPort_0 => InitializerDatabase_jm_getAdminPort_0
    procedure :: jm_setAdminPort_1 => InitializerDatabase_jm_setAdminPort_1
  end type

  integer(4), save :: InitializerDatabase_jcell_MAXDB
  logical, save :: InitializerDatabase_jset_MAXDB = .false.
  integer(4), save :: InitializerDatabase_jcell_MAX
  logical, save :: InitializerDatabase_jset_MAX = .false.
  integer(4), save :: InitializerDatabase_jcell_MIN
  logical, save :: InitializerDatabase_jset_MIN = .false.
  integer(4), save :: InitializerDatabase_jcell_MINPASSWORD
  logical, save :: InitializerDatabase_jset_MINPASSWORD = .false.

contains

  function InitializerDatabase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitializerDatabase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitializerDatabase)
      jresult => object
    end select
  end function

  function InitializerDatabase_jstatic_MAXDB() result(jresult)
    integer(4) :: jresult
    if (.not. InitializerDatabase_jset_MAXDB) then
      InitializerDatabase_jset_MAXDB = .true.
      InitializerDatabase_jcell_MAXDB = 30
    end if
    jresult = InitializerDatabase_jcell_MAXDB
  end function

  subroutine InitializerDatabase_jsetstatic_MAXDB(jvalue)
    integer(4), value :: jvalue
    InitializerDatabase_jset_MAXDB = .true.
    InitializerDatabase_jcell_MAXDB = jvalue
  end subroutine

  function InitializerDatabase_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. InitializerDatabase_jset_MAX) then
      InitializerDatabase_jset_MAX = .true.
      InitializerDatabase_jcell_MAX = 16
    end if
    jresult = InitializerDatabase_jcell_MAX
  end function

  subroutine InitializerDatabase_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    InitializerDatabase_jset_MAX = .true.
    InitializerDatabase_jcell_MAX = jvalue
  end subroutine

  function InitializerDatabase_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. InitializerDatabase_jset_MIN) then
      InitializerDatabase_jset_MIN = .true.
      InitializerDatabase_jcell_MIN = 4
    end if
    jresult = InitializerDatabase_jcell_MIN
  end function

  subroutine InitializerDatabase_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    InitializerDatabase_jset_MIN = .true.
    InitializerDatabase_jcell_MIN = jvalue
  end subroutine

  function InitializerDatabase_jstatic_MINPASSWORD() result(jresult)
    integer(4) :: jresult
    if (.not. InitializerDatabase_jset_MINPASSWORD) then
      InitializerDatabase_jset_MINPASSWORD = .true.
      InitializerDatabase_jcell_MINPASSWORD = 0
    end if
    jresult = InitializerDatabase_jcell_MINPASSWORD
  end function

  subroutine InitializerDatabase_jsetstatic_MINPASSWORD(jvalue)
    integer(4), value :: jvalue
    InitializerDatabase_jset_MINPASSWORD = .true.
    InitializerDatabase_jcell_MINPASSWORD = jvalue
  end subroutine

  recursive function InitializerDatabase_jnew_2(j_abeClientInformation, j_map) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(JObject), target, optional :: j_map
    class(InitializerDatabase), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    type(JString), allocatable :: j_values(:)
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InitializerDatabase'
    this%f_adminDbUserName = ''
    this%f_adminDbPassword = ''
    this%f_adminJdbcDriver = ''
    this%f_adminSchema = ''
    this%f_adminServer = ''
    this%f_adminPort = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_keys => j_map%jm_keySet_0()
        j_keyArray = j_keys%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_key = JR_toString(j_keyArray((j_index) + 1)%v)
            j_values = j_map%jm_get_1(JR_boxString(j_key))
            jdiscardRef => j_hashMap%jm_put_2(j_key, j_values((0) + 1)%v)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1('key: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            jdiscardRef => j_stringBuffer%jm_append_1(' Value: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_values((0) + 1)%v)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getFormData()')
            j_index = j_index + 1
        end do
        call this%jm_getFormData_2(j_abeClientInformation, j_hashMap)
  end function

  recursive function InitializerDatabase_jnew_2b(j_abeClientInformation, j_initHashMap) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_initHashMap
    class(InitializerDatabase), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InitializerDatabase'
    this%f_adminDbUserName = ''
    this%f_adminDbPassword = ''
    this%f_adminJdbcDriver = ''
    this%f_adminSchema = ''
    this%f_adminServer = ''
    this%f_adminPort = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
        call this%jm_getFormData_2(j_abeClientInformation, j_initHashMap)
  end function

  recursive subroutine InitializerDatabase_jm_getFormData_2(this, j_abeClientInformation, j_hashMap)
    class(InitializerDatabase), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_hashMap
    class(InitializerData), pointer :: j_initializerData
    class(DbConnectionInfo), pointer :: j_dbConnectionInfo
    character(len=:), allocatable :: j_adminDbName
    class(StringUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_initializerData => InitializerData_jm_getInstance_0()
            call this%jm_setAdminDbUserName_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_DBUSER)))
            call this%jm_setAdminDbPassword_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_DBPASSWORD)))
            call this%jm_setAdminJdbcDriver_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_ADMINJDBCDRIVER)))
            call this%jm_setAdminSchema_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_ADMINSCHEMA)))
            call this%jm_setAdminServer_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_ADMINSERVER)))
            call this%jm_setAdminPort_1(JR_toString(j_hashMap%jm_get_1(j_initializerData%f_ADMINPORT)))
            j_dbConnectionInfo => DbConnectionInfo_jnew_0()
            jtemp2 => StringUtil_jm_getInstance_0()
            j_adminDbName = jtemp2%f_EMPTY_STRING
            call j_dbConnectionInfo%jm_setJdbcDriver_1(this%jm_getAdminJdbcDriver_0())
            call j_dbConnectionInfo%jm_setName_1(j_adminDbName)
            call j_dbConnectionInfo%jm_setUserName_1(this%jm_getAdminDbUserName_0())
            call j_dbConnectionInfo%jm_setPassword_1(this%jm_getAdminDbPassword_0())
            call j_dbConnectionInfo%jm_setSchema_1(this%jm_getAdminSchema_0())
            call j_dbConnectionInfo%jm_setServer_1(this%jm_getAdminServer_0())
            call j_dbConnectionInfo%jm_setPort_1(this%jm_getAdminPort_0())
            this%f_initDb => DynamicInitDb_jnew_2(j_abeClientInformation, DatabaseConnectionInfoInterface_jcast(j_dbConnectionInfo))
  end subroutine

  recursive function InitializerDatabase_jm_isJdbcDriverValid_1(this, j_jdbcDriverClassPathString) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_jdbcDriverClassPathString
    logical :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(String), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => Class_jm_forName_1(j_jdbcDriverClassPathString)
            jdiscardRef => jtemp3%jm_newInstance_0()
            jresult = .true.
            return
  end function

  recursive function InitializerDatabase_jm_isValid_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    logical :: jresult
    logical :: j_isValid
    class(StringValidationUtil), pointer :: j_stringValidationUtil
        j_isValid = .true.
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_adminJdbcDriver))) then
            j_isValid = .false.
        end if
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_adminDbUserName, InitializerDatabase_jstatic_MIN(), InitializerDatabase_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_adminDbPassword, InitializerDatabase_jstatic_MINPASSWORD(), InitializerDatabase_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        jresult = j_isValid
        return
  end function

  recursive function InitializerDatabase_jm_getJdbcDriverValidationInfo_1(this, j_jdbcDriver) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_jdbcDriver
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('The JDBC driver (')
        jdiscardRef => j_stringBuffer%jm_append_1(j_jdbcDriver)
        jdiscardRef => j_stringBuffer%jm_append_1(') you have provided is not valid.<br/>')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function InitializerDatabase_jm_getInvalidInfo_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
    logical :: j_isValid
    logical :: j_isJdbcDriversValid
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(InitializerData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isValid = .true.
        j_isJdbcDriversValid = .true.
        j_stringBuffer => StringMaker_jnew_0()
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_adminJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%jm_getAdminJdbcDriver_0()))
        end if
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_adminDbUserName, InitializerDatabase_jstatic_MIN(), InitializerDatabase_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Admin username should be < ' // JR_intString(InitializerDatabase_jstatic_MAX())) // ' and > ') // JR_intString(InitializerDatabase_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_adminDbPassword, InitializerDatabase_jstatic_MINPASSWORD(), InitializerDatabase_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Admin password should be < ' // JR_intString(InitializerDatabase_jstatic_MAX())) // ' and > ') // JR_intString(InitializerDatabase_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. j_isJdbcDriversValid)) then
            jtemp5 => InitializerData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%jm_getJdbcDriverSolutionInfo_0())
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function InitializerDatabase_jm_createUsers_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardBoolean = this%f_initDb%jm_addUsers_0()
            jresult = .true.
            return
  end function

  recursive function InitializerDatabase_jm_createDatabases_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardBoolean = this%f_initDb%jm_addDatabases_0()
            jresult = .true.
            return
  end function

  recursive function InitializerDatabase_jm_createTables_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardBoolean = this%f_initDb%jm_addTables_0()
            jresult = .true.
            return
  end function

  recursive function InitializerDatabase_jm_getAdminDbUserName_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminDbUserName
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminDbUserName_1(this, j_adminDbUserName)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminDbUserName
        this%f_adminDbUserName = j_adminDbUserName
  end subroutine

  recursive function InitializerDatabase_jm_getAdminDbPassword_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminDbPassword
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminDbPassword_1(this, j_adminDbPassword)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminDbPassword
        this%f_adminDbPassword = j_adminDbPassword
  end subroutine

  recursive function InitializerDatabase_jm_getAdminJdbcDriver_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminJdbcDriver
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminJdbcDriver_1(this, j_adminJdbcDriver)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminJdbcDriver
        this%f_adminJdbcDriver = j_adminJdbcDriver
  end subroutine

  recursive function InitializerDatabase_jm_getAdminSchema_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminSchema
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminSchema_1(this, j_adminSchema)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminSchema
        this%f_adminSchema = j_adminSchema
  end subroutine

  recursive function InitializerDatabase_jm_getAdminServer_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminServer
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminServer_1(this, j_adminServer)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminServer
        this%f_adminServer = j_adminServer
  end subroutine

  recursive function InitializerDatabase_jm_getAdminPort_0(this) result(jresult)
    class(InitializerDatabase), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_adminPort
        return
  end function

  recursive subroutine InitializerDatabase_jm_setAdminPort_1(this, j_adminPort)
    class(InitializerDatabase), target :: this
    character(len=*), intent(in) :: j_adminPort
        this%f_adminPort = j_adminPort
  end subroutine
end module InitializerDatabase_m

