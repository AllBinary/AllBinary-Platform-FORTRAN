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
module AbSqlTable_m
  use JR_m
  use DbConnectionInfo_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbSqlBasic_m
  implicit none

  type, extends(AbSqlBasic) :: AbSqlTable
    character(len=:), allocatable :: f_tableName
    character(len=:), allocatable :: f_METHOD_CREATED_TABLE
    character(len=:), allocatable :: f_METHOD_DROP_TABLE
    character(len=:), allocatable :: f_TABLE_CREATION_SUCCESS
    character(len=:), allocatable :: f_DROPPED_SUCCESS
  contains
    procedure :: jm_setTableName_1 => AbSqlTable_jm_setTableName_1
    procedure :: jm_getTableName_0 => AbSqlTable_jm_getTableName_0
    procedure :: jm_createTable_1 => AbSqlTable_jm_createTable_1
    procedure :: jm_dropTable_0 => AbSqlTable_jm_dropTable_0
  end type


contains

  function AbSqlTable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlTable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlTable)
      jresult => object
    end select
  end function

  recursive function AbSqlTable_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlTable), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlTable'
    this%f_tableName = ''
    this%f_METHOD_CREATED_TABLE = ''
    this%f_METHOD_DROP_TABLE = ''
    this%f_TABLE_CREATION_SUCCESS = ''
    this%f_DROPPED_SUCCESS = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    this%f_METHOD_CREATED_TABLE = 'createTable()'
    this%f_METHOD_DROP_TABLE = 'dropTable()'
    this%f_TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
    this%f_DROPPED_SUCCESS = ' Dropped Successfully'
        continue ! super()
  end function

  recursive subroutine AbSqlTable_jm_setTableName_1(this, j_tableName)
    class(AbSqlTable), target :: this
    character(len=*), intent(in) :: j_tableName
        this%f_tableName = j_tableName
  end subroutine

  recursive function AbSqlTable_jm_getTableName_0(this) result(jresult)
    class(AbSqlTable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_tableName
        return
  end function

  recursive function AbSqlTable_jm_createTable_1(this, j_data) result(jresult)
    class(AbSqlTable), target :: this
    character(len=*), intent(in) :: j_data
    character(len=:), allocatable :: jresult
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
        continue ! try
            call this%jm_executeSQLStatement_1(j_data)
            associate (jstatic_N71012 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71012%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((((this%f_TABLE_CREATION_SUCCESS // this%f_tableName) // ' with statement: ') // j_data), this, this%f_METHOD_CREATED_TABLE)
            end if
            end associate
            jresult = (this%f_tableName // this%f_sqlStrings%f_CREATE_RETURN)
            return
  end function

  recursive function AbSqlTable_jm_dropTable_0(this) result(jresult)
    class(AbSqlTable), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_sqlStatement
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
        j_sqlStatement = (this%f_sqlStrings%f_DROP_TABLE // this%f_tableName)
        continue ! try
            call this%jm_executeSQLStatement_1(j_sqlStatement)
            associate (jstatic_N71571 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71571%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SUCCESS_SQL_STATEMENT // j_sqlStatement), this, this%f_METHOD_DROP_TABLE)
            end if
            end associate
            jresult = (this%f_tableName // this%f_DROPPED_SUCCESS)
            return
  end function
end module AbSqlTable_m

