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
! package org.allbinary.business.installer
module InitDbCrypted_m
  use JR_m
  use InitInfoEntity_m
  use DatabaseConnectionInfoInterface_m
  use DbConnectionInfo_m
  use HistoryDbInitInfo_m
  use InventoryDbInitInfo_m
  use LogDbInitInfo_m
  use StaticPagesDbInitInfo_m
  use UserDbInitInfo_m
  use StoreFrontsEntityFactory_m
  use LogTableEntityFactory_m
  use StaticPagesEntityFactory_m
  use TransformInfoEntityBuilder_m
  use UserEntityFactory_m
  use BillingAddressesEntityFactory_m
  use ShippingAddressesEntityFactory_m
  use InventoryEntityFactory_m
  use OrderHistoryEntityFactory_m
  use OrderItemsEntityFactory_m
  use PaymentEntityFactory_m
  use PaymentGatewayEntityFactory_m
  use TransactionEntityFactory_m
  use TransactionResultEntityFactory_m
  use QuoteRequestEntityFactory_m
  use LogUtil_m
  use AbDatabaseManagement_m
  use AbDataOutputStream_m
  use DataOutputStreamFactory_m
  use AbFile_m
  use FileFactory_m
  use StringMaker_m
  use Boolean_m
  use UserEntity_m
  use StoreFrontsEntity_m
  use PaymentEntity_m
  use QuoteRequestEntity_m
  use OrderHistoryEntity_m
  use OrderItemsEntity_m
  use TransactionEntity_m
  use TransactionResultEntity_m
  use PaymentGatewayEntity_m
  use InventoryEntity_m
  use LogTableEntity_m
  use StaticPagesEntity_m
  use TransformInfoEntity_m
  implicit none

  type, extends(AbDatabaseManagement) :: InitDbCrypted
    class(UserDbInitInfo), pointer :: f_userDbInitInfo => null()
    class(InventoryDbInitInfo), pointer :: f_inventoryDbInitInfo => null()
    class(HistoryDbInitInfo), pointer :: f_historyDbInitInfo => null()
    class(StaticPagesDbInitInfo), pointer :: f_staticpagesDbInitInfo => null()
    class(LogDbInitInfo), pointer :: f_logDbInitInfo => null()
    character(len=:), allocatable :: f_SQL_FILE
  contains
    procedure :: jm_addUsers_0 => InitDbCrypted_jm_addUsers_0
    procedure :: jm_addDatabases_0 => InitDbCrypted_jm_addDatabases_0
    procedure :: jm_addTables_0 => InitDbCrypted_jm_addTables_0
  end type


