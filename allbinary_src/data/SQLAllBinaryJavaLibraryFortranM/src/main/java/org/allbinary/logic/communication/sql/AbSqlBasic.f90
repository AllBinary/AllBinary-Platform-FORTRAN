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
! package org.allbinary.logic.communication.sql
module AbSqlBasic_m
  use JR_m
  use Connection_m
  use ResultSet_m
  use SQLException_m
  use Statement_m
  use DatabaseConnectionInfoInterface_m
  use DbConnectionInfo_m
  use StdUtil_m
  use LogUtil_m
  use SqlConnectionPool_m
  use StringUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Thread_m
  use ClassLoader_m
  use SqlTypeStrings_m
  use SqlStrings_m
  use Thread_m
  implicit none

  type, extends(JObject) :: AbSqlBasic
    class(LogUtil), pointer :: f_logUtil => null()
    class(SqlConnectionPool), pointer :: f_sqlConnectionPool => null()
    class(DbConnectionInfo), pointer :: f_databaseConnectionInfoInterface => null()
    integer(4) :: f_connectAttemptCounter = 0
    class(Connection), pointer :: f_conn => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(StdUtil), pointer :: f_stdUtil => null()
    class(SqlTypeStrings), pointer :: f_sqlTypeStrings => null()
    class(SqlStrings), pointer :: f_sqlStrings => null()
    character(len=:), allocatable :: f_INSERT
    character(len=:), allocatable :: f_UPDATE
    character(len=:), allocatable :: f_FAILED_SQL_STATEMENT
    character(len=:), allocatable :: f_SUCCESS_SQL_STATEMENT
    character(len=:), allocatable :: f_METHOD_EXECUTED_SQL_STATEMENT
    character(len=:), allocatable :: f_METHOD_CREATE
    character(len=:), allocatable :: f_DATABASE_CREATED_LABEL
    character(len=:), allocatable :: f_DATABASE_CREATION_FAILED_LABEL
    character(len=:), allocatable :: f_SQL_CONNECTION_FAILED
    character(len=:), allocatable :: f_SQL_CONNECTION_RETRYING
    character(len=:), allocatable :: f_SQL_CONNECTION_RETRY
    character(len=:), allocatable :: f_METHOD_CREATE_CONNECTION
    character(len=:), allocatable :: f_METHOD_INITIALIZE
    character(len=:), allocatable :: f_LOAD_JDBC_DRIVER_FAILED_LABEL
  contains
    procedure :: jm_executeSQLStatement_1 => AbSqlBasic_jm_executeSQLStatement_1
    procedure :: jm_create_1 => AbSqlBasic_jm_create_1
    procedure :: jm_createConnection_0 => AbSqlBasic_jm_createConnection_0
    procedure :: jm_initialize_0 => AbSqlBasic_jm_initialize_0
    procedure :: jm_getDatabaseConnectionInfoInterface_0 => AbSqlBasic_jm_getDatabaseConnectionInfoInterface_0
    procedure :: jm_setDatabaseConnectionInfoInterface_1 => AbSqlBasic_jm_setDatabaseConnectionInfoInterface_1
  end type


