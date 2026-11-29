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
! package org.allbinary.data.tables.user
module UserEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use StoreFrontInterface_m
  use EntryData_m
  use UserDbInitInfo_m
  use CreateUserFactory_m
  use UserData_m
  use UserInterface_m
  use User_m
  use UserRole_m
  use UserRoleData_m
  use UserRoleFactory_m
  use GLOBALS2_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use SuperCrypt_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use UserEntityInterface_m
  use Integer_m
  implicit none

  type, extends(AbSqlBean) :: UserEntity
    character(len=:), allocatable :: f_COMMAND_SUCCESS_FOR_USER
    character(len=:), allocatable :: f_PASSWORD_LABEL
    character(len=:), allocatable :: f_EQUALS
    character(len=:), allocatable :: f_COMMAND_SUCCESS_BUT_LOGIN_FAILED
    character(len=:), allocatable :: f_INVALID_PASSWORD_LABEL
    character(len=:), allocatable :: f_NOT_EQUAL
    character(len=:), allocatable :: f_END_QUOTES
  contains
    procedure :: jm_insert_1 => UserEntity_jm_insert_1
    procedure :: jm_getAdministrators_0 => UserEntity_jm_getAdministrators_0
    procedure :: jm_getStoreManagers_1 => UserEntity_jm_getStoreManagers_1
    procedure :: jm_getCustomers_0 => UserEntity_jm_getCustomers_0
    procedure :: jm_getUsersWithRole_1 => UserEntity_jm_getUsersWithRole_1
    procedure :: jm_getUsers_1 => UserEntity_jm_getUsers_1
    procedure :: jm_getUser_1 => UserEntity_jm_getUser_1
    procedure :: jm_deleteWhere_2 => UserEntity_jm_deleteWhere_2
    procedure :: jm_login_2 => UserEntity_jm_login_2
    procedure :: jm_update_2 => UserEntity_jm_update_2
    procedure :: jm_dropTables_0 => UserEntity_jm_dropTables_0
    procedure :: jm_createTableStatement_0 => UserEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => UserEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => UserEntity_jm_dropTable_0
  end type

  ! UserEntity used as a UserEntityInterface
  type, extends(UserEntityInterface) :: UserEntity_jas_UserEntityInterface
    class(UserEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => UserEntity_jas_UserEntityInterface_jm_insert_1
    procedure :: jm_getAdministrators_0 => UserEntity_jas_UserEntityInterface_jm_getAdministrators_0
    procedure :: jm_getStoreManagers_1 => UserEntity_jas_UserEntityInterface_jm_getStoreManagers_1
    procedure :: jm_getCustomers_0 => UserEntity_jas_UserEntityInterface_jm_getCustomers_0
    procedure :: jm_getUsersWithRole_1 => UserEntity_jas_UserEntityInterface_jm_getUsersWithRole_1
    procedure :: jm_getUsers_1 => UserEntity_jas_UserEntityInterface_jm_getUsers_1
    procedure :: jm_getUser_1 => UserEntity_jas_UserEntityInterface_jm_getUser_1
    procedure :: jm_deleteWhere_2 => UserEntity_jas_UserEntityInterface_jm_deleteWhere_2
    procedure :: jm_login_2 => UserEntity_jas_UserEntityInterface_jm_login_2
    procedure :: jm_update_2 => UserEntity_jas_UserEntityInterface_jm_update_2
  end type


contains

  function UserEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEntity)
      jresult => object
    class is (UserEntity_jas_UserEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function UserEntity_jas_UserEntityInterface_jnew(object) result(jresult)
    class(UserEntity), target :: object
    class(UserEntity_jas_UserEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UserEntity'
    jresult%jtarget => object
  end function

  recursive subroutine UserEntity_jas_UserEntityInterface_jm_insert_1(this, j_values)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function UserEntity_jas_UserEntityInterface_jm_getAdministrators_0(this) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getAdministrators_0()
  end function

  recursive function UserEntity_jas_UserEntityInterface_jm_getStoreManagers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getStoreManagers_1(j_storeFrontInterface)
  end function

  recursive function UserEntity_jas_UserEntityInterface_jm_getCustomers_0(this) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getCustomers_0()
  end function

  recursive function UserEntity_jas_UserEntityInterface_jm_getUsersWithRole_1(this, j_userRole) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(UserRole), target, optional :: j_userRole
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getUsersWithRole_1(j_userRole)
  end function

  recursive function UserEntity_jas_UserEntityInterface_jm_getUsers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getUsers_1(j_storeFrontInterface)
  end function

  recursive function UserEntity_jas_UserEntityInterface_jm_getUser_1(this, j_userName) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(UserInterface), pointer :: jresult
    jresult => this%jtarget%jm_getUser_1(j_userName)
  end function

  recursive subroutine UserEntity_jas_UserEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(UserEntity_jas_UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive function UserEntity_jas_UserEntityInterface_jm_login_2(this, j_userName, j_password) result(jresult)
    class(UserEntity_jas_UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_login_2(j_userName, j_password)
  end function

  recursive subroutine UserEntity_jas_UserEntityInterface_jm_update_2(this, j_userName, j_updatedValues)
    class(UserEntity_jas_UserEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_2(j_userName, j_updatedValues)
  end subroutine

  recursive function UserEntity_jnew_0() result(this)
    class(UserEntity), pointer :: this
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEntity'
    this%f_tableName = ''
    this%f_COMMAND_SUCCESS_FOR_USER = ''
    this%f_PASSWORD_LABEL = ''
    this%f_EQUALS = ''
    this%f_COMMAND_SUCCESS_BUT_LOGIN_FAILED = ''
    this%f_INVALID_PASSWORD_LABEL = ''
    this%f_NOT_EQUAL = ''
    this%f_END_QUOTES = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'user'
    this%f_COMMAND_SUCCESS_FOR_USER = 'Command Success for user: '
    this%f_PASSWORD_LABEL = ' Password: '
    this%f_EQUALS = '=='
    this%f_COMMAND_SUCCESS_BUT_LOGIN_FAILED = 'Command Success but login failed for user: '
    this%f_INVALID_PASSWORD_LABEL = JR_unescape(' Password: \n\"')
    this%f_NOT_EQUAL = JR_unescape('\"!=\"')
    jtemp1 => CommonSeps_jm_getInstance_0()
    this%f_END_QUOTES = jtemp1%f_QUOTE
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine UserEntity_jm_insert_1(this, j_values)
    class(UserEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N78567 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78567%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive function UserEntity_jm_getAdministrators_0(this) result(jresult)
    class(UserEntity), target :: this
    class(BasicArrayList), pointer :: jresult
    class(UserRoleFactory), pointer :: jtemp4
        jtemp4 => UserRoleFactory_jm_getInstance_0()
        jresult => this%jm_getUsersWithRole_1(jtemp4%f_ADMINISTRATOR)
        return
  end function

  recursive function UserEntity_jm_getStoreManagers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntity), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_usersVector
    class(BasicArrayList), pointer :: j_usersHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_userHashMap
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp5
    class(UserRoleFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp5%jm_createHashMap_0()
        j_usersVector => BasicArrayListD_jnew_0()
        associate (jstatic_N79080 => UserRoleData_jstatic_NAME())
        jtemp6 => UserRoleFactory_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(JR_toString(jstatic_N79080), JR_toString(jtemp6%f_STOREMANAGER))
        end associate
        jdiscardRef => j_keysAndValues%jm_put_2(UserData_jstatic_PERMISSIONS(), j_storeFrontInterface%jm_getName_0())
        j_usersHashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_usersHashMapVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_userHashMap => HashMap_jcast(j_usersHashMapVector%jm_get_1(j_i))
            if (associated(j_userHashMap)) then
                jdiscardBoolean = j_usersVector%jm_add_1(User_jnew_1(j_userHashMap))
            end if
            j_i = j_i + 1
        end do
        jresult => j_usersVector
        return
  end function

  recursive function UserEntity_jm_getCustomers_0(this) result(jresult)
    class(UserEntity), target :: this
    class(BasicArrayList), pointer :: jresult
    class(UserRoleFactory), pointer :: jtemp7
        jtemp7 => UserRoleFactory_jm_getInstance_0()
        jresult => this%jm_getUsersWithRole_1(jtemp7%f_CUSTOMER)
        return
  end function

  recursive function UserEntity_jm_getUsersWithRole_1(this, j_userRole) result(jresult)
    class(UserEntity), target :: this
    class(UserRole), target, optional :: j_userRole
    class(BasicArrayList), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_usersVector
    class(BasicArrayList), pointer :: j_usersHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_userHashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp8%jm_createHashMap_0()
        j_usersVector => BasicArrayListD_jnew_0()
        associate (jstatic_N79754 => UserRoleData_jstatic_NAME())
        jdiscardRef => j_keysAndValues%jm_put_2(JR_toString(jstatic_N79754), j_userRole%jm_toString_0())
        end associate
        j_usersHashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_usersHashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userHashMap => HashMap_jcast(j_usersHashMapVector%jm_get_1(j_index))
            if (associated(j_userHashMap)) then
                jdiscardBoolean = j_usersVector%jm_add_1(User_jnew_1(j_userHashMap))
            end if
            j_index = j_index + 1
        end do
        jresult => j_usersVector
        return
  end function

  recursive function UserEntity_jm_getUsers_1(this, j_storeFrontInterface) result(jresult)
    class(UserEntity), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_usersVector
    class(BasicArrayList), pointer :: j_usersHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_userHashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp9
    class(StoreFrontData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp9%jm_createHashMap_0()
        j_usersVector => BasicArrayListD_jnew_0()
        jtemp10 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp10%f_NAME, j_storeFrontInterface%jm_getName_0())
        j_usersHashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_usersHashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userHashMap => HashMap_jcast(j_usersHashMapVector%jm_get_1(j_index))
            if (associated(j_userHashMap)) then
                jdiscardBoolean = j_usersVector%jm_add_1(User_jnew_1(j_userHashMap))
            end if
            j_index = j_index + 1
        end do
        jresult => j_usersVector
        return
  end function

  recursive function UserEntity_jm_getUser_1(this, j_userName) result(jresult)
    class(UserEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(UserInterface), pointer :: jresult
    class(HashMap), pointer :: j_row
    class(HashMap), pointer :: j_userHashMap
    class(StdUtil), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => StdUtil_jm_getInstance_0()
        j_row => jtemp11%jm_createHashMap_0()
        jdiscardRef => j_row%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
        j_userHashMap => this%AbSqlBean%jm_getRow_1(j_row)
        if (associated(j_userHashMap)) then
            jresult => CreateUserFactory_jm_getInstance_1(j_userHashMap)
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive subroutine UserEntity_jm_deleteWhere_2(this, j_key, j_value)
    class(UserEntity), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_deleteWhere_2(j_key, j_value)
            associate (jstatic_N81023 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81023%jm_contains_1(jtemp12%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'deleteWhere')
            end if
            end associate
  end subroutine

  recursive function UserEntity_jm_login_2(this, j_userName, j_password) result(jresult)
    class(UserEntity), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    character(len=:), allocatable :: jresult
    integer(4) :: j_isUserNameAndPasswordCorrect
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_encryption
    class(StringMaker), pointer :: j_stringBuffer
    class(EntryData), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(SuperCrypt), pointer :: jtemp16
    integer(4) :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(SuperCrypt), pointer :: jtemp19
    integer(4) :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    logical :: jsc_N81553
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_isUserNameAndPasswordCorrect = 0
            j_result = this%AbSqlBean%jm_getField_3(UserData_jstatic_USERNAME(), j_userName, UserData_jstatic_PASSWORD())
            jtemp14 => EntryData_jm_getInstance_0()
            j_encryption = this%AbSqlBean%jm_getField_3(UserData_jstatic_USERNAME(), j_userName, jtemp14%f_ENCRYPTION)
            jsc_N81553 = .true.
            if (jsc_N81553) then
                jsc_N81553 = (JR_compareTo(j_encryption, this%f_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N81553) then
                jtemp17 = j_encryption
            jtemp16 => SuperCrypt_jnew_1(jtemp17%jm_intValue_0())
            j_isUserNameAndPasswordCorrect = JR_compareTo(j_result, jtemp16%jm_encrypt_1(j_password))
            else
                associate (jstatic_N81636 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N81636%jm_contains_1(jtemp15%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((('Command Success but login failed for user: ' // j_userName) // ' because user did not exist'), this, 'login')
                end if
                end associate
                jresult = GLOBALS2_jstatic_LOGINFAILED()
                return
            end if
            if ((j_isUserNameAndPasswordCorrect == 0)) then
                associate (jstatic_N82369 => LogConfigTypes_jstatic_LOGGING())
                jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N82369%jm_contains_1(jtemp21%f_SQLLOGGING)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_COMMAND_SUCCESS_FOR_USER)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_userName)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_PASSWORD_LABEL)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_password)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_EQUALS)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_result)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'login')
                end if
                end associate
                jresult = GLOBALS2_jstatic_LOGINSUCCESS()
                return
            else
                associate (jstatic_N81906 => LogConfigTypes_jstatic_LOGGING())
                jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N81906%jm_contains_1(jtemp18%f_SQLLOGGING)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_userName)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_INVALID_PASSWORD_LABEL)
                    jtemp20 = j_encryption
                    jtemp19 => SuperCrypt_jnew_1(jtemp20%jm_intValue_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp19%jm_encrypt_1(j_password))
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_NOT_EQUAL)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_result)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_END_QUOTES)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'login')
                end if
                end associate
                jresult = GLOBALS2_jstatic_LOGINFAILED()
                return
            end if
  end function

  recursive subroutine UserEntity_jm_update_2(this, j_userName, j_updatedValues)
    class(UserEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(HashMap), target, optional :: j_updatedValues
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_updateWhere_3(UserData_jstatic_USERNAME(), j_userName, j_updatedValues)
  end subroutine

  recursive function UserEntity_jm_dropTables_0(this) result(jresult)
    class(UserEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive function UserEntity_jm_createTableStatement_0(this) result(jresult)
    class(UserEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(StringMaker), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(StringMaker), pointer :: jtemp44
    class(StringMaker), pointer :: jtemp45
    class(StringMaker), pointer :: jtemp46
    class(StringMaker), pointer :: jtemp47
    class(StringMaker), pointer :: jtemp48
    class(StringMaker), pointer :: jtemp49
    class(StringMaker), pointer :: jtemp50
    class(StringMaker), pointer :: jtemp51
    class(StringMaker), pointer :: jtemp52
    class(StringMaker), pointer :: jtemp53
    class(StringMaker), pointer :: jtemp54
    class(StringMaker), pointer :: jtemp55
    class(StringMaker), pointer :: jtemp56
    class(StringMaker), pointer :: jtemp57
    class(StringMaker), pointer :: jtemp58
    class(StringMaker), pointer :: jtemp59
    class(StringMaker), pointer :: jtemp60
    class(StringMaker), pointer :: jtemp61
    class(StringMaker), pointer :: jtemp62
    class(StringMaker), pointer :: jtemp63
    class(StringMaker), pointer :: jtemp64
    class(StringMaker), pointer :: jtemp65
    class(StringMaker), pointer :: jtemp66
    class(StringMaker), pointer :: jtemp67
    class(StringMaker), pointer :: jtemp68
    class(StringMaker), pointer :: jtemp69
    class(StringMaker), pointer :: jtemp70
    class(StringMaker), pointer :: jtemp71
    class(StringMaker), pointer :: jtemp72
    class(StringMaker), pointer :: jtemp73
    class(StringMaker), pointer :: jtemp74
    class(StringMaker), pointer :: jtemp75
    class(StringMaker), pointer :: jtemp76
    class(StringMaker), pointer :: jtemp77
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_entryData => EntryData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        associate (jstatic_N84377 => UserRoleData_jstatic_NAME())
        jtemp77 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp76 => jtemp77%jm_append_1(this%f_tableName)
        jtemp75 => jtemp76%jm_append_1(this%f_sqlStrings%f_START)
        jtemp74 => jtemp75%jm_append_1(UserData_jstatic_USERNAME())
        jtemp73 => jtemp74%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp72 => jtemp73%jm_append_1(UserData_jstatic_PREFIXNAME())
        jtemp71 => jtemp72%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp70 => jtemp71%jm_append_1(UserData_jstatic_FIRSTNAME())
        jtemp69 => jtemp70%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp68 => jtemp69%jm_append_1(UserData_jstatic_LASTNAME())
        jtemp67 => jtemp68%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp66 => jtemp67%jm_append_1(UserData_jstatic_MIDDLENAME())
        jtemp65 => jtemp66%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp64 => jtemp65%jm_append_1(UserData_jstatic_SUFFIXNAME())
        jtemp63 => jtemp64%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp62 => jtemp63%jm_append_1(UserData_jstatic_COMPANY())
        jtemp61 => jtemp62%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp60 => jtemp61%jm_append_1(UserData_jstatic_POSITIONATCOMPANY())
        jtemp59 => jtemp60%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp58 => jtemp59%jm_append_1(UserData_jstatic_MAINEMAIL())
        jtemp57 => jtemp58%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp56 => jtemp57%jm_append_1(UserData_jstatic_SECONDARYEMAIL())
        jtemp55 => jtemp56%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp54 => jtemp55%jm_append_1(UserData_jstatic_HOMEPHONE())
        jtemp53 => jtemp54%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp52 => jtemp53%jm_append_1(UserData_jstatic_CELLPHONE())
        jtemp51 => jtemp52%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp50 => jtemp51%jm_append_1(UserData_jstatic_WORKPHONE())
        jtemp49 => jtemp50%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp48 => jtemp49%jm_append_1(UserData_jstatic_OTHERCONTACT())
        jtemp47 => jtemp48%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp46 => jtemp47%jm_append_1(UserData_jstatic_ELECTRONICDEVICE())
        jtemp45 => jtemp46%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp44 => jtemp45%jm_append_1(UserData_jstatic_FAX())
        jtemp43 => jtemp44%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp42 => jtemp43%jm_append_1(JR_toString(jstatic_N84377))
        jtemp41 => jtemp42%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp40 => jtemp41%jm_append_1(UserData_jstatic_CONFIGURATION())
        jtemp39 => jtemp40%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp38 => jtemp39%jm_append_1(UserData_jstatic_PERMISSIONS())
        jtemp37 => jtemp38%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp36 => jtemp37%jm_append_1(j_entryData%f_ENCRYPTION)
        jtemp35 => jtemp36%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp34 => jtemp35%jm_append_1(UserData_jstatic_SECRET())
        jtemp33 => jtemp34%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp32 => jtemp33%jm_append_1(UserData_jstatic_PASSWORD())
        jtemp31 => jtemp32%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp30 => jtemp31%jm_append_1(j_entryData%f_ENABLE)
        jtemp29 => jtemp30%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp28 => jtemp29%jm_append_1(j_entryData%f_TIMECREATED)
        jtemp27 => jtemp28%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp26 => jtemp27%jm_append_1(j_entryData%f_LASTMODIFIED)
        jtemp25 => jtemp26%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp24 => jtemp25%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp23 => jtemp24%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => jtemp23%jm_append_1(this%f_sqlStrings%f_END)
        end associate
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function UserEntity_jm_createTable_0(this) result(jresult)
    class(UserEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function UserEntity_jm_dropTable_0(this) result(jresult)
    class(UserEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module UserEntity_m

function UserEntity_jnew_0_jext() result(this)
  use UserEntity_m, only: JObject, UserEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UserEntity_jnew_0()
end function

