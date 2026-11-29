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
! package org.allbinary.data.tables.user.quoterequest
module QuoteRequestEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use UserDbInitInfo_m
  use QuoteRequestData_m
  use UserData_m
  use QuoteRequest_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use QuoteRequestEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: QuoteRequestEntity
  contains
    procedure :: jm_insert_1 => QuoteRequestEntity_jm_insert_1
    procedure :: jm_get_2 => QuoteRequestEntity_jm_get_2
    procedure :: jm_getIds_1 => QuoteRequestEntity_jm_getIds_1
    procedure :: jm_deleteWhere_2 => QuoteRequestEntity_jm_deleteWhere_2
    procedure :: jm_createTableStatement_0 => QuoteRequestEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => QuoteRequestEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => QuoteRequestEntity_jm_dropTable_0
    procedure :: jm_update_2 => QuoteRequestEntity_jm_update_2
  end type

  ! QuoteRequestEntity used as a QuoteRequestEntityInterface
  type, extends(QuoteRequestEntityInterface) :: QuoteRequestEntity_jas_QuoteRequestEntityInterface
    class(QuoteRequestEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_insert_1
    procedure :: jm_get_2 => QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_get_2
    procedure :: jm_getIds_1 => QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_getIds_1
    procedure :: jm_deleteWhere_2 => QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm__3c1fb5fb
    procedure :: jm_update_2 => QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_update_2
  end type


contains

  function QuoteRequestEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestEntity)
      jresult => object
    class is (QuoteRequestEntity_jas_QuoteRequestEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function QuoteRequestEntity_jas_QuoteRequestEntityInterface_jnew(object) result(jresult)
    class(QuoteRequestEntity), target :: object
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'QuoteRequestEntity'
    jresult%jtarget => object
  end function

  recursive subroutine QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_insert_1(this, j_values)
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_get_2(this, j_userName, j_id) result(jresult)
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_id
    class(QuoteRequest), pointer :: jresult
    jresult => this%jtarget%jm_get_2(j_userName, j_id)
  end function

  recursive function QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_getIds_1(this, j_userName) result(jresult)
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getIds_1(j_userName)
  end function

  recursive subroutine QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm__3c1fb5fb(this, j_key, j_value)
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive subroutine QuoteRequestEntity_jas_QuoteRequestEntityInterface_jm_update_2(this, j_userName, j_updatedValues)
    class(QuoteRequestEntity_jas_QuoteRequestEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_2(j_userName, j_updatedValues)
  end subroutine

  recursive function QuoteRequestEntity_jnew_0() result(this)
    class(QuoteRequestEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'QuoteRequestEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'quoterequest'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine QuoteRequestEntity_jm_insert_1(this, j_values)
    class(QuoteRequestEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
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
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N73460 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73460%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive function QuoteRequestEntity_jm_get_2(this, j_userName, j_id) result(jresult)
    class(QuoteRequestEntity), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_id
    class(QuoteRequest), pointer :: jresult
    class(HashMap), pointer :: j_row
    class(HashMap), pointer :: j_quoteRequestHashMap
    class(StdUtil), pointer :: jtemp3
    class(QuoteRequestData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_row => jtemp3%jm_createHashMap_0()
        jdiscardRef => j_row%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
        jtemp4 => QuoteRequestData_jm_getInstance_0()
        jdiscardRef => j_row%jm_put_2(jtemp4%f_ID, JR_intString(j_id))
        j_quoteRequestHashMap => this%AbSqlBean%jm_getRow_1(j_row)
        if (associated(j_quoteRequestHashMap)) then
            jresult => QuoteRequest_jnew_1(j_quoteRequestHashMap)
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function QuoteRequestEntity_jm_getIds_1(this, j_userName) result(jresult)
    class(QuoteRequestEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    class(QuoteRequestData), pointer :: jtemp5
        jtemp5 => QuoteRequestData_jm_getInstance_0()
        jresult => this%AbSqlBean%jm_getColumnWhere_3(jtemp5%f_ID, UserData_jstatic_USERNAME(), j_userName)
        return
  end function

  recursive subroutine QuoteRequestEntity_jm_deleteWhere_2(this, j_key, j_value)
    class(QuoteRequestEntity), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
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
            associate (jstatic_N74304 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74304%jm_contains_1(jtemp6%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'deleteWhere')
            end if
            end associate
  end subroutine

  recursive function QuoteRequestEntity_jm_createTableStatement_0(this) result(jresult)
    class(QuoteRequestEntity), target :: this
    character(len=:), allocatable :: jresult
    class(QuoteRequestData), pointer :: j_quoteRequestData
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(EntryData), pointer :: jtemp11
    class(EntryData), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_quoteRequestData => QuoteRequestData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp9 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp8 => jtemp9%jm_append_1(this%f_tableName)
        jdiscardRef => jtemp8%jm_append_1(this%f_sqlStrings%f_START)
        jtemp10 => j_stringBuffer%jm_append_1(j_quoteRequestData%f_ID)
        jdiscardRef => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_PROJECT_INFO)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_CUSTOMER_COMMENTS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_BUDGET)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_TIMEFRAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_COMMENTS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp11 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%f_TIMECREATED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp12 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%f_LASTMODIFIED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jdiscardRef => j_stringBuffer%jm_append_1(j_quoteRequestData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function QuoteRequestEntity_jm_createTable_0(this) result(jresult)
    class(QuoteRequestEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function QuoteRequestEntity_jm_dropTable_0(this) result(jresult)
    class(QuoteRequestEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_result
        j_result = this%AbSqlBean%jm_dropTable_0()
        jresult = j_result
        return
  end function

  recursive subroutine QuoteRequestEntity_jm_update_2(this, j_userName, j_updatedValues)
    class(QuoteRequestEntity), target :: this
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
end module QuoteRequestEntity_m

function QuoteRequestEntity_jnew_0_jext() result(this)
  use QuoteRequestEntity_m, only: JObject, QuoteRequestEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => QuoteRequestEntity_jnew_0()
end function

