! 
! To change this license header, choose License Headers in Project Properties. 
! To change this template file, choose Tools | Templates 
! and open the template in the editor.  
! Generated Code Do Not Modify
! package org.allbinary.logic.communication.sql
module AbDatabaseManagement_m
  use JR_m
  use InetAddress_m
  use DatabaseConnectionInfoInterface_m
  use DbConnectionInfo_m
  use LogUtil_m
  use StringMaker_m
  use CommonStrings_m
  use Boolean_m
  use AbSqlBean_m
  implicit none

  type, extends(AbSqlBean) :: AbDatabaseManagement
    class(StringMaker), pointer :: f_sqlCommandLog => null()
    character(len=:), allocatable :: f_GRANT_ALL
    character(len=:), allocatable :: f_DOT_STAR
    character(len=:), allocatable :: f_TO
    character(len=:), allocatable :: f_AT_LOCALHOST
    character(len=:), allocatable :: f_IDENTIFIED_BY
    character(len=:), allocatable :: f_WITH_GRANT_OPTION
    character(len=:), allocatable :: f_FAILED
    character(len=:), allocatable :: f_GET_HOST_NAME
    character(len=:), allocatable :: f_METHOD_ADD_USER
    character(len=:), allocatable :: f_METHOD_ADD_USERS
    character(len=:), allocatable :: f_METHOD_ADD_DB
    character(len=:), allocatable :: f_METHOD_ADD_DATABASES
    character(len=:), allocatable :: f_METHOD_ADD_TABLES
    character(len=:), allocatable :: f_UNABLE_TO_CREATE_USER
    character(len=:), allocatable :: f_UNABLE_TO_CREATE_DATABASE
    character(len=:), allocatable :: f_UNABLE_TO_CREATE_TABLES
    character(len=:), allocatable :: f_ADD_TABLES_RESULTS_LABEL
  contains
    procedure :: jm_getHostName_0 => AbDatabaseManagement_jm_getHostName_0
    procedure :: jm_addDbUser_4 => AbDatabaseManagement_jm_addDbUser_4
    procedure :: jm_addDbUser_3 => AbDatabaseManagement_jm_addDbUser_3
    procedure :: jm_addDb_1 => AbDatabaseManagement_jm_addDb_1
  end type


