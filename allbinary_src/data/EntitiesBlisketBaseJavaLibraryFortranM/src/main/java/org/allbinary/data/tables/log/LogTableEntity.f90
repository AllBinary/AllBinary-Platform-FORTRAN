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
! package org.allbinary.data.tables.log
module LogTableEntity_m
  use JR_m
  use EntryData_m
  use LogDbInitInfo_m
  use AbeHttpRequestInfoData_m
  use AbSqlBean_m
  use StringMaker_m
  use BasicArrayList_m
  use LogTableEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: LogTableEntity
  contains
    procedure :: jm_createTableStatement_0 => LogTableEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => LogTableEntity_jm_createTable_0
    procedure :: jm_deleteWhere_2 => LogTableEntity_jm_deleteWhere_2
    procedure :: jm_insert_1 => LogTableEntity_jm_insert_1
    procedure :: jm_dropTable_0 => LogTableEntity_jm_dropTable_0
  end type

  ! LogTableEntity used as a LogTableEntityInterface
  type, extends(LogTableEntityInterface) :: LogTableEntity_jas_LogTableEntityInterface
    class(LogTableEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_deleteWhere_2 => LogTableEntity_jas_LogTableEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => LogTableEntity_jas_LogTableEntityInterface_jm_insert_1
  end type


contains

  function LogTableEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogTableEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogTableEntity)
      jresult => object
    class is (LogTableEntity_jas_LogTableEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function LogTableEntity_jas_LogTableEntityInterface_jnew(object) result(jresult)
    class(LogTableEntity), target :: object
    class(LogTableEntity_jas_LogTableEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'LogTableEntity'
    jresult%jtarget => object
  end function

  recursive subroutine LogTableEntity_jas_LogTableEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(LogTableEntity_jas_LogTableEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive subroutine LogTableEntity_jas_LogTableEntityInterface_jm_insert_1(this, j_values)
    class(LogTableEntity_jas_LogTableEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function LogTableEntity_jnew_0() result(this)
    class(LogTableEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LogTableEntity'
    this%f_tableName = ''
    this%f_tableName = 'log'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive function LogTableEntity_jm_createTableStatement_0(this) result(jresult)
    class(LogTableEntity), target :: this
    character(len=:), allocatable :: jresult
    class(AbeHttpRequestInfoData), pointer :: j_abeHttpRequestInfoData
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(EntryData), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_abeHttpRequestInfoData => AbeHttpRequestInfoData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp19 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp18 => jtemp19%jm_append_1(this%f_tableName)
        jtemp17 => jtemp18%jm_append_1(this%f_sqlStrings%f_START)
        jtemp16 => jtemp17%jm_append_1(this%f_sqlStrings%f_ID)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp14 => jtemp15%jm_append_1(j_abeHttpRequestInfoData%f_HTTP_USER_AGENT)
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp12 => jtemp13%jm_append_1(j_abeHttpRequestInfoData%f_REMOTE_HOST)
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp10 => jtemp11%jm_append_1(j_abeHttpRequestInfoData%f_REMOTE_ADDRESS)
        jtemp9 => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp8 => jtemp9%jm_append_1(j_abeHttpRequestInfoData%f_REQUEST_FILE_PATH)
        jtemp7 => jtemp8%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => EntryData_jm_getInstance_0()
        jtemp6 => jtemp7%jm_append_1(j_abeHttpRequestInfoData%f_REMOTE_PORT)
        jtemp5 => jtemp6%jm_append_1(this%f_sqlTypeStrings%f_MAX_INT_UNSIGNED_NOT_NULL)
        jtemp4 => jtemp5%jm_append_1(jtemp20%f_TIMECREATED)
        jtemp3 => jtemp4%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp2 => jtemp3%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp1 => jtemp2%jm_append_1(this%f_sqlStrings%f_ID)
        jdiscardRef => jtemp1%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function LogTableEntity_jm_createTable_0(this) result(jresult)
    class(LogTableEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine LogTableEntity_jm_deleteWhere_2(this, j_key, j_value)
    class(LogTableEntity), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive subroutine LogTableEntity_jm_insert_1(this, j_values)
    class(LogTableEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_insert_1(j_values)
  end subroutine

  recursive function LogTableEntity_jm_dropTable_0(this) result(jresult)
    class(LogTableEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module LogTableEntity_m

function LogTableEntity_jnew_0_jext() result(this)
  use LogTableEntity_m, only: JObject, LogTableEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LogTableEntity_jnew_0()
end function

