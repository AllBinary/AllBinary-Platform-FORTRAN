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
module AbSqlRow_m
  use JR_m
  use ResultSet_m
  use ResultSetMetaData_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DbConnectionInfo_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use Replace_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbSqlColumn_m
  implicit none

  type, extends(AbSqlColumn) :: AbSqlRow
    character(len=:), allocatable :: f_EQUAL_QUOTE
    character(len=:), allocatable :: f_ESCAPE_QUOTES
    character(len=:), allocatable :: f_GET_ROW
    character(len=:), allocatable :: f_METHOD_GET_ROW
    character(len=:), allocatable :: f_METHOD_GET_ROWS
    character(len=:), allocatable :: f_METHOD_GET_ALL_ROWS
    character(len=:), allocatable :: f_METHOD_UPDATE_WHERE
    character(len=:), allocatable :: f_METHOD_GET_ROWS_WHERE_BETWEEN
    character(len=:), allocatable :: f_METHOD_DELETE_WHERE
    character(len=:), allocatable :: f_ROW_VALUE_LABEL
    character(len=:), allocatable :: f_ROW_VALUES_LABEL
    character(len=:), allocatable :: f_NO_RESULTS_IN_RESULT_SET
    character(len=:), allocatable :: f_COLUMN_NAME_LABEL
    character(len=:), allocatable :: f_INSERT_END
  contains
    procedure :: jm_getValue_1 => AbSqlRow_jm_getValue_1
    procedure :: jm_updateWhere_3 => AbSqlRow_jm_updateWhere_3
    procedure :: jm_updateWhere_2 => AbSqlRow_jm_updateWhere_2
    procedure :: jm_deleteWhere_2 => AbSqlRow_jm_deleteWhere_2
    procedure :: jm_deleteWhere_1 => AbSqlRow_jm_deleteWhere_1
    procedure :: jm_insert_1 => AbSqlRow_jm_insert_1
    procedure :: jm_getRow_1 => AbSqlRow_jm_getRow_1
    procedure :: jm_getRows_1 => AbSqlRow_jm_getRows_1
    procedure :: jm_getRows_2 => AbSqlRow_jm_getRows_2
    procedure :: jm_getAllRows_0 => AbSqlRow_jm_getAllRows_0
    procedure :: jm_getRowsWhereBetween_4 => AbSqlRow_jm_getRowsWhereBetween_4
    procedure :: jm_getRowsWhereBetween_3 => AbSqlRow_jm_getRowsWhereBetween_3
  end type


