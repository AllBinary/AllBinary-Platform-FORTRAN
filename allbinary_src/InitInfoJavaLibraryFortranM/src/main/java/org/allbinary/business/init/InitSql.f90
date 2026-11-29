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
! package org.allbinary.business.init
module InitSql_m
  use JR_m
  use Connection_m
  use DriverManager_m
  use ResultSet_m
  use ResultSetMetaData_m
  use SQLException_m
  use Statement_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use DatabaseConnectionInfoInterface_m
  use DbConnectionInfo_m
  use StdUtil_m
  use PreLogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use SqlStrings_m
  use SqlTypeStrings_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use Class_m
  implicit none

  type, extends(JObject) :: InitSql
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(SqlTypeStrings), pointer :: f_sqlTypeStrings => null()
    class(SqlStrings), pointer :: f_sqlStrings => null()
    class(StdUtil), pointer :: f_stdUtil => null()
    character(len=:), allocatable :: f_INSERT
    character(len=:), allocatable :: f_UPDATE
    class(DbConnectionInfo), pointer :: f_databaseConnectionInfoInterface => null()
    character(len=:), allocatable :: f_userid
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_tableName
    class(Connection), pointer :: f_conn => null()
    logical :: f_useridAndPassword = .false.
    character(len=:), allocatable :: f_SUCCESS_SQL_STATEMENT
    character(len=:), allocatable :: f_FAILED_SQL_STATEMENT
    character(len=:), allocatable :: f_INIT_SQL
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_EQUAL_QUOTE
    character(len=:), allocatable :: f_METHOD_GET_ROW
    character(len=:), allocatable :: f_METHOD_UPDATE_WHERE
    character(len=:), allocatable :: f_ROW_VALUE_LABEL
    character(len=:), allocatable :: f_NO_RESULTS_IN_RESULT_SET
    character(len=:), allocatable :: f_INSERT_END
  contains
    procedure :: jm_setTable_1 => InitSql_jm_setTable_1
    procedure :: jm_setDatabaseConnectionInfoInterface_1 => InitSql_jm_setDatabaseConnectionInfoInterface_1
    procedure :: jm_createTable_1 => InitSql_jm_createTable_1
    procedure :: jm_dropTable_0 => InitSql_jm_dropTable_0
    procedure :: jm_getRow_1 => InitSql_jm_getRow_1
    procedure :: jm_updateWhere_3 => InitSql_jm_updateWhere_3
    procedure :: jm_insert_1 => InitSql_jm_insert_1
    procedure :: jm_getValue_1 => InitSql_jm_getValue_1
    procedure :: jm_executeSQLStatement_1 => InitSql_jm_executeSQLStatement_1
    procedure :: jm_createConnection_0 => InitSql_jm_createConnection_0
    procedure :: jm_initialize_0 => InitSql_jm_initialize_0
    procedure :: jm_getDatabaseConnectionInfoInterface_0 => InitSql_jm_getDatabaseConnectionInfoInterface_0
  end type


