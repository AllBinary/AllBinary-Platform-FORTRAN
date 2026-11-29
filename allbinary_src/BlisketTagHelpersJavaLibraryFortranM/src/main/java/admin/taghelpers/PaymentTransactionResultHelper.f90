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
module PaymentTransactionResultHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use TransactionResultEntity_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  implicit none

  type, extends(BasicTable) :: PaymentTransactionResultHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_drop_0 => PaymentTransactionResultHelper_jm_drop_0
    procedure :: jm_create_0 => PaymentTransactionResultHelper_jm_create_0
    procedure :: jm_restore_0 => PaymentTransactionResultHelper_jm_restore_0
    procedure :: jm_backup_0 => PaymentTransactionResultHelper_jm_backup_0
  end type


contains

  function PaymentTransactionResultHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionResultHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionResultHelper)
      jresult => object
    end select
  end function

  recursive function PaymentTransactionResultHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(PaymentTransactionResultHelper), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionResultHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function PaymentTransactionResultHelper_jm_drop_0(this) result(jresult)
    class(PaymentTransactionResultHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(TransactionResultEntity), pointer :: jtemp1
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
            jtemp1 => TransactionResultEntity_jnew_0()
            j_success = jtemp1%jm_dropTable_0()
            associate (jstatic_N71993 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71993%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PaymentTransactionResultHelper_jm_create_0(this) result(jresult)
    class(PaymentTransactionResultHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(TransactionResultEntity), pointer :: jtemp4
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
            jtemp4 => TransactionResultEntity_jnew_0()
            j_success = jtemp4%jm_createTable_0()
            associate (jstatic_N72422 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72422%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PaymentTransactionResultHelper_jm_restore_0(this) result(jresult)
    class(PaymentTransactionResultHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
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
            jtemp7 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp7%jm_restoreTable_2(TransactionResultEntity_jnew_0(), this%f_portion)
            associate (jstatic_N72896 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72896%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function PaymentTransactionResultHelper_jm_backup_0(this) result(jresult)
    class(PaymentTransactionResultHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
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
            jtemp10 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp10%jm_backupTable_1(TransactionResultEntity_jnew_0())
            associate (jstatic_N73359 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73359%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module PaymentTransactionResultHelper_m