contains

  function AbDatabaseManagement_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbDatabaseManagement), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbDatabaseManagement)
      jresult => object
    end select
  end function

  recursive function AbDatabaseManagement_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DatabaseConnectionInfoInterface), target, optional :: j_databaseConnectionInfoInterface
    class(AbDatabaseManagement), pointer :: this
    allocate(this)
    this%jclass = 'AbDatabaseManagement'
    this%f_GRANT_ALL = ''
    this%f_DOT_STAR = ''
    this%f_TO = ''
    this%f_AT_LOCALHOST = ''
    this%f_IDENTIFIED_BY = ''
    this%f_WITH_GRANT_OPTION = ''
    this%f_FAILED = ''
    this%f_GET_HOST_NAME = ''
    this%f_METHOD_ADD_USER = ''
    this%f_METHOD_ADD_USERS = ''
    this%f_METHOD_ADD_DB = ''
    this%f_METHOD_ADD_DATABASES = ''
    this%f_METHOD_ADD_TABLES = ''
    this%f_UNABLE_TO_CREATE_USER = ''
    this%f_UNABLE_TO_CREATE_DATABASE = ''
    this%f_UNABLE_TO_CREATE_TABLES = ''
    this%f_ADD_TABLES_RESULTS_LABEL = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_sqlCommandLog => StringMaker_jnew_0()
    this%f_GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON '
    this%f_DOT_STAR = '.*'
    this%f_TO = ' TO '
    this%f_AT_LOCALHOST = '@localhost'
    this%f_IDENTIFIED_BY = ' IDENTIFIED BY '''
    this%f_WITH_GRANT_OPTION = ''' WITH GRANT OPTION'
    this%f_FAILED = 'Failed'
    this%f_GET_HOST_NAME = 'getHostName()'
    this%f_METHOD_ADD_USER = 'addUser()'
    this%f_METHOD_ADD_USERS = 'addUsers()'
    this%f_METHOD_ADD_DB = 'addDb()'
    this%f_METHOD_ADD_DATABASES = 'addDatabases()'
    this%f_METHOD_ADD_TABLES = 'addTables()'
    this%f_UNABLE_TO_CREATE_USER = 'Unable to Create User: '
    this%f_UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: '
    this%f_UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables'
    this%f_ADD_TABLES_RESULTS_LABEL = 'Add Table Results: '
        continue ! super()
  end function

  recursive function AbDatabaseManagement_jnew_1b(j_connectionInfo) result(this)
    class(DbConnectionInfo), target, optional :: j_connectionInfo
    class(AbDatabaseManagement), pointer :: this
    allocate(this)
    this%jclass = 'AbDatabaseManagement'
    this%f_GRANT_ALL = ''
    this%f_DOT_STAR = ''
    this%f_TO = ''
    this%f_AT_LOCALHOST = ''
    this%f_IDENTIFIED_BY = ''
    this%f_WITH_GRANT_OPTION = ''
    this%f_FAILED = ''
    this%f_GET_HOST_NAME = ''
    this%f_METHOD_ADD_USER = ''
    this%f_METHOD_ADD_USERS = ''
    this%f_METHOD_ADD_DB = ''
    this%f_METHOD_ADD_DATABASES = ''
    this%f_METHOD_ADD_TABLES = ''
    this%f_UNABLE_TO_CREATE_USER = ''
    this%f_UNABLE_TO_CREATE_DATABASE = ''
    this%f_UNABLE_TO_CREATE_TABLES = ''
    this%f_ADD_TABLES_RESULTS_LABEL = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_sqlCommandLog => StringMaker_jnew_0()
    this%f_GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON '
    this%f_DOT_STAR = '.*'
    this%f_TO = ' TO '
    this%f_AT_LOCALHOST = '@localhost'
    this%f_IDENTIFIED_BY = ' IDENTIFIED BY '''
    this%f_WITH_GRANT_OPTION = ''' WITH GRANT OPTION'
    this%f_FAILED = 'Failed'
    this%f_GET_HOST_NAME = 'getHostName()'
    this%f_METHOD_ADD_USER = 'addUser()'
    this%f_METHOD_ADD_USERS = 'addUsers()'
    this%f_METHOD_ADD_DB = 'addDb()'
    this%f_METHOD_ADD_DATABASES = 'addDatabases()'
    this%f_METHOD_ADD_TABLES = 'addTables()'
    this%f_UNABLE_TO_CREATE_USER = 'Unable to Create User: '
    this%f_UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: '
    this%f_UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables'
    this%f_ADD_TABLES_RESULTS_LABEL = 'Add Table Results: '
        continue ! super()
  end function

  recursive function AbDatabaseManagement_jm_getHostName_0(this) result(jresult)
    class(AbDatabaseManagement), target :: this
    character(len=:), allocatable :: jresult
    class(InetAddress), pointer :: j_addr
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_addr => InetAddress_jm_getLocalHost_0()
            jresult = j_addr%jm_getHostName_0()
            return
  end function

  recursive function AbDatabaseManagement_jm_addDbUser_4(this, j_hostName, j_db, j_userName, j_password) result(jresult)
    class(AbDatabaseManagement), target :: this
    character(len=*), intent(in) :: j_hostName
    character(len=*), intent(in) :: j_db
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_GRANT_ALL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_db)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_DOT_STAR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_TO)
        jdiscardRef => j_stringBuffer%jm_append_1(j_userName)
        jdiscardRef => j_stringBuffer%jm_append_1(j_hostName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IDENTIFIED_BY)
        jdiscardRef => j_stringBuffer%jm_append_1(j_password)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_WITH_GRANT_OPTION)
        j_sqlStatement = j_stringBuffer%jm_toString_0()
        jdiscardRef => this%f_sqlCommandLog%jm_append_1(j_sqlStatement)
        jdiscardRef => this%f_sqlCommandLog%jm_append_1(this%f_commonSeps%f_NEW_LINE)
        jdiscardRef => this%AbSqlBean%jm_executeSQLStatement_1(j_sqlStatement)
        jresult = .true.
        return
  end function

  recursive function AbDatabaseManagement_jm_addDbUser_3(this, j_db, j_userName, j_password) result(jresult)
    class(AbDatabaseManagement), target :: this
    character(len=*), intent(in) :: j_db
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    logical :: jresult
    character(len=:), allocatable :: j_hostName
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardBoolean = this%jm_addDbUser_4(this%f_AT_LOCALHOST, j_db, j_userName, j_password)
            j_hostName = this%jm_getHostName_0()
            if (.true.) then
                jdiscardBoolean = this%jm_addDbUser_4(j_hostName, j_db, j_userName, j_password)
            end if
            jresult = .true.
            return
  end function

  recursive function AbDatabaseManagement_jm_addDb_1(this, j_db) result(jresult)
    class(AbDatabaseManagement), target :: this
    character(len=*), intent(in) :: j_db
    logical :: jresult
    character(len=:), allocatable :: j_sqlStatement
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_sqlStatement = (this%f_sqlStrings%f_CREATE_DATABASE // j_db)
            jdiscardRef => this%f_sqlCommandLog%jm_append_1(j_sqlStatement)
            jdiscardRef => this%f_sqlCommandLog%jm_append_1(this%f_commonSeps%f_NEW_LINE)
            jdiscardRef => this%AbSqlBean%jm_executeSQLStatement_1(j_sqlStatement)
            jresult = .true.
            return
  end function
end module AbDatabaseManagement_m