contains

  function InitSql_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitSql), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitSql)
      jresult => object
    end select
  end function

  recursive function InitSql_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(InitSql), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InitSql'
    this%f_INSERT = ''
    this%f_UPDATE = ''
    this%f_userid = ''
    this%f_password = ''
    this%f_tableName = ''
    this%f_SUCCESS_SQL_STATEMENT = ''
    this%f_FAILED_SQL_STATEMENT = ''
    this%f_INIT_SQL = ''
    this%f_EQUAL_QUOTE = ''
    this%f_METHOD_GET_ROW = ''
    this%f_METHOD_UPDATE_WHERE = ''
    this%f_ROW_VALUE_LABEL = ''
    this%f_NO_RESULTS_IN_RESULT_SET = ''
    this%f_INSERT_END = ''
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_sqlTypeStrings => SqlTypeStrings_jm_getInstance_0()
    this%f_sqlStrings => SqlStrings_jm_getInstance_0()
    this%f_stdUtil => StdUtil_jm_getInstance_0()
    this%f_INSERT = 'insert'
    this%f_UPDATE = 'update'
    
    
    
    
    
    
    this%f_SUCCESS_SQL_STATEMENT = JR_unescape('Success\nSQL Statement: ')
    this%f_FAILED_SQL_STATEMENT = JR_unescape('Failed\nSQL Statement: ')
    this%f_INIT_SQL = 'InitSql'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_EQUAL_QUOTE = JR_unescape('=\"')
    this%f_METHOD_GET_ROW = 'getRow()'
    this%f_METHOD_UPDATE_WHERE = 'updateWhere()'
    this%f_ROW_VALUE_LABEL = 'Row Value: '
    this%f_NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
    this%f_INSERT_END = ''')'
        call this%jm_setDatabaseConnectionInfoInterface_1(j_databaseConnectionInfoInterface)
  end function

  recursive subroutine InitSql_jm_setTable_1(this, j_tableName)
    class(InitSql), target :: this
    character(len=*), intent(in) :: j_tableName
        this%f_tableName = j_tableName
  end subroutine

  recursive subroutine InitSql_jm_setDatabaseConnectionInfoInterface_1(this, j_databaseConnectionInfoInterface)
    class(InitSql), target :: this
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
        this%f_databaseConnectionInfoInterface => j_databaseConnectionInfoInterface
  end subroutine

  recursive function InitSql_jm_createTable_1(this, j_tableData) result(jresult)
    class(InitSql), target :: this
    character(len=*), intent(in) :: j_tableData
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Creating Table: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_tableData)
            call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this%f_INIT_SQL, 'createTable()')
            jdiscardRef => this%jm_executeSQLStatement_1(j_tableData)
            jresult = .true.
            return
  end function

  recursive function InitSql_jm_dropTable_0(this) result(jresult)
    class(InitSql), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_sqlStatement
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_sqlStatement = (this%f_sqlStrings%f_DROP_TABLE // this%f_tableName)
        continue ! try
            jdiscardRef => this%jm_executeSQLStatement_1(j_sqlStatement)
            jresult = .true.
            return
  end function

  recursive function InitSql_jm_getRow_1(this, j_keysAndValues) result(jresult)
    class(InitSql), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    class(HashMap), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(HashMap), pointer :: j_result
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    integer(4) :: j_columnCount
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SELECT_ALL_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        continue ! try
            j_result => null()
            j_set => j_keysAndValues%jm_keySet_0()
            j_keyArray = j_set%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_i = 0
            do while ((j_i < j_size))
                j_key = JR_toString(j_keyArray((j_i) + 1)%v)
                j_value = JR_toString(j_keysAndValues%jm_get_1(j_key))
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_i < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                end if
                j_i = j_i + 1
            end do
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            associate (jstatic_N77082 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77082%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call PreLogUtil_jm_put_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // j_sqlStatement), this%f_INIT_SQL, this%f_METHOD_GET_ROW)
            end if
            end associate
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            j_resultSetMetaData => j_rset%jm_getMetaData_0()
            do while (j_rset%jm_next_0())
                j_result => this%f_stdUtil%jm_createHashMap_0()
                j_columnCount = j_resultSetMetaData%jm_getColumnCount_0()
                j_index = 1
                do while ((j_index <= j_columnCount))
                    j_columnName = j_resultSetMetaData%jm_getColumnName_1(j_index)
                    j_field = j_rset%jm_getString_1(j_columnName)
                    jdiscardRef => j_result%jm_put_2(j_columnName, j_field)
                    j_index = j_index + 1
                end do
                associate (jstatic_N77618 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77618%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                    call PreLogUtil_jm_put_3((this%f_ROW_VALUE_LABEL // j_result%jm_toString_0()), this%f_INIT_SQL, this%f_METHOD_GET_ROW)
                end if
                end associate
                jresult => j_result
                return
            end do
            associate (jstatic_N77788 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77788%jm_contains_1(jtemp5%f_SQLLOGGINGERROR)) then
                call PreLogUtil_jm_put_3(this%f_NO_RESULTS_IN_RESULT_SET, this%f_INIT_SQL, this%f_METHOD_GET_ROW)
            end if
            end associate
            jresult => null()
            return
  end function

  recursive subroutine InitSql_jm_updateWhere_3(this, j_key, j_value, j_updatedKeyValuePairs)
    class(InitSql), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(HashMap), target, optional :: j_updatedKeyValuePairs
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_columnArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_columnValue
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(JObject), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_UPDATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SET)
        continue ! try
            jtemp7 => j_updatedKeyValuePairs%jm_keySet_0()
            j_columnArray = jtemp7%jm_toArray_0()
            j_size = size(j_columnArray, 1)
            j_i = 0
            do while ((j_i < j_size))
                j_columnName = JR_toString(j_columnArray((j_i) + 1)%v)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_EQUAL_QUOTE)
                j_columnValue = JR_toString(j_updatedKeyValuePairs%jm_get_1(j_columnName))
                if (.false.) then
                    j_columnValue = this%f_stringUtil%f_EMPTY_STRING
                else
                    continue
                end if
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_columnValue))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_i < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_COMMA)
                end if
                j_i = j_i + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            jdiscardRef => this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N79212 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79212%jm_contains_1(jtemp8%f_SQLLOGGING)) then
                call PreLogUtil_jm_put_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this%f_INIT_SQL, this%f_METHOD_UPDATE_WHERE)
            end if
            end associate
  end subroutine

  recursive subroutine InitSql_jm_insert_1(this, j_values)
    class(InitSql), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_INSERT_INTO)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_VALUES)
        continue ! try
            j_size = j_values%jm_size_0()
            j_i = 0
            do while ((j_i < (j_size - 1)))
                j_value = this%jm_getValue_1(JR_toString(j_values%jm_get_1(j_i)))
                jdiscardRef => j_stringBuffer%jm_append_1(j_value)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SINGLE_QUOTE_COMMA_SEP)
                j_i = j_i + 1
            end do
            j_value = this%jm_getValue_1(JR_toString(j_values%jm_get_1((j_values%jm_size_0() - 1))))
            jdiscardRef => j_stringBuffer%jm_append_1(j_value)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_INSERT_END)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            jdiscardRef => this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N80300 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80300%jm_contains_1(jtemp10%f_SQLLOGGING)) then
                call PreLogUtil_jm_put_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this%f_INIT_SQL, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive function InitSql_jm_getValue_1(this, j_value) result(jresult)
    class(InitSql), target :: this
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: jtemp12
        jtemp12 => StringValidationUtil_jm_getInstance_0()
        if (jtemp12%jm_isEmpty_1(j_value)) then
            jresult = this%f_stringUtil%f_EMPTY_STRING
            return
        else
            jresult = j_value
            return
        end if
  end function

  recursive function InitSql_jm_executeSQLStatement_1(this, j_statement) result(jresult)
    class(InitSql), target :: this
    character(len=*), intent(in) :: j_statement
    class(ResultSet), pointer :: jresult
    class(Statement), pointer :: j_stmt
    class(ResultSet), pointer :: j_rset
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. associated(this%f_conn))) then
                call this%jm_initialize_0()
            end if
            j_stmt => this%f_conn%jm_createStatement_0()
            call j_stmt%jm_execute_1(j_statement)
            j_rset => j_stmt%jm_getResultSet_0()
            call j_stmt%jm_close_0()
            jresult => j_rset
            return
  end function

  recursive subroutine InitSql_jm_createConnection_0(this)
    class(InitSql), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((this%f_useridAndPassword .eqv. .true.)) then
                this%f_conn => DriverManager_jm_getConnection_3(this%f_databaseConnectionInfoInterface%jm_getUrl_0(), this%f_userid, this%f_password)
            else
                this%f_conn => DriverManager_jm_getConnection_1(this%f_databaseConnectionInfoInterface%jm_getUrl_0())
            end if
  end subroutine

  recursive subroutine InitSql_jm_initialize_0(this)
    class(InitSql), target :: this
    character(len=:), allocatable :: j_jdbcDriver
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    character(len=:), allocatable :: jtemp20
    class(String), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue ! try
                j_jdbcDriver = this%f_databaseConnectionInfoInterface%jm_getJdbcDriver_0()
                jtemp20 = JR_className(this%f_databaseConnectionInfoInterface)
                jtemp19 => StringMaker_jnew_0()
                jtemp18 => jtemp19%jm_append_1('Loading DbConnnectionInfo: ')
                jtemp17 => jtemp18%jm_append_1(jtemp20)
                jtemp16 => jtemp17%jm_append_1(' Driver: ')
                jtemp15 => jtemp16%jm_append_1(j_jdbcDriver)
                call PreLogUtil_jm_put_3(jtemp15%jm_toString_0(), this%f_INIT_SQL, 'initialize()')
                jtemp21 => Class_jm_forName_1(j_jdbcDriver)
                jdiscardRef => jtemp21%jm_newInstance_0()
            if ((.false. .and. .false.)) then
                this%f_useridAndPassword = .true.
            end if
            call this%jm_createConnection_0()
  end subroutine

  recursive function InitSql_jm_getDatabaseConnectionInfoInterface_0(this) result(jresult)
    class(InitSql), target :: this
    class(DatabaseConnectionInfoInterface), pointer :: jresult
        jresult => this%f_databaseConnectionInfoInterface
        return
  end function
end module InitSql_m