contains

  function AbSqlBasic_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlBasic), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlBasic)
      jresult => object
    end select
  end function

  recursive function AbSqlBasic_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlBasic), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlBasic'
    this%f_INSERT = ''
    this%f_UPDATE = ''
    this%f_FAILED_SQL_STATEMENT = ''
    this%f_SUCCESS_SQL_STATEMENT = ''
    this%f_METHOD_EXECUTED_SQL_STATEMENT = ''
    this%f_METHOD_CREATE = ''
    this%f_DATABASE_CREATED_LABEL = ''
    this%f_DATABASE_CREATION_FAILED_LABEL = ''
    this%f_SQL_CONNECTION_FAILED = ''
    this%f_SQL_CONNECTION_RETRYING = ''
    this%f_SQL_CONNECTION_RETRY = ''
    this%f_METHOD_CREATE_CONNECTION = ''
    this%f_METHOD_INITIALIZE = ''
    this%f_LOAD_JDBC_DRIVER_FAILED_LABEL = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_sqlConnectionPool => SqlConnectionPool_jm_getInstance_0()
    
    
    
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_stdUtil => StdUtil_jm_getInstance_0()
    this%f_sqlTypeStrings => SqlTypeStrings_jm_getInstance_0()
    this%f_sqlStrings => SqlStrings_jm_getInstance_0()
    this%f_INSERT = 'insert'
    this%f_UPDATE = 'update'
    this%f_FAILED_SQL_STATEMENT = JR_unescape('Failed\nSQL Statement: ')
    this%f_SUCCESS_SQL_STATEMENT = JR_unescape('Success\nSQL Statement: ')
    this%f_METHOD_EXECUTED_SQL_STATEMENT = 'executedSQLStatement'
    this%f_METHOD_CREATE = 'create'
    this%f_DATABASE_CREATED_LABEL = 'Database Created: '
    this%f_DATABASE_CREATION_FAILED_LABEL = 'Database Creation Failed: '
    this%f_SQL_CONNECTION_FAILED = 'SQL Connection Failed'
    this%f_SQL_CONNECTION_RETRYING = 'SQL Connection Retrying'
    this%f_SQL_CONNECTION_RETRY = 'SQL Connection Retry'
    this%f_METHOD_CREATE_CONNECTION = 'createConnection()'
    this%f_METHOD_INITIALIZE = 'initialize'
    this%f_LOAD_JDBC_DRIVER_FAILED_LABEL = 'Load JDBC Driver Failed: '
        this%f_databaseConnectionInfoInterface => j_databaseConnectionInfoInterface
        this%f_connectAttemptCounter = 0
        this%f_conn => null()
  end function

  recursive function AbSqlBasic_jm_executeSQLStatement_1(this, j_statement) result(jresult)
    class(AbSqlBasic), target :: this
    character(len=*), intent(in) :: j_statement
    class(ResultSet), pointer :: jresult
    class(Statement), pointer :: j_stmt
    class(ResultSet), pointer :: j_rset
    class(Connection), pointer :: j_tempConnection
    class(DatabaseConnectionInfoInterface), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_initialize_0()
            j_stmt => this%f_conn%jm_createStatement_0()
            call j_stmt%jm_execute_1(j_statement)
            j_rset => j_stmt%jm_getResultSet_0()
            call j_stmt%jm_close_0()
            j_tempConnection => this%f_conn
            this%f_conn => null()
            jtemp1 => this%jm_getDatabaseConnectionInfoInterface_0()
            call this%f_sqlConnectionPool%jm_add_2(jtemp1%jm_getUrl_0(), j_tempConnection)
            jresult => j_rset
            return
  end function

  recursive function AbSqlBasic_jm_create_1(this, j_databaseName) result(jresult)
    class(AbSqlBasic), target :: this
    character(len=*), intent(in) :: j_databaseName
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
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
            jdiscardRef => this%jm_executeSQLStatement_1((this%f_sqlStrings%f_CREATE_DATABASE // j_databaseName))
            associate (jstatic_N76818 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76818%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_DATABASE_CREATED_LABEL // j_databaseName), this, this%f_METHOD_CREATE)
            end if
            end associate
            jresult = (j_databaseName // this%f_sqlStrings%f_CREATE_RETURN)
            return
  end function

  recursive subroutine AbSqlBasic_jm_createConnection_0(this)
    class(AbSqlBasic), target :: this
    class(DatabaseConnectionInfoInterface), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(Thread), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => this%jm_getDatabaseConnectionInfoInterface_0()
            this%f_conn => this%f_sqlConnectionPool%jm_get_1(jtemp5%jm_getUrl_0())
  end subroutine

  recursive subroutine AbSqlBasic_jm_initialize_0(this)
    class(AbSqlBasic), target :: this
    class(ClassLoader), pointer :: j_loader
    character(len=:), allocatable :: j_jdbcDriverClass
    class(Thread), pointer :: jtemp9
    class(DatabaseConnectionInfoInterface), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(DatabaseConnectionInfoInterface), pointer :: jtemp12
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
            block
                continue ! try
                    jtemp9 => Thread_jm_currentThread_0()
                    j_loader => jtemp9%jm_getContextClassLoader_0()
                    jtemp10 => this%jm_getDatabaseConnectionInfoInterface_0()
                    j_jdbcDriverClass = j_loader%jm_loadClass_1(jtemp10%jm_getJdbcDriver_0())
                    jdiscardRef => j_jdbcDriverClass%jm_newInstance_0()
            end block
            call this%jm_createConnection_0()
  end subroutine

  recursive function AbSqlBasic_jm_getDatabaseConnectionInfoInterface_0(this) result(jresult)
    class(AbSqlBasic), target :: this
    class(DatabaseConnectionInfoInterface), pointer :: jresult
        jresult => this%f_databaseConnectionInfoInterface
        return
  end function

  recursive subroutine AbSqlBasic_jm_setDatabaseConnectionInfoInterface_1(this, j_databaseConnectionInfoInterface)
    class(AbSqlBasic), target :: this
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
        this%f_databaseConnectionInfoInterface => j_databaseConnectionInfoInterface
  end subroutine
end module AbSqlBasic_m