contains

  function InitDbCrypted_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitDbCrypted), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitDbCrypted)
      jresult => object
    end select
  end function

  recursive function InitDbCrypted_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DatabaseConnectionInfoInterface), target, optional :: j_databaseConnectionInfoInterface
    class(InitDbCrypted), pointer :: this
    allocate(this)
    this%jclass = 'InitDbCrypted'
    this%f_SQL_FILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    this%f_SQL_FILE = 'initWeblisket.sql'
        continue ! super()
  end function

  recursive function InitDbCrypted_jm_addUsers_0(this) result(jresult)
    class(InitDbCrypted), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_CUSTOMERDB
    character(len=:), allocatable :: j_CUSTOMERDBUSER
    character(len=:), allocatable :: j_CUSTOMERDBPASSWORD
    character(len=:), allocatable :: j_INVENTORYDB
    character(len=:), allocatable :: j_INVENTORYDBUSER
    character(len=:), allocatable :: j_INVENTORYDBPASSWORD
    character(len=:), allocatable :: j_HISTORYDB
    character(len=:), allocatable :: j_HISTORYDBUSER
    character(len=:), allocatable :: j_HISTORYDBPASSWORD
    character(len=:), allocatable :: j_STATICPAGESDB
    character(len=:), allocatable :: j_STATICPAGESDBUSER
    character(len=:), allocatable :: j_STATICPAGESDBPASSWORD
    character(len=:), allocatable :: j_LOGDB
    character(len=:), allocatable :: j_LOGDBUSER
    character(len=:), allocatable :: j_LOGDBPASSWORD
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_METHOD_ADD_USERS)
            this%f_userDbInitInfo => UserDbInitInfo_jnew_0()
            this%f_inventoryDbInitInfo => InventoryDbInitInfo_jnew_0()
            this%f_historyDbInitInfo => HistoryDbInitInfo_jnew_0()
            this%f_staticpagesDbInitInfo => StaticPagesDbInitInfo_jnew_0()
            this%f_logDbInitInfo => LogDbInitInfo_jnew_0()
            j_CUSTOMERDB = this%f_userDbInitInfo%jm_getName_0()
            j_CUSTOMERDBUSER = this%f_userDbInitInfo%jm_getUserName_0()
            j_CUSTOMERDBPASSWORD = this%f_userDbInitInfo%jm_getPassword_0()
            if ((.not. this%jm_addDbUser_3(j_CUSTOMERDB, j_CUSTOMERDBUSER, j_CUSTOMERDBPASSWORD))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_USER // j_CUSTOMERDBUSER), this, this%f_METHOD_ADD_USERS)
                jresult = .false.
                return
            end if
            j_INVENTORYDB = this%f_inventoryDbInitInfo%jm_getName_0()
            j_INVENTORYDBUSER = this%f_inventoryDbInitInfo%jm_getUserName_0()
            j_INVENTORYDBPASSWORD = this%f_inventoryDbInitInfo%jm_getPassword_0()
            if ((.not. this%jm_addDbUser_3(j_INVENTORYDB, j_INVENTORYDBUSER, j_INVENTORYDBPASSWORD))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_USER // j_INVENTORYDBUSER), this, this%f_METHOD_ADD_USERS)
                jresult = .false.
                return
            end if
            j_HISTORYDB = this%f_historyDbInitInfo%jm_getName_0()
            j_HISTORYDBUSER = this%f_historyDbInitInfo%jm_getUserName_0()
            j_HISTORYDBPASSWORD = this%f_historyDbInitInfo%jm_getPassword_0()
            if ((.not. this%jm_addDbUser_3(j_HISTORYDB, j_HISTORYDBUSER, j_HISTORYDBPASSWORD))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_USER // j_HISTORYDBUSER), this, this%f_METHOD_ADD_USERS)
                jresult = .false.
                return
            end if
            j_STATICPAGESDB = this%f_staticpagesDbInitInfo%jm_getName_0()
            j_STATICPAGESDBUSER = this%f_staticpagesDbInitInfo%jm_getUserName_0()
            j_STATICPAGESDBPASSWORD = this%f_staticpagesDbInitInfo%jm_getPassword_0()
            if ((.not. this%jm_addDbUser_3(j_STATICPAGESDB, j_STATICPAGESDBUSER, j_STATICPAGESDBPASSWORD))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_USER // j_STATICPAGESDBUSER), this, this%f_METHOD_ADD_USERS)
                jresult = .false.
                return
            end if
            j_LOGDB = this%f_logDbInitInfo%jm_getName_0()
            j_LOGDBUSER = this%f_logDbInitInfo%jm_getUserName_0()
            j_LOGDBPASSWORD = this%f_logDbInitInfo%jm_getPassword_0()
            if ((.not. this%jm_addDbUser_3(j_LOGDB, j_LOGDBUSER, j_LOGDBPASSWORD))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_USER // j_LOGDBUSER), this, this%f_METHOD_ADD_USERS)
                jresult = .false.
                return
            end if
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_METHOD_ADD_USERS)
            jresult = .true.
            return
  end function

  recursive function InitDbCrypted_jm_addDatabases_0(this) result(jresult)
    class(InitDbCrypted), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_CUSTOMERDB
    character(len=:), allocatable :: j_INVENTORYDB
    character(len=:), allocatable :: j_HISTORYDB
    character(len=:), allocatable :: j_STATICPAGESDB
    character(len=:), allocatable :: j_LOGDB
    class(AbFile), pointer :: j_file
    class(AbDataOutputStream), pointer :: j_idOutData
    class(FileFactory), pointer :: jtemp1
    class(DataOutputStreamFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_METHOD_ADD_DATABASES)
            this%f_userDbInitInfo => UserDbInitInfo_jnew_0()
            this%f_inventoryDbInitInfo => InventoryDbInitInfo_jnew_0()
            this%f_historyDbInitInfo => HistoryDbInitInfo_jnew_0()
            this%f_staticpagesDbInitInfo => StaticPagesDbInitInfo_jnew_0()
            this%f_logDbInitInfo => LogDbInitInfo_jnew_0()
            j_CUSTOMERDB = this%f_userDbInitInfo%jm_getName_0()
            if ((.not. this%jm_addDb_1(j_CUSTOMERDB))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_DATABASE // j_CUSTOMERDB), this, this%f_METHOD_ADD_DATABASES)
                jresult = .false.
                return
            end if
            j_INVENTORYDB = this%f_inventoryDbInitInfo%jm_getName_0()
            if ((.not. this%jm_addDb_1(j_INVENTORYDB))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_DATABASE // j_INVENTORYDB), this, this%f_METHOD_ADD_DATABASES)
                jresult = .false.
                return
            end if
            j_HISTORYDB = this%f_historyDbInitInfo%jm_getName_0()
            if ((.not. this%jm_addDb_1(j_HISTORYDB))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_DATABASE // j_HISTORYDB), this, this%f_METHOD_ADD_DATABASES)
                jresult = .false.
                return
            end if
            j_STATICPAGESDB = this%f_staticpagesDbInitInfo%jm_getName_0()
            if ((.not. this%jm_addDb_1(j_STATICPAGESDB))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_DATABASE // j_STATICPAGESDB), this, this%f_METHOD_ADD_DATABASES)
                jresult = .false.
                return
            end if
            j_LOGDB = this%f_logDbInitInfo%jm_getName_0()
            if ((.not. this%jm_addDb_1(j_LOGDB))) then
                call this%f_logUtil%jm_putF_3((this%f_UNABLE_TO_CREATE_DATABASE // j_LOGDB), this, this%f_METHOD_ADD_DATABASES)
                jresult = .false.
                return
            end if
            jtemp1 => FileFactory_jm_getInstance_0()
            j_file => jtemp1%jm_getInstance_1(this%f_SQL_FILE)
            jdiscardBoolean = j_file%jm_createNewFile_0()
            jtemp2 => DataOutputStreamFactory_jm_getInstance_0()
            j_idOutData => jtemp2%jm_getInstanceForAbFile_1(j_file)
            call j_idOutData%jm_writeBytes_1(this%f_sqlCommandLog%jm_toString_0())
            jresult = .true.
            return
  end function

  recursive function InitDbCrypted_jm_addTables_0(this) result(jresult)
    class(InitDbCrypted), target :: this
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(UserEntity), pointer :: jtemp3
    class(StoreFrontsEntity), pointer :: jtemp4
    class(StoreFrontsEntityFactory), pointer :: jtemp5
    class(StreetAddressesEntity), pointer :: jtemp6
    class(BillingAddressesEntityFactory), pointer :: jtemp7
    class(StreetAddressesEntity), pointer :: jtemp8
    class(ShippingAddressesEntityFactory), pointer :: jtemp9
    class(PaymentEntity), pointer :: jtemp10
    class(PaymentEntityFactory), pointer :: jtemp11
    class(QuoteRequestEntity), pointer :: jtemp12
    class(QuoteRequestEntityFactory), pointer :: jtemp13
    class(OrderHistoryEntity), pointer :: jtemp14
    class(OrderItemsEntity), pointer :: jtemp15
    class(TransactionEntity), pointer :: jtemp16
    class(TransactionEntityFactory), pointer :: jtemp17
    class(TransactionResultEntity), pointer :: jtemp18
    class(TransactionResultEntityFactory), pointer :: jtemp19
    class(PaymentGatewayEntity), pointer :: jtemp20
    class(InventoryEntity), pointer :: jtemp21
    class(InventoryEntityFactory), pointer :: jtemp22
    class(InitInfoEntity), pointer :: jtemp23
    class(LogTableEntity), pointer :: jtemp24
    class(LogTableEntityFactory), pointer :: jtemp25
    class(StaticPagesEntity), pointer :: jtemp26
    class(StaticPagesEntityFactory), pointer :: jtemp27
    class(TransformInfoEntity), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_METHOD_ADD_TABLES)
            jtemp3 => UserEntityFactory_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%jm_createTable_0())
            jtemp5 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp4 => jtemp5%jm_getStoreFrontsEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%jm_createTable_0())
            jtemp7 => BillingAddressesEntityFactory_jm_getInstance_0()
            jtemp6 => jtemp7%jm_getInstance_1(this%f_stringUtil%f_EMPTY_STRING)
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%jm_createTable_0())
            jtemp9 => ShippingAddressesEntityFactory_jm_getInstance_0()
            jtemp8 => jtemp9%jm_getInstance_1(this%f_stringUtil%f_EMPTY_STRING)
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%jm_createTable_0())
            jtemp11 => PaymentEntityFactory_jm_getInstance_0()
            jtemp10 => jtemp11%jm_getPaymentEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp10%jm_createTable_0())
            jtemp13 => QuoteRequestEntityFactory_jm_getInstance_0()
            jtemp12 => jtemp13%jm_getQuoteRequestEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%jm_createTable_0())
            jtemp14 => OrderHistoryEntityFactory_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp14%jm_createTable_0())
            jtemp15 => OrderItemsEntityFactory_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp15%jm_createTable_0())
            jtemp17 => TransactionEntityFactory_jm_getInstance_0()
            jtemp16 => jtemp17%jm_getTransactionEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp16%jm_createTable_0())
            jtemp19 => TransactionResultEntityFactory_jm_getInstance_0()
            jtemp18 => jtemp19%jm_getTransactionResultEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp18%jm_createTable_0())
            jtemp20 => PaymentGatewayEntityFactory_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp20%jm_createTable_0())
            jtemp22 => InventoryEntityFactory_jm_getInstance_0()
            jtemp21 => jtemp22%jm_getInventoryEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp21%jm_createTable_0())
            jtemp23 => InitInfoEntity_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp23%jm_createTable_0())
            jtemp25 => LogTableEntityFactory_jm_getInstance_0()
            jtemp24 => jtemp25%jm_getLogTableEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp24%jm_createTable_0())
            jtemp27 => StaticPagesEntityFactory_jm_getInstance_0()
            jtemp26 => jtemp27%jm_getStaticPagesEntityInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp26%jm_createTable_0())
            jtemp28 => TransformInfoEntityBuilder_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp28%jm_createTable_0())
            call this%f_logUtil%jm_putF_3((this%f_ADD_TABLES_RESULTS_LABEL // j_stringBuffer%jm_toString_0()), this, this%f_METHOD_ADD_TABLES)
            jresult = .true.
            return
  end function
end module InitDbCrypted_m

