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
module TransactionEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use UserDbInitInfo_m
  use UserData_m
  use OrderData_m
  use PaymentTransactionInterface_m
  use PaymentTransactionKeysFactory_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use TransactionEntityInterface_m
  use Long_m
  implicit none

  type, extends(AbSqlBean) :: TransactionEntity
  contains
    procedure :: jm_remove_2 => TransactionEntity_jm_remove_2
    procedure :: jm_add_3 => TransactionEntity_jm_add_3
    procedure :: jm_createTableStatement_0 => TransactionEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => TransactionEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => TransactionEntity_jm_dropTable_0
  end type

  ! TransactionEntity used as a TransactionEntityInterface
  type, extends(TransactionEntityInterface) :: TransactionEntity_jas_TransactionEntityInterface
    class(TransactionEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_remove_2 => TransactionEntity_jas_TransactionEntityInterface_jm_remove_2
    procedure :: jm_add_3 => TransactionEntity_jas_TransactionEntityInterface_jm_add_3
  end type


contains

  function TransactionEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionEntity)
      jresult => object
    class is (TransactionEntity_jas_TransactionEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function TransactionEntity_jas_TransactionEntityInterface_jnew(object) result(jresult)
    class(TransactionEntity), target :: object
    class(TransactionEntity_jas_TransactionEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransactionEntity'
    jresult%jtarget => object
  end function

  recursive subroutine TransactionEntity_jas_TransactionEntityInterface_jm_remove_2(this, j_userName, j_orderNumber)
    class(TransactionEntity_jas_TransactionEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    call this%jtarget%jm_remove_2(j_userName, j_orderNumber)
  end subroutine

  recursive subroutine TransactionEntity_jas_TransactionEntityInterface_jm_add_3(this, j_userName, j_orderNumber, j_paymentTransactionInterface)
    class(TransactionEntity_jas_TransactionEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(PaymentTransactionInterface), target, optional :: j_paymentTransactionInterface
    call this%jtarget%jm_add_3(j_userName, j_orderNumber, j_paymentTransactionInterface)
  end subroutine

  recursive function TransactionEntity_jnew_0() result(this)
    class(TransactionEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransactionEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'vtrans'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine TransactionEntity_jm_remove_2(this, j_userName, j_orderNumber)
    class(TransactionEntity), target :: this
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
            associate (jstatic_N75250 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75250%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'remove')
            end if
            end associate
  end subroutine

  recursive subroutine TransactionEntity_jm_add_3(this, j_userName, j_orderNumber, j_paymentTransactionInterface)
    class(TransactionEntity), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(PaymentTransactionInterface), target, optional :: j_paymentTransactionInterface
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
            jdiscardBoolean = j_values%jm_addAllList_1(j_paymentTransactionInterface%jm_toVector_0())
            j_calendar => Calendar_jm_getInstance_0()
            jtemp4 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp4%jm_toString_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N75942 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75942%jm_contains_1(jtemp5%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'add')
            end if
            end associate
  end subroutine

  recursive function TransactionEntity_jm_createTableStatement_0(this) result(jresult)
    class(TransactionEntity), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentTransactionKeysFactory), pointer :: j_paymentTransactionKeysFactory
    class(StringMaker), pointer :: j_stringBuffer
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
    class(StringMaker), pointer :: jtemp59
    class(StringMaker), pointer :: jtemp60
    class(StringMaker), pointer :: jtemp61
    class(StringMaker), pointer :: jtemp62
    class(StringMaker), pointer :: jtemp63
    class(StringMaker), pointer :: jtemp64
    class(StringMaker), pointer :: jtemp65
    class(StringMaker), pointer :: jtemp66
    class(StringMaker), pointer :: jtemp67
    class(StringMaker), pointer :: jtemp68
    class(StringMaker), pointer :: jtemp69
    class(StringMaker), pointer :: jtemp70
    class(StringMaker), pointer :: jtemp71
    class(StringMaker), pointer :: jtemp72
    class(StringMaker), pointer :: jtemp73
    class(StringMaker), pointer :: jtemp74
    class(StringMaker), pointer :: jtemp75
    class(StringMaker), pointer :: jtemp76
    class(StringMaker), pointer :: jtemp77
    class(StringMaker), pointer :: jtemp78
    class(StringMaker), pointer :: jtemp79
    class(StringMaker), pointer :: jtemp80
    class(StringMaker), pointer :: jtemp81
    class(StringMaker), pointer :: jtemp82
    class(StringMaker), pointer :: jtemp83
    class(StringMaker), pointer :: jtemp84
    class(StringMaker), pointer :: jtemp85
    class(StringMaker), pointer :: jtemp86
    class(StringMaker), pointer :: jtemp87
    class(StringMaker), pointer :: jtemp88
    class(StringMaker), pointer :: jtemp89
    class(StringMaker), pointer :: jtemp90
    class(StringMaker), pointer :: jtemp91
    class(StringMaker), pointer :: jtemp92
    class(StringMaker), pointer :: jtemp93
    class(StringMaker), pointer :: jtemp94
    class(StringMaker), pointer :: jtemp95
    class(StringMaker), pointer :: jtemp96
    class(StringMaker), pointer :: jtemp97
    class(StringMaker), pointer :: jtemp98
    class(StringMaker), pointer :: jtemp99
    class(StringMaker), pointer :: jtemp100
    class(StringMaker), pointer :: jtemp101
    class(StringMaker), pointer :: jtemp102
    class(StringMaker), pointer :: jtemp103
    class(StringMaker), pointer :: jtemp104
    class(StringMaker), pointer :: jtemp105
    class(StringMaker), pointer :: jtemp106
    class(StringMaker), pointer :: jtemp107
    class(StringMaker), pointer :: jtemp108
    class(StringMaker), pointer :: jtemp109
    class(StringMaker), pointer :: jtemp110
    class(StringMaker), pointer :: jtemp111
    class(StringMaker), pointer :: jtemp112
    class(StringMaker), pointer :: jtemp113
    class(StringMaker), pointer :: jtemp114
    class(StringMaker), pointer :: jtemp115
    class(StringMaker), pointer :: jtemp116
    class(StringMaker), pointer :: jtemp117
    class(StringMaker), pointer :: jtemp118
    class(StringMaker), pointer :: jtemp119
    class(StringMaker), pointer :: jtemp120
    class(StringMaker), pointer :: jtemp121
    class(StringMaker), pointer :: jtemp122
    class(StringMaker), pointer :: jtemp123
    class(StringMaker), pointer :: jtemp124
    class(EntryData), pointer :: jtemp125
    class(EntryData), pointer :: jtemp126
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
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jtemp124 => j_stringBuffer%jm_append_1(OrderData_jstatic_ID())
        jtemp123 => jtemp124%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp122 => jtemp123%jm_append_1(UserData_jstatic_USERNAME())
        jtemp121 => jtemp122%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp120 => jtemp121%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_TRXTYPE))
        jtemp119 => jtemp120%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp118 => jtemp119%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_TENDER))
        jtemp117 => jtemp118%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp116 => jtemp117%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ACCT))
        jtemp115 => jtemp116%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp114 => jtemp115%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EXPDATE))
        jtemp113 => jtemp114%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp112 => jtemp113%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_AMT))
        jtemp111 => jtemp112%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp110 => jtemp111%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_AUTHCODE))
        jtemp109 => jtemp110%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp108 => jtemp109%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_MICR))
        jtemp107 => jtemp108%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp106 => jtemp107%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_CHECKNUM))
        jtemp105 => jtemp106%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp104 => jtemp105%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_NAME))
        jtemp103 => jtemp104%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp102 => jtemp103%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_STREET))
        jtemp101 => jtemp102%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp100 => jtemp101%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_CITY))
        jtemp99 => jtemp100%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp98 => jtemp99%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_STATE))
        jtemp97 => jtemp98%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp96 => jtemp97%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ZIP))
        jtemp95 => jtemp96%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp94 => jtemp95%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DL))
        jtemp93 => jtemp94%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp92 => jtemp93%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_EMAIL))
        jtemp91 => jtemp92%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp90 => jtemp91%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COMMENT1))
        jtemp89 => jtemp90%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp88 => jtemp89%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COMMENT2))
        jtemp87 => jtemp88%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp86 => jtemp87%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ORIGID))
        jtemp85 => jtemp86%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp84 => jtemp85%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_PONUM))
        jtemp83 => jtemp84%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp82 => jtemp83%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DESC))
        jtemp81 => jtemp82%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp80 => jtemp81%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DESC1TO4))
        jtemp79 => jtemp80%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp78 => jtemp79%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_INVNUM))
        jtemp77 => jtemp78%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp76 => jtemp77%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOZIP))
        jtemp75 => jtemp76%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp74 => jtemp75%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SWIPE))
        jtemp73 => jtemp74%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp72 => jtemp73%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_TAXAMT))
        jtemp71 => jtemp72%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp70 => jtemp71%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COMMCARD))
        jtemp69 => jtemp70%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp68 => jtemp69%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DUTYAMT))
        jtemp67 => jtemp68%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp66 => jtemp67%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_FREIGHTAMT))
        jtemp65 => jtemp66%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp64 => jtemp65%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ORDERDATE))
        jtemp63 => jtemp64%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp62 => jtemp63%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_TAXEXEMPT))
        jtemp61 => jtemp62%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp60 => jtemp61%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COUNTRYCODE))
        jtemp59 => jtemp60%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp58 => jtemp59%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_CUSTCODE))
        jtemp57 => jtemp58%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp56 => jtemp57%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_CVV2))
        jtemp55 => jtemp56%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp54 => jtemp55%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ABA))
        jtemp53 => jtemp54%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp52 => jtemp53%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_ACCTTYPE))
        jtemp51 => jtemp52%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp50 => jtemp51%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DISCOUNT))
        jtemp49 => jtemp50%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp48 => jtemp49%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_FIRSTNAME))
        jtemp47 => jtemp48%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp46 => jtemp47%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_LASTNAME))
        jtemp45 => jtemp46%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp44 => jtemp45%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPFROMZIP))
        jtemp43 => jtemp44%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp42 => jtemp43%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_PRENOTE))
        jtemp41 => jtemp42%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp40 => jtemp41%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_CHKTYPE))
        jtemp39 => jtemp40%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp38 => jtemp39%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_DOB))
        jtemp37 => jtemp38%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp36 => jtemp37%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_PHONENUM))
        jtemp35 => jtemp36%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp34 => jtemp35%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SS))
        jtemp33 => jtemp34%jm_append_1(' VARCHAR(30) NOT NULL,')
        jtemp32 => jtemp33%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COMPANYNAME))
        jtemp31 => jtemp32%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp30 => jtemp31%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_COUNTRY))
        jtemp29 => jtemp30%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp28 => jtemp29%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOCITY))
        jtemp27 => jtemp28%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp26 => jtemp27%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOFIRSTNAME))
        jtemp25 => jtemp26%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp24 => jtemp25%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOLASTNAME))
        jtemp23 => jtemp24%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp22 => jtemp23%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOSTATE))
        jtemp21 => jtemp22%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => jtemp21%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SHIPTOSTREET))
        jtemp19 => jtemp20%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp18 => jtemp19%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SPECIAL1))
        jtemp17 => jtemp18%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp16 => jtemp17%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SPECIAL2))
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp125 => EntryData_jm_getInstance_0()
        jtemp14 => jtemp15%jm_append_1(JR_toString(j_paymentTransactionKeysFactory%f_SPECIAL3))
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp126 => EntryData_jm_getInstance_0()
        jtemp12 => jtemp13%jm_append_1(jtemp125%f_LASTMODIFIED)
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp10 => jtemp11%jm_append_1(jtemp126%f_TIMECREATED)
        jtemp9 => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp8 => jtemp9%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp7 => jtemp8%jm_append_1(OrderData_jstatic_ID())
        jdiscardRef => jtemp7%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransactionEntity_jm_createTable_0(this) result(jresult)
    class(TransactionEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function TransactionEntity_jm_dropTable_0(this) result(jresult)
    class(TransactionEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module TransactionEntity_m

function TransactionEntity_jnew_0_jext() result(this)
  use TransactionEntity_m, only: JObject, TransactionEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransactionEntity_jnew_0()
end function

