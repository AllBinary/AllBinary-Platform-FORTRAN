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
! package org.allbinary.data.tables.user.commerce.money.payment
module PaymentEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use Random_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use UserDbInitInfo_m
  use UserData_m
  use Payment_m
  use PaymentData_m
  use PaymentInterface_m
  use PaymentIdGenerator_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use SuperCrypt_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Long_m
  use PaymentEntityInterface_m
  use Integer_m
  use Long_m
  implicit none

  type, extends(AbSqlBean) :: PaymentEntity
  contains
    procedure :: jm_getLastId_1 => PaymentEntity_jm_getLastId_1
    procedure :: jm_setDefault_2 => PaymentEntity_jm_setDefault_2
    procedure :: jm_get_1 => PaymentEntity_jm_get_1
    procedure :: jm_getDefault_1 => PaymentEntity_jm_getDefault_1
    procedure :: jm_remove_2 => PaymentEntity_jm_remove_2
    procedure :: jm_add_2 => PaymentEntity_jm_add_2
    procedure :: jm_createTableStatement_0 => PaymentEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => PaymentEntity_jm_createTable_0
    procedure :: jm_drop_0 => PaymentEntity_jm_drop_0
    procedure :: jm_insert_1 => PaymentEntity_jm_insert_1
    procedure :: jm_dropTable_0 => PaymentEntity_jm_dropTable_0
  end type

  ! PaymentEntity used as a PaymentEntityInterface
  type, extends(PaymentEntityInterface) :: PaymentEntity_jas_PaymentEntityInterface
    class(PaymentEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_getLastId_1 => PaymentEntity_jas_PaymentEntityInterface_jm_getLastId_1
    procedure :: jm_setDefault_2 => PaymentEntity_jas_PaymentEntityInterface_jm_setDefault_2
    procedure :: jm_get_1 => PaymentEntity_jas_PaymentEntityInterface_jm_get_1
    procedure :: jm_getDefault_1 => PaymentEntity_jas_PaymentEntityInterface_jm_getDefault_1
    procedure :: jm_remove_2 => PaymentEntity_jas_PaymentEntityInterface_jm_remove_2
    procedure :: jm_add_2 => PaymentEntity_jas_PaymentEntityInterface_jm_add_2
    procedure :: jm_insert_1 => PaymentEntity_jas_PaymentEntityInterface_jm_insert_1
  end type


contains

  function PaymentEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentEntity)
      jresult => object
    class is (PaymentEntity_jas_PaymentEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function PaymentEntity_jas_PaymentEntityInterface_jnew(object) result(jresult)
    class(PaymentEntity), target :: object
    class(PaymentEntity_jas_PaymentEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PaymentEntity'
    jresult%jtarget => object
  end function

  recursive function PaymentEntity_jas_PaymentEntityInterface_jm_getLastId_1(this, j_userName) result(jresult)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getLastId_1(j_userName)
  end function

  recursive subroutine PaymentEntity_jas_PaymentEntityInterface_jm_setDefault_2(this, j_userName, j_index)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    call this%jtarget%jm_setDefault_2(j_userName, j_index)
  end subroutine

  recursive function PaymentEntity_jas_PaymentEntityInterface_jm_get_1(this, j_userName) result(jresult)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_get_1(j_userName)
  end function

  recursive function PaymentEntity_jas_PaymentEntityInterface_jm_getDefault_1(this, j_userName) result(jresult)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), pointer :: jresult
    jresult => this%jtarget%jm_getDefault_1(j_userName)
  end function

  recursive subroutine PaymentEntity_jas_PaymentEntityInterface_jm_remove_2(this, j_userName, j_index)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    call this%jtarget%jm_remove_2(j_userName, j_index)
  end subroutine

  recursive subroutine PaymentEntity_jas_PaymentEntityInterface_jm_add_2(this, j_userName, j_paymentInterface)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), target, optional :: j_paymentInterface
    call this%jtarget%jm_add_2(j_userName, j_paymentInterface)
  end subroutine

  recursive subroutine PaymentEntity_jas_PaymentEntityInterface_jm_insert_1(this, j_values)
    class(PaymentEntity_jas_PaymentEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function PaymentEntity_jnew_0() result(this)
    class(PaymentEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'payment'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive function PaymentEntity_jm_getLastId_1(this, j_userName) result(jresult)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_getLargestIntegerInColumnWhere_3(PaymentData_jstatic_ID(), UserData_jstatic_USERNAME(), j_userName)
        return
  end function

  recursive subroutine PaymentEntity_jm_setDefault_2(this, j_userName, j_index)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    class(HashMap), pointer :: j_updateKeyAndValue
    class(HashMap), pointer :: j_whereKeyAndValue
    class(PaymentInterface), pointer :: j_paymentInterface
    class(StdUtil), pointer :: jtemp1
    class(StdUtil), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(EntryData), pointer :: jtemp5
    class(EntryData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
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
            jtemp1 => StdUtil_jm_getInstance_0()
            j_updateKeyAndValue => jtemp1%jm_createHashMap_0()
            jtemp2 => StdUtil_jm_getInstance_0()
            j_whereKeyAndValue => jtemp2%jm_createHashMap_0()
            jdiscardRef => j_whereKeyAndValue%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
            j_paymentInterface => this%jm_getDefault_1(j_userName)
            if (associated(j_paymentInterface)) then
                jtemp3 => EntryData_jm_getInstance_0()
                jtemp4 => StringUtil_jm_getInstance_0()
                jdiscardRef => j_updateKeyAndValue%jm_put_2(jtemp3%f_DEFAULT, jtemp4%f_EMPTY_STRING)
                jdiscardRef => j_whereKeyAndValue%jm_put_2(PaymentData_jstatic_ID(), j_paymentInterface%jm_getId_0())
                call this%AbSqlBean%jm_updateWhere_2(j_whereKeyAndValue, j_updateKeyAndValue)
            end if
            jtemp5 => EntryData_jm_getInstance_0()
            jtemp6 => EntryData_jm_getInstance_0()
            jdiscardRef => j_updateKeyAndValue%jm_put_2(jtemp5%f_DEFAULT, jtemp6%f_DEFAULT)
            jdiscardRef => j_whereKeyAndValue%jm_put_2(PaymentData_jstatic_ID(), JR_toString(j_index))
            call this%AbSqlBean%jm_updateWhere_2(j_whereKeyAndValue, j_updateKeyAndValue)
            associate (jstatic_N76423 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76423%jm_contains_1(jtemp7%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'setDefault')
            end if
            end associate
  end subroutine

  recursive function PaymentEntity_jm_get_1(this, j_userName) result(jresult)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_paymentVector
    class(HashMap), pointer :: j_keyAndValue
    class(BasicArrayList), pointer :: j_paymentList
    integer(4) :: j_size
    class(HashMap), pointer :: j_paymentHashMap
    class(Payment), pointer :: j_payment
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp9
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
            j_paymentVector => BasicArrayListD_jnew_0()
            jtemp9 => StdUtil_jm_getInstance_0()
            j_keyAndValue => jtemp9%jm_createHashMap_0()
            jdiscardRef => j_keyAndValue%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
            j_paymentList => this%AbSqlBean%jm_getRows_1(j_keyAndValue)
            j_size = j_paymentList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_paymentHashMap => HashMap_jcast(j_paymentList%jm_get_1(j_index))
                j_payment => Payment_jnew_1(j_paymentHashMap)
                if (associated(j_payment)) then
                    jdiscardBoolean = j_paymentVector%jm_add_1(j_payment)
                end if
                j_index = j_index + 1
            end do
            jresult => j_paymentVector
            return
  end function

  recursive function PaymentEntity_jm_getDefault_1(this, j_userName) result(jresult)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), pointer :: jresult
    class(HashMap), pointer :: j_paymentHashMap
    class(HashMap), pointer :: j_updateKeyAndValue
    class(Payment), pointer :: j_payment
    class(StdUtil), pointer :: jtemp11
    class(StdUtil), pointer :: jtemp12
    class(EntryData), pointer :: jtemp13
    class(EntryData), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp11 => StdUtil_jm_getInstance_0()
            j_paymentHashMap => jtemp11%jm_createHashMap_0()
            jtemp12 => StdUtil_jm_getInstance_0()
            j_updateKeyAndValue => jtemp12%jm_createHashMap_0()
            jtemp13 => EntryData_jm_getInstance_0()
            jtemp14 => EntryData_jm_getInstance_0()
            jdiscardRef => j_updateKeyAndValue%jm_put_2(jtemp13%f_DEFAULT, jtemp14%f_DEFAULT)
            jdiscardRef => j_updateKeyAndValue%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
            j_paymentHashMap => this%AbSqlBean%jm_getRow_1(j_updateKeyAndValue)
            if (associated(j_paymentHashMap)) then
                j_payment => Payment_jnew_1(j_paymentHashMap)
                associate (jstatic_N77838 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77838%jm_contains_1(jtemp15%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'getDefault')
                end if
                end associate
                jresult => PaymentInterface_jcast(j_payment)
                return
            else
                jresult => null()
                return
            end if
  end function

  recursive subroutine PaymentEntity_jm_remove_2(this, j_userName, j_index)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    class(HashMap), pointer :: j_whereHashMap
    class(StdUtil), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp17 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp17%jm_createHashMap_0()
            jdiscardRef => j_whereHashMap%jm_put_2(UserData_jstatic_USERNAME(), j_userName)
            jdiscardRef => j_whereHashMap%jm_put_2(PaymentData_jstatic_ID(), JR_toString(j_index))
            call this%AbSqlBean%jm_deleteWhere_1(j_whereHashMap)
            associate (jstatic_N78391 => LogConfigTypes_jstatic_LOGGING())
            jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78391%jm_contains_1(jtemp18%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'remove')
            end if
            end associate
  end subroutine

  recursive subroutine PaymentEntity_jm_add_2(this, j_userName, j_paymentInterface)
    class(PaymentEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), target, optional :: j_paymentInterface
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_random
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(PaymentIdGenerator), pointer :: jtemp20
    class(StringUtil), pointer :: jtemp21
    class(Random), pointer :: jtemp22
    class(SuperCrypt), pointer :: jtemp23
    integer(4) :: jtemp24
    integer(8) :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_vector => BasicArrayListD_jnew_0()
            jtemp20 => PaymentIdGenerator_jnew_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp20%jm_getNext_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_userName))
            jtemp21 => StringUtil_jm_getInstance_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp21%f_EMPTY_STRING))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_paymentInterface%jm_getName_0()))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_paymentInterface%jm_getType_0()))
            jdiscardBoolean = j_vector%jm_add_1(j_paymentInterface%jm_getExpiration_0())
            jtemp22 => Random_jnew_0()
            j_random = jtemp22%jm_nextInt_1(SuperCrypt_jstatic_KEYMAX())
            jtemp23 => SuperCrypt_jnew_1(j_random)
            jdiscardBoolean = j_vector%jm_add_1(jtemp23%jm_encrypt_1(j_paymentInterface%jm_getNumber_0()))
            jtemp24 = j_random
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp24%jm_toString_0()))
            j_calendar => Calendar_jm_getInstance_0()
            jtemp25 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp25%jm_toString_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
            call this%AbSqlBean%jm_insert_1(j_vector)
            associate (jstatic_N79382 => LogConfigTypes_jstatic_LOGGING())
            jtemp26 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79382%jm_contains_1(jtemp26%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'add')
            end if
            end associate
  end subroutine

  recursive function PaymentEntity_jm_createTableStatement_0(this) result(jresult)
    class(PaymentEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(StringMaker), pointer :: j_stringBuffer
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_entryData => EntryData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp50 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp49 => jtemp50%jm_append_1(this%f_tableName)
        jtemp48 => jtemp49%jm_append_1(this%f_sqlStrings%f_START)
        jtemp47 => jtemp48%jm_append_1(PaymentData_jstatic_ID())
        jtemp46 => jtemp47%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        jtemp45 => jtemp46%jm_append_1(UserData_jstatic_USERNAME())
        jtemp44 => jtemp45%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp43 => jtemp44%jm_append_1(j_entryData%f_DEFAULT)
        jtemp42 => jtemp43%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp41 => jtemp42%jm_append_1(PaymentData_jstatic_NAME())
        jtemp40 => jtemp41%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp39 => jtemp40%jm_append_1(PaymentData_jstatic_TYPE())
        jtemp38 => jtemp39%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp37 => jtemp38%jm_append_1(PaymentData_jstatic_EXPIRATION())
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp35 => jtemp36%jm_append_1(PaymentData_jstatic_NUMBER())
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp33 => jtemp34%jm_append_1(j_entryData%f_ENCRYPTION)
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp31 => jtemp32%jm_append_1(j_entryData%f_TIMECREATED)
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp29 => jtemp30%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp28 => jtemp29%jm_append_1(PaymentData_jstatic_ID())
        jdiscardRef => jtemp28%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function PaymentEntity_jm_createTable_0(this) result(jresult)
    class(PaymentEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function PaymentEntity_jm_drop_0(this) result(jresult)
    class(PaymentEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine PaymentEntity_jm_insert_1(this, j_values)
    class(PaymentEntity), target :: this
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

  recursive function PaymentEntity_jm_dropTable_0(this) result(jresult)
    class(PaymentEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module PaymentEntity_m

function PaymentEntity_jnew_0_jext() result(this)
  use PaymentEntity_m, only: JObject, PaymentEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentEntity_jnew_0()
end function

