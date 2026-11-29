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
module AbSqlColumn_m
  use JR_m
  use ResultSet_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DbConnectionInfo_m
  use LogUtil_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use AbSqlTable_m
  use Integer_m
  implicit none

  type, extends(AbSqlTable) :: AbSqlColumn
    character(len=:), allocatable :: f_LARGEST_INT_VALUE_IN_COLUMN
    character(len=:), allocatable :: f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN
    character(len=:), allocatable :: f_METHOD_GET_COLUMN
    character(len=:), allocatable :: f_METHOD_GET_COLUMN_WHERE
    character(len=:), allocatable :: f_INVALID_RESULT
  contains
    procedure :: jm_getLargestIntegerInColumnWhere_3 => AbSqlColumn_jm_getLargestIntegerInColumnWhere_3
    procedure :: jm_getColumn_1 => AbSqlColumn_jm_getColumn_1
    procedure :: jm_getColumnWhere_3 => AbSqlColumn_jm_getColumnWhere_3
  end type


contains

  function AbSqlColumn_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlColumn), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlColumn)
      jresult => object
    end select
  end function

  recursive function AbSqlColumn_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlColumn), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlColumn'
    this%f_LARGEST_INT_VALUE_IN_COLUMN = ''
    this%f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN = ''
    this%f_METHOD_GET_COLUMN = ''
    this%f_METHOD_GET_COLUMN_WHERE = ''
    this%f_INVALID_RESULT = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_LARGEST_INT_VALUE_IN_COLUMN = JR_unescape('\nLargest Int Value in column: ')
    this%f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN = 'getLargestIntegerInColumn'
    this%f_METHOD_GET_COLUMN = 'getColumn'
    this%f_METHOD_GET_COLUMN_WHERE = 'getColumnWhere'
    this%f_INVALID_RESULT = '-1'
        continue ! super()
  end function

  recursive function AbSqlColumn_jm_getLargestIntegerInColumnWhere_3(this, j_columnName, j_key, j_value) result(jresult)
    class(AbSqlColumn), target :: this
    character(len=*), intent(in) :: j_columnName
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    integer(4) :: j_largest
    class(ResultSet), pointer :: j_rset
    integer(4) :: j_intValue
    character(len=:), allocatable :: j_largestAsString
    integer(4) :: jtemp1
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
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SELECT)
        jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_key)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_value)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
        j_sqlStatement = j_stringBuffer%jm_toString_0()
        continue ! try
            j_largest = 0
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            do while (j_rset%jm_next_0())
                j_intValue = j_rset%jm_getInt_1(j_columnName)
                if ((j_intValue > j_largest)) then
                    j_largest = j_intValue
                end if
            end do
            jtemp1 = j_largest
            j_largestAsString = jtemp1%jm_toString_0()
            associate (jstatic_N72092 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72092%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SQL_STATEMENT_LABEL)
                jdiscardRef => j_stringBuffer%jm_append_1(j_sqlStatement)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_LARGEST_INT_VALUE_IN_COLUMN)
                jdiscardRef => j_stringBuffer%jm_append_1(j_largestAsString)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            end if
            end associate
            jresult = j_largestAsString
            return
  end function

  recursive function AbSqlColumn_jm_getColumn_1(this, j_columnName) result(jresult)
    class(AbSqlColumn), target :: this
    character(len=*), intent(in) :: j_columnName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_column
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    character(len=:), allocatable :: j_field
    class(JObject), pointer :: jtemp4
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
        j_column => BasicArrayListD_jnew_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SELECT)
        jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        j_sqlStatement = j_stringBuffer%jm_toString_0()
        continue ! try
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            do while (j_rset%jm_next_0())
                jtemp4 => j_rset%jm_getObject_1(j_columnName)
                j_field = JR_toString(jtemp4)
                jdiscardBoolean = j_column%jm_add_1(JR_boxString(j_field))
            end do
            associate (jstatic_N73160 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73160%jm_contains_1(jtemp5%f_SQLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SQL_STATEMENT_LABEL)
                jdiscardRef => j_stringBuffer%jm_append_1(j_sqlStatement)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_COLUMN_VALUE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_column%jm_toString_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET_COLUMN)
            end if
            end associate
            jresult => j_column
            return
  end function

  recursive function AbSqlColumn_jm_getColumnWhere_3(this, j_columnName, j_key, j_value) result(jresult)
    class(AbSqlColumn), target :: this
    character(len=*), intent(in) :: j_columnName
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(BasicArrayList), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    class(BasicArrayList), pointer :: j_column
    class(ResultSet), pointer :: j_rset
    character(len=:), allocatable :: j_field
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SELECT)
        jdiscardRef => j_stringBuffer%jm_append_1(j_columnName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_key)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_value)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
        j_sqlStatement = j_stringBuffer%jm_toString_0()
        j_column => BasicArrayListD_jnew_0()
        continue
        continue
        continue ! try
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            do while (j_rset%jm_next_0())
                jtemp7 => j_rset%jm_getObject_1(j_columnName)
                j_field = JR_toString(jtemp7)
                jdiscardBoolean = j_column%jm_add_1(JR_boxString(j_field))
            end do
            associate (jstatic_N74401 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74401%jm_contains_1(jtemp8%f_SQLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SQL_STATEMENT_LABEL)
                jdiscardRef => j_stringBuffer%jm_append_1(j_sqlStatement)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_COLUMN_VALUE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_column%jm_toString_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET_COLUMN_WHERE)
            end if
            end associate
            jresult => j_column
            return
  end function
end module AbSqlColumn_m

