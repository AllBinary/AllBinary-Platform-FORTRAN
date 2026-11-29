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
! package admin.taghelpers
module PaymentGatewayHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use PaymentGatewayInterface_m
  use PaymentGatewayInterfaceFactory_m
  use BasicPaymentTypeUtil_m
  use PaymentGatewayEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  use PaymentGatewayEntity_m
  implicit none

  type, extends(BasicTable) :: PaymentGatewayHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(HttpServletRequest), pointer :: f_httpServletRequest => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_insert_0 => PaymentGatewayHelper_jm_insert_0
    procedure :: jm_update_0 => PaymentGatewayHelper_jm_update_0
    procedure :: jm_delete_0 => PaymentGatewayHelper_jm_delete_0
    procedure :: jm_drop_0 => PaymentGatewayHelper_jm_drop_0
    procedure :: jm_create_0 => PaymentGatewayHelper_jm_create_0
    procedure :: jm_restore_0 => PaymentGatewayHelper_jm_restore_0
    procedure :: jm_backup_0 => PaymentGatewayHelper_jm_backup_0
  end type


contains

  function PaymentGatewayHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayHelper)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(PaymentGatewayHelper), pointer :: this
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
    this%jclass = 'PaymentGatewayHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue ! try
            this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
            this%f_httpServletRequest => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
            this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function PaymentGatewayHelper_jm_insert_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PaymentGatewayInterfaceFactory), pointer :: jtemp2
    class(PaymentGatewayEntity), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => PaymentGatewayInterfaceFactory_jnew_0()
            j_paymentGatewayInterface => jtemp2%jm_getInstance_1(this%f_httpServletRequest)
            call j_paymentGatewayInterface%jm_setStoreName_1(this%f_weblisketSession%jm_getStoreName_0())
            jtemp3 => PaymentGatewayEntityFactory_jm_getInstance_0()
            call jtemp3%jm_add_1(j_paymentGatewayInterface)
            j_success = 'Successfully Added New Payment Gateway'
            associate (jstatic_N71916 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71916%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = (j_success // '<br/>')
            return
  end function

  recursive function PaymentGatewayHelper_jm_update_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PaymentGatewayInterfaceFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(HashMap), pointer :: jtemp8
    class(PaymentGatewayEntity), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp6 => PaymentGatewayInterfaceFactory_jnew_0()
            j_paymentGatewayInterface => jtemp6%jm_getInstance_1(this%f_httpServletRequest)
            call j_paymentGatewayInterface%jm_setStoreName_1(this%f_weblisketSession%jm_getStoreName_0())
            associate (jstatic_N72420 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72420%jm_contains_1(jtemp7%f_SQLTAGS)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Gateway Name: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_paymentGatewayInterface%jm_getName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' HashMap=')
                jtemp8 => j_paymentGatewayInterface%jm_toHashMap_1(.true.)
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%jm_toString_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'update()')
            end if
            end associate
            jtemp9 => PaymentGatewayEntityFactory_jm_getInstance_0()
            call jtemp9%jm_update_1(j_paymentGatewayInterface)
            j_success = 'Successfully Updated Payment Gateway information'
            associate (jstatic_N72787 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72787%jm_contains_1(jtemp10%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = (j_success // '<br/>')
            return
  end function

  recursive function PaymentGatewayHelper_jm_delete_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: j_gatewayName
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PaymentGatewayInterfaceFactory), pointer :: jtemp12
    class(PaymentGatewayEntity), pointer :: jtemp13
    class(BasicPaymentTypeUtil), pointer :: jtemp14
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
            jtemp12 => PaymentGatewayInterfaceFactory_jnew_0()
            j_paymentGatewayInterface => jtemp12%jm_getInstance_1(this%f_httpServletRequest)
            call j_paymentGatewayInterface%jm_setStoreName_1(this%f_weblisketSession%jm_getStoreName_0())
            j_storeName = j_paymentGatewayInterface%jm_getStoreName_0()
            j_gatewayName = j_paymentGatewayInterface%jm_getName_0()
            jtemp14 => BasicPaymentTypeUtil_jm_getInstance_0()
            jtemp13 => PaymentGatewayEntityFactory_jm_getInstance_0()
            call jtemp13%jm_remove_2(j_storeName, jtemp14%jm_get_1(j_gatewayName))
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Successfully Removed payment gateway where store name=')
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeName)
            jdiscardRef => j_stringBuffer%jm_append_1(' and gateway name=')
            jdiscardRef => j_stringBuffer%jm_append_1(j_gatewayName)
            j_success = j_stringBuffer%jm_toString_0()
            associate (jstatic_N73649 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73649%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = (j_success // '<br/>')
            return
  end function

  recursive function PaymentGatewayHelper_jm_drop_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PaymentGatewayEntity), pointer :: jtemp17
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
            jtemp17 => PaymentGatewayEntityFactory_jm_getInstance_0()
            j_success = jtemp17%jm_dropTable_0()
            associate (jstatic_N74101 => LogConfigTypes_jstatic_LOGGING())
            jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74101%jm_contains_1(jtemp18%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PaymentGatewayHelper_jm_create_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PaymentGatewayEntity), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp20 => PaymentGatewayEntityFactory_jm_getInstance_0()
            j_success = jtemp20%jm_createTable_0()
            associate (jstatic_N74534 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74534%jm_contains_1(jtemp21%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PaymentGatewayHelper_jm_restore_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp23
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
            j_success = 'Restore Successful'
            jtemp23 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp23%jm_restoreTable_2(PaymentGatewayEntityFactory_jm_getInstance_0(), this%f_portion)
            associate (jstatic_N75012 => LogConfigTypes_jstatic_LOGGING())
            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75012%jm_contains_1(jtemp24%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function PaymentGatewayHelper_jm_backup_0(this) result(jresult)
    class(PaymentGatewayHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Restore Successful'
            jtemp26 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp26%jm_backupTable_1(PaymentGatewayEntityFactory_jm_getInstance_0())
            associate (jstatic_N75479 => LogConfigTypes_jstatic_LOGGING())
            jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75479%jm_contains_1(jtemp27%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module PaymentGatewayHelper_m

