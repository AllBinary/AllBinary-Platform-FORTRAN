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
module AbSqlBean_m
  use JR_m
  use ResultSet_m
  use HashMap_m
  use Set_m
  use DbConnectionInfo_m
  use LogUtil_m
  use StringMaker_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbSqlRow_m
  implicit none

  type, extends(AbSqlRow) :: AbSqlBean
    character(len=:), allocatable :: f_METHOD_GET_FIELD
    character(len=:), allocatable :: f_METHOD_IS_SUBSET_OF_ENTRY
  contains
    procedure :: jm_getField_3 => AbSqlBean_jm_getField_3
    procedure :: jm_getField_2 => AbSqlBean_jm_getField_2
    procedure :: jm_isSubsetOfEntry_3 => AbSqlBean_jm_isSubsetOfEntry_3
  end type


contains

  function AbSqlBean_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlBean), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlBean)
      jresult => object
    end select
  end function

  recursive function AbSqlBean_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlBean), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlBean'
    this%f_METHOD_GET_FIELD = ''
    this%f_METHOD_IS_SUBSET_OF_ENTRY = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_METHOD_GET_FIELD = 'getField'
    this%f_METHOD_IS_SUBSET_OF_ENTRY = 'isSubsetOfEntry'
        continue ! super()
  end function

  recursive function AbSqlBean_jm_getField_3(this, j_key, j_value, j_requestedField) result(jresult)
    class(AbSqlBean), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    character(len=*), intent(in) :: j_requestedField
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sqlStatement
    character(len=:), allocatable :: j_field
    class(ResultSet), pointer :: j_rset
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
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
        jdiscardRef => j_stringBuffer%jm_append_1(j_requestedField)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_key)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_value)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
        j_sqlStatement = j_stringBuffer%jm_toString_0()
        continue ! try
            j_field = this%f_stringUtil%f_EMPTY_STRING
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            do while (j_rset%jm_next_0())
                j_field = j_rset%jm_getString_1(j_requestedField)
                associate (jstatic_N72213 => LogConfigTypes_jstatic_LOGGING())
                jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72213%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SQL_STATEMENT_LABEL)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_sqlStatement)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FIELD_VALUE)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_field)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET_FIELD)
                end if
                end associate
                jresult = j_field
                return
            end do
            jresult = null()
            return
  end function

  recursive function AbSqlBean_jm_getField_2(this, j_keysAndValues, j_requestedField) result(jresult)
    class(AbSqlBean), target :: this
    class(HashMap), target, optional :: j_keysAndValues
    character(len=*), intent(in) :: j_requestedField
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_field
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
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
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SELECT)
        jdiscardRef => j_stringBuffer%jm_append_1(j_requestedField)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
        continue ! try
            j_field = this%f_stringUtil%f_EMPTY_STRING
            j_set => j_keysAndValues%jm_keySet_0()
            j_keyArray = j_set%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            continue
            continue
            j_i = 0
            do while ((j_i < j_size))
                j_key = JR_toString(j_keyArray((j_i) + 1)%v)
                j_value = JR_toString(j_keysAndValues%jm_get_1(j_key))
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_value)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
                if ((j_i < (j_size - 1))) then
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_AND)
                end if
                j_i = j_i + 1
            end do
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            do while (j_rset%jm_next_0())
                j_field = j_rset%jm_getString_1(j_requestedField)
                associate (jstatic_N73930 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73930%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SQL_STATEMENT_LABEL)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_sqlStatement)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FIELD_VALUE)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_field)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET_FIELD)
                end if
                end associate
                jresult = j_field
                return
            end do
            jresult = null()
            return
  end function

  recursive function AbSqlBean_jm_isSubsetOfEntry_3(this, j_key, j_value, j_columnsAndValues) result(jresult)
    class(AbSqlBean), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(HashMap), target, optional :: j_columnsAndValues
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatement
    class(ResultSet), pointer :: j_rset
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_field
    type(JRef), allocatable :: j_keyArray2(:)
    integer(4) :: j_size2
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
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
        continue ! try
            jtemp5 => j_columnsAndValues%jm_keySet_0()
            j_keyArray = jtemp5%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            j_i = 0
            do while ((j_i < j_size))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
                jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(j_keyArray((j_i) + 1)%v))
                j_i = j_i + 1
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_FROM)
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_WHERE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_EQUAL_QUOTE)
            jdiscardRef => j_stringBuffer%jm_append_1(j_value)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CLOSE_QUOTE)
            j_sqlStatement = j_stringBuffer%jm_toString_0()
            j_rset => this%jm_executeSQLStatement_1(j_sqlStatement)
            continue
            continue
            do while (j_rset%jm_next_0())
                jtemp6 => j_columnsAndValues%jm_keySet_0()
                j_keyArray2 = jtemp6%jm_toArray_0()
                j_size2 = size(j_keyArray2, 1)
                j_i = 0
                do while ((j_i < j_size2))
                    j_columnName = JR_toString(j_keyArray2((j_i) + 1)%v)
                    jtemp7 => j_rset%jm_getObject_1(j_columnName)
                    j_field = JR_toString(jtemp7)
                    if ((JR_compareTo(j_field, JR_toString(j_columnsAndValues%jm_get_1(j_columnName))) /= 0)) then
                        jresult = GLOBALS2_jstatic_NOTASUBSET()
                        return
                    end if
                    j_i = j_i + 1
                end do
            end do
            if ((j_rset%jm_getRow_0() /= 1)) then
                jresult = GLOBALS2_jstatic_NOTASUBSET()
                return
            else
                jresult = GLOBALS2_jstatic_ISASUBSET()
                return
            end if
  end function
end module AbSqlBean_m

