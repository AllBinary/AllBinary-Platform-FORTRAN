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
! package org.allbinary.data.tables.user.commerce.money.payment.transaction
module TransactionResultEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use UserDbInitInfo_m
  use UserData_m
  use OrderData_m
  use PaymentTransactionKeysFactory_m
  use TransactionResult_m
  use TransactionResultInterface_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use TransactionResultEntityInterface_m
  use Long_m
  implicit none

  type, extends(AbSqlBean) :: TransactionResultEntity
  contains
    procedure :: jm_remove_2 => TransactionResultEntity_jm_remove_2
    procedure :: jm_add_3 => TransactionResultEntity_jm_add_3
    procedure :: jm_getTransactionResultInterface_1 => TransactionResultEntity_jm_getTransactionResultInterface_1
    procedure :: jm_createTableStatement_0 => TransactionResultEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => TransactionResultEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => TransactionResultEntity_jm_dropTable_0
  end type

  ! TransactionResultEntity used as a TransactionResultEntityInterface
  type, extends(TransactionResultEntityInterface) :: TransactionResultEntity_jas_TransactionResultEntityInterface
    class(TransactionResultEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_remove_2 => TransactionResultEntity_jas_TransactionResultEntityInt_b88f6633
    procedure :: jm_add_3 => TransactionResultEntity_jas_TransactionResultEntityInt_1446ae99
    procedure :: jm_getTransactionResultInterface_1 => TransactionResultEntity_jas_TransactionResultEntityInt_6ca4470a
  end type


contains

  function TransactionResultEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionResultEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionResultEntity)
      jresult => object
    class is (TransactionResultEntity_jas_TransactionResultEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function TransactionResultEntity_jas_TransactionResultEntityInt_2154b576(object) result(jresult)
    class(TransactionResultEntity), target :: object
    class(TransactionResultEntity_jas_TransactionResultEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransactionResultEntity'
    jresult%jtarget => object
  end function

  recursive subroutine TransactionResultEntity_jas_TransactionResultEntityInt_b88f6633(this, j_userName, j_orderNumber)
    class(TransactionResultEntity_jas_TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    call this%jtarget%jm_remove_2(j_userName, j_orderNumber)
  end subroutine

  recursive subroutine TransactionResultEntity_jas_TransactionResultEntityInt_1446ae99(this, j_userName, j_orderNumber, j_resultInterface)
    class(TransactionResultEntity_jas_TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), target, optional :: j_resultInterface
    call this%jtarget%jm_add_3(j_userName, j_orderNumber, j_resultInterface)
  end subroutine

  recursive function TransactionResultEntity_jas_TransactionResultEntityInt_6ca4470a(this, j_orderNumber) result(jresult)
    class(TransactionResultEntity_jas_TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), pointer :: jresult
    jresult => this%jtarget%jm_getTransactionResultInterface_1(j_orderNumber)
  end function

  recursive function TransactionResultEntity_jnew_0() result(this)
    class(TransactionResultEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransactionResultEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'vresults'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine TransactionResultEntity_jm_remove_2(this, j_userName, j_orderNumber)
    class(TransactionResultEntity), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(HashMap), pointer :: j_whereHashMap
    class(StdUtil), pointer :: jtemp1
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
            jtemp1 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp1%jm_createHashMap_0()
            jdiscardRef => j_whereHashMap%jm_put_2(OrderData_jstatic_ID(), j_orderNumber)
            jdiscardRef => j_whereHashMap%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
            call this%AbSqlBean%jm_deleteWhere_1(j_whereHashMap)
            associate (jstatic_N74673 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74673%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'remove')
            end if
            end associate
  end subroutine

  recursive subroutine TransactionResultEntity_jm_add_3(this, j_userName, j_orderNumber, j_transactionResultInterface)
    class(TransactionResultEntity), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), target, optional :: j_transactionResultInterface
    class(BasicArrayList), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    integer(8) :: jtemp4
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
        continue ! try
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_orderNumber))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_userName))
            jdiscardBoolean = j_values%jm_addAllList_1(j_transactionResultInterface%jm_getValues_0())
            j_calendar => Calendar_jm_getInstance_0()
            jtemp4 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp4%jm_toString_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N75350 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75350%jm_contains_1(jtemp5%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'add')
            end if
            end associate
  end subroutine

  recursive function TransactionResultEntity_jm_getTransactionResultInterface_1(this, j_orderNumber) result(jresult)
    class(TransactionResultEntity), target :: this
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), pointer :: jresult
    class(HashMap), pointer :: j_resultHashMap
    class(HashMap), pointer :: j_updateKeyAndValue
    class(TransactionResult), pointer :: j_transactionResult
    class(StdUtil), pointer :: jtemp7
    class(StdUtil), pointer :: jtemp8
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
        continue ! try
            jtemp7 => StdUtil_jm_getInstance_0()
            j_resultHashMap => jtemp7%jm_createHashMap_0()
            jtemp8 => StdUtil_jm_getInstance_0()
            j_updateKeyAndValue => jtemp8%jm_createHashMap_0()
            jdiscardRef => j_updateKeyAndValue%jm_put_2(OrderData_jstatic_ID(), j_orderNumber)
            j_resultHashMap => this%AbSqlBean%jm_getRow_1(j_updateKeyAndValue)
            if (associated(j_resultHashMap)) then
                j_transactionResult => TransactionResult_jnew_1(j_resultHashMap)
                associate (jstatic_N75983 => LogConfigTypes_jstatic_LOGGING())
                jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75983%jm_contains_1(jtemp9%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'getTransactionResultInterface')
                end if
                end associate
                jresult => TransactionResultInterface_jcast(j_transactionResult)
                return
            else
                jresult => null()
                return
            end if
  end function

  recursive function TransactionResultEntity_jm_createTableStatement_0(this) result(jresult)
    class(TransactionResultEntity), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: j_paymentTransactionKeysFactory
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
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
    class(EntryData), pointer :: jtemp59
    class(EntryData), pointer :: jtemp60
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_paymentTransactionKeysFactory => PaymentTransactionKeysFactory_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp16 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp15 => jtemp16%jm_append_1(this%f_tableName)
        jtemp14 => jtemp15%jm_append_1(this%f_sqlStrings%f_START)
        jtemp13 => jtemp14%jm_append_1(OrderData_jstatic_ID())
        jtemp12 => jtemp13%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => jtemp12%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => jtemp11%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp19 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_RESULT))
        jtemp18 => jtemp19%jm_append_1(this%f_sqlTypeStrings%f_MAX_INT_NOT_NULL)
        jtemp17 => jtemp18%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_PNREF))
        jdiscardRef => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_TWELVE_CHAR_COLUMN_NOT_NULL)
        jtemp24 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_RESPMSG))
        jtemp23 => jtemp24%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp22 => jtemp23%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_AUTHCODE))
        jtemp21 => jtemp22%jm_append_1(this%f_sqlTypeStrings%f_SIX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => jtemp21%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_AVSADDR))
        jdiscardRef => jtemp20%jm_append_1(this%f_sqlTypeStrings%f_ONE_CHAR_COLUMN_NOT_NULL)
        jtemp29 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_AVSZIP))
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_ONE_CHAR_COLUMN_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ORIGRESULT))
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp25 => jtemp26%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_STATUS))
        jdiscardRef => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp30 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_FRAUDCODE))
        jdiscardRef => jtemp30%jm_append_1(this%f_sqlTypeStrings%f_TWO_INT_NOT_NULL)
        jtemp31 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_FRAUDMSG))
        jdiscardRef => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_INT_NOT_NULL)
        jtemp32 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ERRCODE))
        jdiscardRef => jtemp32%jm_append_1(this%f_sqlTypeStrings%f_MAX_INT_NOT_NULL)
        jtemp33 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SCORE))
        jdiscardRef => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_THREE_INT_NOT_NULL)
        jtemp37 => j_stringBuffer%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_REASON1))
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp35 => jtemp36%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_REASON2))
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jdiscardRef => jtemp34%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_REASON3))
        jtemp58 => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp57 => jtemp58%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION1))
        jtemp56 => jtemp57%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp55 => jtemp56%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION2))
        jtemp54 => jtemp55%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp53 => jtemp54%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION3))
        jtemp52 => jtemp53%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp51 => jtemp52%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION4))
        jtemp50 => jtemp51%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp49 => jtemp50%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION5))
        jtemp48 => jtemp49%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp47 => jtemp48%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION6))
        jtemp46 => jtemp47%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp59 => EntryData_jm_getInstance_0()
        jtemp45 => jtemp46%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXCEPTION7))
        jtemp44 => jtemp45%jm_append_1(this%f_sqlTypeStrings%f_FOUR_INT_NOT_NULL)
        jtemp60 => EntryData_jm_getInstance_0()
        jtemp43 => jtemp44%jm_append_1(jtemp59%f_LASTMODIFIED)
        jtemp42 => jtemp43%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp41 => jtemp42%jm_append_1(jtemp60%f_TIMECREATED)
        jtemp40 => jtemp41%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp39 => jtemp40%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp38 => jtemp39%jm_append_1(OrderData_jstatic_ID())
        jdiscardRef => jtemp38%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransactionResultEntity_jm_createTable_0(this) result(jresult)
    class(TransactionResultEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function TransactionResultEntity_jm_dropTable_0(this) result(jresult)
    class(TransactionResultEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module TransactionResultEntity_m

function TransactionResultEntity_jnew_0_jext() result(this)
  use TransactionResultEntity_m, only: JObject, TransactionResultEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransactionResultEntity_jnew_0()
end function