contains

  function AbSqlRow_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlRow), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlRow)
      jresult => object
    end select
  end function

  recursive function AbSqlRow_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlRow), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlRow'
    this%f_EQUAL_QUOTE = ''
    this%f_ESCAPE_QUOTES = ''
    this%f_GET_ROW = ''
    this%f_METHOD_GET_ROW = ''
    this%f_METHOD_GET_ROWS = ''
    this%f_METHOD_GET_ALL_ROWS = ''
    this%f_METHOD_UPDATE_WHERE = ''
    this%f_METHOD_GET_ROWS_WHERE_BETWEEN = ''
    this%f_METHOD_DELETE_WHERE = ''
    this%f_ROW_VALUE_LABEL = ''
    this%f_ROW_VALUES_LABEL = ''
    this%f_NO_RESULTS_IN_RESULT_SET = ''
    this%f_COLUMN_NAME_LABEL = ''
    this%f_INSERT_END = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_EQUAL_QUOTE = JR_unescape('=\"')
    this%f_ESCAPE_QUOTES = JR_unescape('\\\"')
    this%f_GET_ROW = 'Row Value: '
    this%f_METHOD_GET_ROW = 'getRow()'
    this%f_METHOD_GET_ROWS = 'getRows()'
    this%f_METHOD_GET_ALL_ROWS = 'getAllRows()'
    this%f_METHOD_UPDATE_WHERE = 'updateWhere()'
    this%f_METHOD_GET_ROWS_WHERE_BETWEEN = 'getRowsWhereBetween()'
    this%f_METHOD_DELETE_WHERE = 'deleteWhere()'
    this%f_ROW_VALUE_LABEL = 'Row Value: '
    this%f_ROW_VALUES_LABEL = 'Row Values: '
    this%f_NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
    this%f_COLUMN_NAME_LABEL = 'columnName: '
    this%f_INSERT_END = ''')'
        continue ! super()
  end function

  recursive function AbSqlRow_jm_getValue_1(this, j_value) result(jresult)
    class(AbSqlRow), target :: this
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: jtemp1
        jtemp1 => StringValidationUtil_jm_getInstance_0()
        if (jtemp1%jm_isEmpty_1(j_value)) then
            jresult = this%f_stringUtil%f_EMPTY_STRING
            return
        else
            jresult = j_value
            return
        end if
  end function

  recursive subroutine AbSqlRow_jm_updateWhere_3(this, j_key, j_value, j_updatedKeyValuePairs)
    class(AbSqlRow), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(HashMap), target, optional :: j_updatedKeyValuePairs
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_columnValue
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(JObject), pointer :: jtemp2
    class(Replace), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SET)
        continue ! try
            jtemp2 => j_updatedKeyValuePairs%jm_keySet_0()
            j_keyArray = jtemp2%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_i = 0
            do while ((j_i < j_size))
                j_columnName = JR_toString(j_keyArray((j_i) + 1)%v)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_EQUAL_QUOTE)
                j_columnValue = JR_toString(j_updatedKeyValuePairs%jm_get_1(j_columnName))
                if (.false.) then
                    j_columnValue = this%f_stringUtil%f_EMPTY_STRING
                else
                    jtemp3 => Replace_jnew_2(this%f_sqlStrings%f_CLOSE_QUOTE, this%f_ESCAPE_QUOTES)
                    j_columnValue = jtemp3%jm_all_1(j_columnValue)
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
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N73626 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73626%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_METHOD_UPDATE_WHERE)
            end if
            end associate
  end subroutine

  recursive subroutine AbSqlRow_jm_updateWhere_2(this, j_whereKeyValuePairs, j_updatedKeyValuePairs)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_whereKeyValuePairs
    class(HashMap), target, optional :: j_updatedKeyValuePairs
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_columnValue
    integer(4) :: j_i
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray2(:)
    integer(4) :: j_size2
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    character(len=:), allocatable :: j_sqlStatement
    class(JObject), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(Replace), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SET)
        continue ! try
            jtemp6 => j_updatedKeyValuePairs%jm_keySet_0()
            j_keyArray = jtemp6%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_i = 0
            do while ((j_i < j_size))
                j_columnName = JR_toString(j_keyArray((j_i) + 1)%v)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_EQUAL_QUOTE)
                associate (jstatic_N74479 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74479%jm_contains_1(jtemp7%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_COLUMN_NAME_LABEL // j_columnName), this, this%f_METHOD_UPDATE_WHERE)
                end if
                end associate
                j_columnValue = JR_toString(j_updatedKeyValuePairs%jm_get_1(j_columnName))
                if (.false.) then
                    j_columnValue = this%f_stringUtil%f_EMPTY_STRING
                else
                    jtemp8 => Replace_jnew_2(this%f_sqlStrings%f_CLOSE_QUOTE, this%f_ESCAPE_QUOTES)
                    j_columnValue = jtemp8%jm_all_1(j_columnValue)
                end if
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_columnValue))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_i < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_COMMA)
                end if
                j_i = j_i + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
            j_set => j_whereKeyValuePairs%jm_keySet_0()
            j_keyArray2 = j_set%jm_toArray_0()
            j_size2 = size(j_keyArray2, 1)
            j_i = 0
            do while ((j_i < j_size2))
                j_key = JR_toString(j_keyArray2((j_i) + 1)%v)
                j_value = JR_toString(j_whereKeyValuePairs%jm_get_1(j_key))
                block
                    jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                    if ((j_i < (j_size2 - 1))) then
                        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                    end if
                end block
                j_i = j_i + 1
            end do
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N75794 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75794%jm_contains_1(jtemp9%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_METHOD_UPDATE_WHERE)
            end if
            end associate
  end subroutine

  recursive subroutine AbSqlRow_jm_deleteWhere_2(this, j_key, j_value)
    class(AbSqlRow), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_DELETE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_key)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_value)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
        continue ! try
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N76624 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76624%jm_contains_1(jtemp11%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_METHOD_DELETE_WHERE)
            end if
            end associate
  end subroutine

  recursive subroutine AbSqlRow_jm_deleteWhere_1(this, j_keysAndValues)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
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
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_DELETE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        continue ! try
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
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N77904 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77904%jm_contains_1(jtemp13%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_METHOD_DELETE_WHERE)
            end if
            end associate
  end subroutine

  recursive subroutine AbSqlRow_jm_insert_1(this, j_values)
    class(AbSqlRow), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(Replace), pointer :: jtemp15
    class(Replace), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_VALUES)
        continue ! try
            j_i = 0
            do while ((j_i < (j_values%jm_size_0() - 1)))
                j_value = this%jm_getValue_1(JR_toString(j_values%jm_get_1(j_i)))
                jtemp15 => Replace_jnew_2(this%f_sqlStrings%f_ESCAPE, this%f_sqlStrings%f_DOUBLE_ESCAPE)
                j_value = jtemp15%jm_all_1(j_value)
                jdiscardRef => j_stringBuffer%jm_append_1(j_value)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SINGLE_QUOTE_COMMA_SEP)
                j_i = j_i + 1
            end do
            j_value = this%jm_getValue_1(JR_toString(j_values%jm_get_1((j_values%jm_size_0() - 1))))
            jtemp16 => Replace_jnew_2(this%f_sqlStrings%f_ESCAPE, this%f_sqlStrings%f_DOUBLE_ESCAPE)
            j_value = jtemp16%jm_all_1(j_value)
            jdiscardRef => j_stringBuffer%jm_append_1(j_value)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_INSERT_END)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N79087 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79087%jm_contains_1(jtemp17%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive function AbSqlRow_jm_getRow_1(this, j_keysAndValues) result(jresult)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    class(HashMap), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(HashMap), pointer :: j_result
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    integer(4) :: j_columnCount
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        continue ! try
            j_result => null()
            j_set => j_keysAndValues%jm_keySet_0()
            j_keyArray = j_set%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_key = JR_toString(j_keyArray((j_index) + 1)%v)
                j_value = JR_toString(j_keysAndValues%jm_get_1(j_key))
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_index < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                end if
                j_index = j_index + 1
            end do
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            associate (jstatic_N80312 => LogConfigTypes_jstatic_LOGGING())
            jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80312%jm_contains_1(jtemp19%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // j_sqlStatement), this, this%f_METHOD_GET_ROW)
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
                associate (jstatic_N80860 => LogConfigTypes_jstatic_LOGGING())
                jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N80860%jm_contains_1(jtemp20%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_ROW_VALUE_LABEL // j_result%jm_toString_0()), this, this%f_METHOD_GET_ROW)
                end if
                end associate
                jresult => j_result
                return
            end do
            associate (jstatic_N81025 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81025%jm_contains_1(jtemp21%f_SQLLOGGINGERROR)) then
                call this%f_logUtil%jm_putF_3(this%f_NO_RESULTS_IN_RESULT_SET, this, this%f_METHOD_GET_ROW)
            end if
            end associate
            jresult => null()
            return
  end function

  recursive function AbSqlRow_jm_getRows_1(this, j_keysAndValues) result(jresult)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    class(BasicArrayList), pointer :: jresult
    class(StringUtil), pointer :: jtemp23
        jtemp23 => StringUtil_jm_getInstance_0()
        jresult => this%jm_getRows_2(j_keysAndValues, jtemp23%f_EMPTY_STRING)
        return
  end function

  recursive function AbSqlRow_jm_getRows_2(this, j_keysAndValues, j_more) result(jresult)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    character(len=*), intent(in) :: j_more
    class(BasicArrayList), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_rows
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    class(HashMap), pointer :: j_result
    integer(4) :: j_columnCount
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    character(len=:), allocatable :: j_resultAsString
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        continue ! try
            j_rows => BasicArrayListD_jnew_0()
            j_set => j_keysAndValues%jm_keySet_0()
            j_keyArray = j_set%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_key = JR_toString(j_keyArray((j_index) + 1)%v)
                j_value = JR_toString(j_keysAndValues%jm_get_1(j_key))
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_index < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                end if
                j_index = j_index + 1
            end do
            associate (jstatic_N82324 => LogConfigTypes_jstatic_LOGGING())
            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N82324%jm_contains_1(jtemp24%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // JR_toString(j_stringBuffer)), this, this%f_METHOD_GET_ROWS)
            end if
            end associate
            jdiscardRef => j_stringBuffer%jm_append_1(j_more)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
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
                j_resultAsString = j_result%jm_toString_0()
                associate (jstatic_N83041 => LogConfigTypes_jstatic_LOGGING())
                jtemp25 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N83041%jm_contains_1(jtemp25%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_GET_ROW // j_resultAsString), this, this%f_METHOD_GET_ROWS)
                end if
                end associate
                jdiscardBoolean = j_rows%jm_add_1(j_result)
            end do
            jresult => j_rows
            return
  end function

  recursive function AbSqlRow_jm_getAllRows_0(this) result(jresult)
    class(AbSqlRow), target :: this
    class(BasicArrayList), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_rows
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    class(HashMap), pointer :: j_result
    integer(4) :: j_columnCount
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        continue ! try
            associate (jstatic_N83619 => LogConfigTypes_jstatic_LOGGING())
            jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N83619%jm_contains_1(jtemp27%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // JR_toString(j_stringBuffer)), this, this%f_METHOD_GET_ALL_ROWS)
            end if
            end associate
            j_rows => BasicArrayListD_jnew_0()
            j_sqlStatement = j_stringBuffer%jm_toString_0()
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
                associate (jstatic_N84294 => LogConfigTypes_jstatic_LOGGING())
                jtemp28 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N84294%jm_contains_1(jtemp28%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_ROW_VALUES_LABEL // j_result%jm_toString_0()), this, this%f_METHOD_GET_ALL_ROWS)
                end if
                end associate
                jdiscardBoolean = j_rows%jm_add_1(j_result)
            end do
            jresult => j_rows
            return
  end function

  recursive function AbSqlRow_jm_getRowsWhereBetween_4(this, j_whereKeyValuePairs, j_betweenColumn, j_smallest, j_largest) result(jresult)
    class(AbSqlRow), target :: this
    class(HashMap), target, optional :: j_whereKeyValuePairs
    character(len=*), intent(in) :: j_betweenColumn
    character(len=*), intent(in) :: j_smallest
    character(len=*), intent(in) :: j_largest
    class(BasicArrayList), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_rows
    class(JObject), pointer :: j_set
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    class(HashMap), pointer :: j_result
    class(BasicArrayList), pointer :: j_columnNames
    integer(4) :: j_columnCount
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(LogConfigTypeFactory), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        continue ! try
            j_rows => BasicArrayListD_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
            j_set => j_whereKeyValuePairs%jm_keySet_0()
            continue
            continue
            j_keyArray = j_set%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_key = JR_toString(j_keyArray((j_index) + 1)%v)
                j_value = JR_toString(j_whereKeyValuePairs%jm_get_1(j_key))
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getValue_1(j_value))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                j_index = j_index + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(j_betweenColumn)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_MORE_THAN_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_smallest)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
            jdiscardRef => j_stringBuffer%jm_append_1(j_betweenColumn)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_LESS_THAN_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_largest)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            associate (jstatic_N85883 => LogConfigTypes_jstatic_LOGGING())
            jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N85883%jm_contains_1(jtemp30%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // j_sqlStatement), this, this%f_METHOD_GET_ROWS_WHERE_BETWEEN)
            end if
            end associate
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            j_resultSetMetaData => j_rset%jm_getMetaData_0()
            continue
            continue
            continue
            continue
            continue
            do while (j_rset%jm_next_0())
                j_result => this%f_stdUtil%jm_createHashMap_0()
                j_columnNames => BasicArrayListD_jnew_0()
                j_columnCount = j_resultSetMetaData%jm_getColumnCount_0()
                j_index = 1
                do while ((j_index <= j_columnCount))
                    j_columnName = j_resultSetMetaData%jm_getColumnName_1(j_index)
                    j_field = j_rset%jm_getString_1(j_columnName)
                    jdiscardRef => j_result%jm_put_2(j_columnName, j_field)
                    j_index = j_index + 1
                end do
                associate (jstatic_N86561 => LogConfigTypes_jstatic_LOGGING())
                jtemp31 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N86561%jm_contains_1(jtemp31%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_ROW_VALUE_LABEL // j_result%jm_toString_0()), this, this%f_METHOD_GET_ROWS_WHERE_BETWEEN)
                end if
                end associate
                jdiscardBoolean = j_rows%jm_add_1(j_result)
            end do
            jresult => j_rows
            return
  end function

  recursive function AbSqlRow_jm_getRowsWhereBetween_3(this, j_betweenColumn, j_smallest, j_largest) result(jresult)
    class(AbSqlRow), target :: this
    character(len=*), intent(in) :: j_betweenColumn
    character(len=*), intent(in) :: j_smallest
    character(len=*), intent(in) :: j_largest
    class(BasicArrayList), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_rows
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_resultSetMetaData
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    class(HashMap), pointer :: j_result
    class(BasicArrayList), pointer :: j_columnNames
    integer(4) :: j_columnCount
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    class(LogConfigTypeFactory), pointer :: jtemp35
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        continue ! try
            j_rows => BasicArrayListD_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_betweenColumn)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_MORE_THAN_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_smallest)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
            jdiscardRef => j_stringBuffer%jm_append_1(j_betweenColumn)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_LESS_THAN_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_largest)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            associate (jstatic_N87664 => LogConfigTypes_jstatic_LOGGING())
            jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N87664%jm_contains_1(jtemp33%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_sqlStrings%f_SQL_STATEMENT_LABEL // j_sqlStatement), this, this%f_METHOD_GET_ROWS_WHERE_BETWEEN)
            end if
            end associate
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            j_resultSetMetaData => j_rset%jm_getMetaData_0()
            continue
            continue
            continue
            continue
            continue
            do while (j_rset%jm_next_0())
                j_result => this%f_stdUtil%jm_createHashMap_0()
                j_columnNames => BasicArrayListD_jnew_0()
                j_columnCount = j_resultSetMetaData%jm_getColumnCount_0()
                j_index = 1
                do while ((j_index <= j_columnCount))
                    j_columnName = j_resultSetMetaData%jm_getColumnName_1(j_index)
                    j_field = j_rset%jm_getString_1(j_columnName)
                    jdiscardRef => j_result%jm_put_2(j_columnName, j_field)
                    j_index = j_index + 1
                end do
                associate (jstatic_N88342 => LogConfigTypes_jstatic_LOGGING())
                jtemp34 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N88342%jm_contains_1(jtemp34%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_ROW_VALUE_LABEL // j_result%jm_toString_0()), this, this%f_METHOD_GET_ROWS_WHERE_BETWEEN)
                end if
                end associate
                jdiscardBoolean = j_rows%jm_add_1(j_result)
            end do
            jresult => j_rows
            return
  end function
end module AbSqlRow_m

