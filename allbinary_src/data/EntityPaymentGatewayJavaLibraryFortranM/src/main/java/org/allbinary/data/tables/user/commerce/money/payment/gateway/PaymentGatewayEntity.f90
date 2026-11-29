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
! package org.allbinary.data.tables.user.commerce.money.payment.gateway
module PaymentGatewayEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use UserData_m
  use PaymentData_m
  use PaymentGatewayData_m
  use PaymentGatewayEncryptedMapping_m
  use PaymentGatewayInterface_m
  use PaymentGatewayInterfaceFactory_m
  use BasicPaymentType_m
  use BasicPaymentTypeUtil_m
  use PaymentGatewayIdGenerator_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use SuperCrypt_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use PaymentGatewayEntityInterface_m
  use Long_m
  implicit none

  type, extends(AbSqlBean) :: PaymentGatewayEntity
  contains
    procedure :: jm_add_1 => PaymentGatewayEntity_jm_add_1
    procedure :: jm_update_1 => PaymentGatewayEntity_jm_update_1
    procedure :: jm_getPaymentGatewayInterface_2 => PaymentGatewayEntity_jm_getPaymentGatewayInterface_2
    procedure :: jm_findPaymentTypeVectorByStore_1 => PaymentGatewayEntity_jm_findPaymentTypeVectorByStore_1
    procedure :: jm_remove_2 => PaymentGatewayEntity_jm_remove_2
    procedure :: jm_createTableStatement_0 => PaymentGatewayEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => PaymentGatewayEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => PaymentGatewayEntity_jm_dropTable_0
  end type

  ! PaymentGatewayEntity used as a PaymentGatewayEntityInterface
  type, extends(PaymentGatewayEntityInterface) :: PaymentGatewayEntity_jas_PaymentGatewayEntityInterface
    class(PaymentGatewayEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_add_1 => PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_jm_add_1
    procedure :: jm_update_1 => PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_73ea200f
    procedure :: jm_getPaymentGatewayInterface_2 => PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_3ed3ab8c
    procedure :: jm_findPaymentTypeVectorByStore_1 => PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_2886fee6
    procedure :: jm_remove_2 => PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_0683dd0b
  end type


contains

  function PaymentGatewayEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayEntity)
      jresult => object
    class is (PaymentGatewayEntity_jas_PaymentGatewayEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_jnew(object) result(jresult)
    class(PaymentGatewayEntity), target :: object
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PaymentGatewayEntity'
    jresult%jtarget => object
  end function

  recursive subroutine PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_jm_add_1(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    call this%jtarget%jm_add_1(j_paymentGatewayInterface)
  end subroutine

  recursive subroutine PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_73ea200f(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    call this%jtarget%jm_update_1(j_paymentGatewayInterface)
  end subroutine

  recursive function PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_3ed3ab8c(this, j_storeName, j_paymentType) result(jresult)
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    class(PaymentGatewayInterface), pointer :: jresult
    jresult => this%jtarget%jm_getPaymentGatewayInterface_2(j_storeName, j_paymentType)
  end function

  recursive function PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_2886fee6(this, j_storeName) result(jresult)
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_findPaymentTypeVectorByStore_1(j_storeName)
  end function

  recursive subroutine PaymentGatewayEntity_jas_PaymentGatewayEntityInterface_0683dd0b(this, j_storeName, j_paymentType)
    class(PaymentGatewayEntity_jas_PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    call this%jtarget%jm_remove_2(j_storeName, j_paymentType)
  end subroutine

  recursive function PaymentGatewayEntity_jnew_0() result(this)
    class(PaymentGatewayEntity), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'paymentgateways'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
        associate (jstatic_N76098 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76098%jm_contains_1(jtemp1%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine PaymentGatewayEntity_jm_add_1(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntity), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(BasicArrayList), pointer :: j_vector
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(PaymentGatewayIdGenerator), pointer :: jtemp3
    class(PaymentGatewayEncryptedMapping), pointer :: jtemp4
    integer(8) :: jtemp5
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
            associate (jstatic_N76261 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76261%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'add')
            end if
            end associate
            j_vector => BasicArrayListD_jnew_0()
            jtemp3 => PaymentGatewayIdGenerator_jnew_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp3%jm_getNext_0()))
            jtemp4 => PaymentGatewayEncryptedMapping_jnew_1(j_paymentGatewayInterface)
            jdiscardBoolean = j_vector%jm_addAllList_1(jtemp4%jm_toVector_0())
            j_calendar => Calendar_jm_getInstance_0()
            jtemp5 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp5%jm_toString_0()
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
            call this%AbSqlBean%jm_insert_1(j_vector)
            associate (jstatic_N76727 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76727%jm_contains_1(jtemp6%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, 'add')
            end if
            end associate
  end subroutine

  recursive subroutine PaymentGatewayEntity_jm_update_1(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntity), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(HashMap), pointer :: j_whereKeyValuePairs
    class(HashMap), pointer :: j_updateHashMap
    integer(8) :: jtemp8
    class(StdUtil), pointer :: jtemp9
    class(StoreFrontData), pointer :: jtemp10
    class(EntryData), pointer :: jtemp11
    class(PaymentGatewayEncryptedMapping), pointer :: jtemp12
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
            j_calendar => Calendar_jm_getInstance_0()
            jtemp8 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp8%jm_toString_0()
            call j_paymentGatewayInterface%jm_setLastModified_1(j_time)
            jtemp9 => StdUtil_jm_getInstance_0()
            j_whereKeyValuePairs => jtemp9%jm_createHashMap_0()
            jtemp10 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_whereKeyValuePairs%jm_put_2(JR_toString(jtemp10%f_NAME), j_paymentGatewayInterface%jm_getStoreName_0())
            associate (jstatic_N77344 => PaymentGatewayData_jstatic_NAME())
            jdiscardRef => j_whereKeyValuePairs%jm_put_2(JR_toString(jstatic_N77344), j_paymentGatewayInterface%jm_getName_0())
            end associate
            jtemp11 => EntryData_jm_getInstance_0()
            if (associated(j_whereKeyValuePairs%jm_get_1(jtemp11%f_TIMECREATED))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp12 => PaymentGatewayEncryptedMapping_jnew_1(j_paymentGatewayInterface)
            j_updateHashMap => jtemp12%jm_toHashMap_0()
            call this%AbSqlBean%jm_updateWhere_2(j_whereKeyValuePairs, j_updateHashMap)
            associate (jstatic_N77567 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77567%jm_contains_1(jtemp13%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'update')
            end if
            end associate
  end subroutine

  recursive function PaymentGatewayEntity_jm_getPaymentGatewayInterface_2(this, j_storeName, j_paymentType) result(jresult)
    class(PaymentGatewayEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    class(PaymentGatewayInterface), pointer :: jresult
    class(HashMap), pointer :: j_paymentGatewayHashMap
    class(HashMap), pointer :: j_whereKeyAndValue
    character(len=:), allocatable :: j_userName
    character(len=:), allocatable :: j_password
    character(len=:), allocatable :: j_special1
    character(len=:), allocatable :: j_special2
    character(len=:), allocatable :: j_special3
    character(len=:), allocatable :: j_special4
    character(len=:), allocatable :: j_special5
    character(len=:), allocatable :: j_special6
    character(len=:), allocatable :: j_special7
    character(len=:), allocatable :: j_special8
    character(len=:), allocatable :: j_special9
    class(SuperCrypt), pointer :: j_superCrypt
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    class(StdUtil), pointer :: jtemp15
    class(StdUtil), pointer :: jtemp16
    class(StoreFrontData), pointer :: jtemp17
    class(PaymentGatewayInterfaceFactory), pointer :: jtemp18
    class(PaymentGatewayInterfaceFactory), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp15 => StdUtil_jm_getInstance_0()
            j_paymentGatewayHashMap => jtemp15%jm_createHashMap_0()
            jtemp16 => StdUtil_jm_getInstance_0()
            j_whereKeyAndValue => jtemp16%jm_createHashMap_0()
            jtemp17 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_whereKeyAndValue%jm_put_2(JR_toString(jtemp17%f_NAME), j_storeName)
            associate (jstatic_N78072 => PaymentGatewayData_jstatic_NAME())
            jdiscardRef => j_whereKeyAndValue%jm_put_2(JR_toString(jstatic_N78072), j_paymentType%jm_getName_0())
            end associate
            j_paymentGatewayHashMap => this%AbSqlBean%jm_getRow_1(j_whereKeyAndValue)
            if (associated(j_paymentGatewayHashMap)) then
                associate (jstatic_N78251 => UserData_jstatic_USERNAME())
                j_userName = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78251)))
                end associate
                associate (jstatic_N78333 => UserData_jstatic_PASSWORD())
                j_password = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78333)))
                end associate
                associate (jstatic_N78415 => PaymentGatewayData_jstatic_SPECIAL1())
                j_special1 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78415)))
                end associate
                associate (jstatic_N78497 => PaymentGatewayData_jstatic_SPECIAL2())
                j_special2 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78497)))
                end associate
                associate (jstatic_N78579 => PaymentGatewayData_jstatic_SPECIAL3())
                j_special3 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78579)))
                end associate
                associate (jstatic_N78661 => PaymentGatewayData_jstatic_SPECIAL4())
                j_special4 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78661)))
                end associate
                associate (jstatic_N78743 => PaymentGatewayData_jstatic_SPECIAL5())
                j_special5 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78743)))
                end associate
                associate (jstatic_N78825 => PaymentGatewayData_jstatic_SPECIAL6())
                j_special6 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78825)))
                end associate
                associate (jstatic_N78907 => PaymentGatewayData_jstatic_SPECIAL7())
                j_special7 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78907)))
                end associate
                associate (jstatic_N78989 => PaymentGatewayData_jstatic_SPECIAL8())
                j_special8 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N78989)))
                end associate
                associate (jstatic_N79071 => PaymentGatewayData_jstatic_SPECIAL9())
                j_special9 = JR_toString(j_paymentGatewayHashMap%jm_get_1(JR_toString(jstatic_N79071)))
                end associate
                j_superCrypt => SuperCrypt_jnew_1(PaymentGatewayData_jstatic_CRYPTNUM())
                associate (jstatic_N79200 => UserData_jstatic_USERNAME())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79200), j_superCrypt%jm_decrypt_1(j_userName))
                end associate
                associate (jstatic_N79274 => UserData_jstatic_PASSWORD())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79274), j_superCrypt%jm_decrypt_1(j_password))
                end associate
                associate (jstatic_N79348 => PaymentGatewayData_jstatic_SPECIAL1())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79348), j_superCrypt%jm_decrypt_1(j_special1))
                end associate
                associate (jstatic_N79422 => PaymentGatewayData_jstatic_SPECIAL2())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79422), j_superCrypt%jm_decrypt_1(j_special2))
                end associate
                associate (jstatic_N79496 => PaymentGatewayData_jstatic_SPECIAL3())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79496), j_superCrypt%jm_decrypt_1(j_special3))
                end associate
                associate (jstatic_N79570 => PaymentGatewayData_jstatic_SPECIAL4())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79570), j_superCrypt%jm_decrypt_1(j_special4))
                end associate
                associate (jstatic_N79644 => PaymentGatewayData_jstatic_SPECIAL5())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79644), j_superCrypt%jm_decrypt_1(j_special5))
                end associate
                associate (jstatic_N79718 => PaymentGatewayData_jstatic_SPECIAL6())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79718), j_superCrypt%jm_decrypt_1(j_special6))
                end associate
                associate (jstatic_N79792 => PaymentGatewayData_jstatic_SPECIAL7())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79792), j_superCrypt%jm_decrypt_1(j_special7))
                end associate
                associate (jstatic_N79866 => PaymentGatewayData_jstatic_SPECIAL8())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79866), j_superCrypt%jm_decrypt_1(j_special8))
                end associate
                associate (jstatic_N79940 => PaymentGatewayData_jstatic_SPECIAL9())
                jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79940), j_superCrypt%jm_decrypt_1(j_special9))
                end associate
                jtemp19 => PaymentGatewayInterfaceFactory_jnew_0()
                j_paymentGatewayInterface => jtemp19%jm_getInstance_1(j_paymentGatewayHashMap)
                associate (jstatic_N80055 => LogConfigTypes_jstatic_LOGGING())
                jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N80055%jm_contains_1(jtemp20%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'getPaymentGatewayInterface()')
                end if
                end associate
                jresult => j_paymentGatewayInterface
                return
            else
                jtemp18 => PaymentGatewayInterfaceFactory_jnew_0()
                jresult => jtemp18%jm_getInstance_1(j_paymentType)
                return
            end if
  end function

  recursive function PaymentGatewayEntity_jm_findPaymentTypeVectorByStore_1(this, j_storeName) result(jresult)
    class(PaymentGatewayEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_paymentGatewayNameVector
    class(BasicArrayList), pointer :: j_paymentGatewayVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_paymentTypeString
    class(BasicPaymentType), pointer :: j_paymentType
    integer(4) :: j_i
    class(StoreFrontData), pointer :: jtemp22
    class(BasicPaymentTypeUtil), pointer :: jtemp23
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_paymentGatewayNameVector => BasicArrayListD_jnew_0()
            associate (jstatic_N80491 => PaymentGatewayData_jstatic_NAME())
            jtemp22 => StoreFrontData_jm_getInstance_0()
            j_paymentGatewayNameVector => this%AbSqlBean%jm_getColumnWhere_3(JR_toString(jstatic_N80491), JR_toString(jtemp22%f_NAME), j_storeName)
            end associate
            if (associated(j_paymentGatewayNameVector)) then
                j_paymentGatewayVector => BasicArrayListD_jnew_0()
                j_size = j_paymentGatewayNameVector%jm_size_0()
                j_i = 0
                do while ((j_i < j_size))
                    j_paymentTypeString = JR_toString(j_paymentGatewayNameVector%jm_get_1(j_i))
                    jtemp23 => BasicPaymentTypeUtil_jm_getInstance_0()
                    j_paymentType => jtemp23%jm_get_1(j_paymentTypeString)
                    jdiscardBoolean = j_paymentGatewayVector%jm_add_1(j_paymentType)
                    j_i = j_i + 1
                end do
                associate (jstatic_N80924 => LogConfigTypes_jstatic_LOGGING())
                jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N80924%jm_contains_1(jtemp24%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'findPaymentTypeVectorByStore()')
                end if
                end associate
                jresult => j_paymentGatewayVector
                return
            else
                jresult => BasicArrayListD_jnew_0()
                return
            end if
  end function

  recursive subroutine PaymentGatewayEntity_jm_remove_2(this, j_storeName, j_paymentType)
    class(PaymentGatewayEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    class(HashMap), pointer :: j_whereHashMap
    class(StdUtil), pointer :: jtemp26
    class(StoreFrontData), pointer :: jtemp27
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
        continue ! try
            jtemp26 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp26%jm_createHashMap_0()
            jtemp27 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_whereHashMap%jm_put_2(JR_toString(jtemp27%f_NAME), j_storeName)
            associate (jstatic_N81405 => PaymentGatewayData_jstatic_NAME())
            jdiscardRef => j_whereHashMap%jm_put_2(JR_toString(jstatic_N81405), j_paymentType%jm_getName_0())
            end associate
            call this%AbSqlBean%jm_deleteWhere_1(j_whereHashMap)
            associate (jstatic_N81477 => LogConfigTypes_jstatic_LOGGING())
            jtemp28 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81477%jm_contains_1(jtemp28%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'remove')
            end if
            end associate
  end subroutine

  recursive function PaymentGatewayEntity_jm_createTableStatement_0(this) result(jresult)
    class(PaymentGatewayEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(EntryData), pointer :: jtemp30
    class(StoreFrontData), pointer :: jtemp31
    class(EntryData), pointer :: jtemp32
    class(EntryData), pointer :: jtemp33
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        associate (jstatic_N81983 => PaymentGatewayData_jstatic_ID())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N81983))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        jtemp30 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp30%f_ENABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp31 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp31%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82250 => PaymentGatewayData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82250))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(PaymentData_jstatic_METHOD())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82420 => PaymentGatewayData_jstatic_MODE())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82420))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82509 => PaymentGatewayData_jstatic_TESTPROTOCOL())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82509))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82602 => PaymentGatewayData_jstatic_TESTSERVER())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82602))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82691 => PaymentGatewayData_jstatic_TESTPORT())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82691))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82780 => PaymentGatewayData_jstatic_TESTPATH())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82780))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82869 => PaymentGatewayData_jstatic_SERVERPROTOCOL())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82869))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N82958 => PaymentGatewayData_jstatic_SERVER())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N82958))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83047 => PaymentGatewayData_jstatic_SERVERPORT())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83047))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83136 => PaymentGatewayData_jstatic_SERVERPATH())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83136))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_PASSWORD())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83387 => PaymentGatewayData_jstatic_TIMEOUT())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83387))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83476 => PaymentGatewayData_jstatic_PROXYPROTOCOL())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83476))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83565 => PaymentGatewayData_jstatic_PROXYSERVER())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83565))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83654 => PaymentGatewayData_jstatic_PROXYPORT())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83654))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83743 => PaymentGatewayData_jstatic_PROXYPATH())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83743))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83832 => PaymentGatewayData_jstatic_PROXYUSERNAME())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83832))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N83921 => PaymentGatewayData_jstatic_PROXYPASSWORD())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N83921))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84010 => PaymentGatewayData_jstatic_PROXYTIMEOUT())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84010))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84099 => PaymentGatewayData_jstatic_SPECIAL1())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84099))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84188 => PaymentGatewayData_jstatic_SPECIAL2())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84188))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84277 => PaymentGatewayData_jstatic_SPECIAL3())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84277))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84366 => PaymentGatewayData_jstatic_SPECIAL4())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84366))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84455 => PaymentGatewayData_jstatic_SPECIAL5())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84455))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84544 => PaymentGatewayData_jstatic_SPECIAL6())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84544))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84633 => PaymentGatewayData_jstatic_SPECIAL7())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84633))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84722 => PaymentGatewayData_jstatic_SPECIAL8())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84722))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        associate (jstatic_N84811 => PaymentGatewayData_jstatic_SPECIAL9())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N84811))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp32 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp32%f_LASTMODIFIED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp33 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp33%f_TIMECREATED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        associate (jstatic_N85120 => PaymentGatewayData_jstatic_ID())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstatic_N85120))
        end associate
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function PaymentGatewayEntity_jm_createTable_0(this) result(jresult)
    class(PaymentGatewayEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function PaymentGatewayEntity_jm_dropTable_0(this) result(jresult)
    class(PaymentGatewayEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module PaymentGatewayEntity_m

function PaymentGatewayEntity_jnew_0_jext() result(this)
  use PaymentGatewayEntity_m, only: JObject, PaymentGatewayEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentGatewayEntity_jnew_0()
end function

