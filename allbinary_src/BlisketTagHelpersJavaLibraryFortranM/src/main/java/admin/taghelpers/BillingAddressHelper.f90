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
module BillingAddressHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use UserData_m
  use StreetAddress_m
  use BillingAddressesEntity_m
  use BillingAddressesEntityFactory_m
  use ShippingAddressesEntityFactory_m
  use WeblisketSession_m
  use WeblisketSessionData_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Table_m
  use StreetAddressesEntity_m
  implicit none

  type, extends(Table) :: BillingAddressHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_userName
    class(StreetAddress), pointer :: f_streetAddress => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_getAddressForm_0 => BillingAddressHelper_jm_getAddressForm_0
    procedure :: jm_drop_0 => BillingAddressHelper_jm_drop_0
    procedure :: jm_create_0 => BillingAddressHelper_jm_create_0
    procedure :: jm_restore_0 => BillingAddressHelper_jm_restore_0
    procedure :: jm_backup_0 => BillingAddressHelper_jm_backup_0
    procedure :: jm_insert_0 => BillingAddressHelper_jm_insert_0
    procedure :: jm_update_0 => BillingAddressHelper_jm_update_0
    procedure :: jm_setToShippingAddress_0 => BillingAddressHelper_jm_setToShippingAddress_0
    procedure :: jm_delete_0 => BillingAddressHelper_jm_delete_0
    procedure :: jm_set_0 => BillingAddressHelper_jm_set_0
  end type


contains

  function BillingAddressHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressHelper)
      jresult => object
    end select
  end function

  recursive function BillingAddressHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BillingAddressHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BillingAddressHelper'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_portion => Portion_jnew_1(j_hashMap)
        call this%jm_getAddressForm_0()
  end function

  recursive subroutine BillingAddressHelper_jm_getAddressForm_0(this)
    class(BillingAddressHelper), target :: this
        this%f_userName = this%f_request%jm_getParameter_1(UserData_jstatic_USERNAME())
        if (.false.) then
            this%f_userName = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
        end if
        this%f_streetAddress => StreetAddress_jnew_1(this%f_request)
  end subroutine

  recursive function BillingAddressHelper_jm_drop_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BillingAddressesEntity), pointer :: jtemp1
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
            jtemp1 => BillingAddressesEntity_jnew_1(this%f_stringUtil%f_EMPTY_STRING)
            j_success = jtemp1%jm_drop_0()
            associate (jstatic_N90673 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N90673%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BillingAddressHelper_jm_create_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BillingAddressesEntity), pointer :: jtemp4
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
            jtemp4 => BillingAddressesEntity_jnew_1(this%f_stringUtil%f_EMPTY_STRING)
            j_success = jtemp4%jm_createTable_0()
            associate (jstatic_N91124 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N91124%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BillingAddressHelper_jm_restore_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(BillingAddressesEntity), pointer :: j_billingAddressesEntity
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(StringUtil), pointer :: jtemp7
    class(AbSqlTableUtil), pointer :: jtemp8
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
            j_success = 'Restore Successful'
            jtemp7 => StringUtil_jm_getInstance_0()
            j_billingAddressesEntity => BillingAddressesEntity_jnew_1(jtemp7%f_EMPTY_STRING)
            jtemp8 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp8%jm_restoreTable_2(j_billingAddressesEntity, this%f_portion)
            associate (jstatic_N91667 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N91667%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function BillingAddressHelper_jm_backup_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp11
    class(StringUtil), pointer :: jtemp12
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
            j_success = 'Backup Successful'
            jtemp12 => StringUtil_jm_getInstance_0()
            jtemp11 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp11%jm_backupTable_1(BillingAddressesEntity_jnew_1(jtemp12%f_EMPTY_STRING))
            associate (jstatic_N92157 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N92157%jm_contains_1(jtemp13%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function BillingAddressHelper_jm_insert_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StreetAddressesEntity), pointer :: jtemp15
    class(BillingAddressesEntityFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Successfully Added Billing Address'
            jtemp16 => BillingAddressesEntityFactory_jm_getInstance_0()
            jtemp15 => jtemp16%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
            call jtemp15%jm_add_1(this%f_streetAddress)
            associate (jstatic_N92612 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N92612%jm_contains_1(jtemp17%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'add()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BillingAddressHelper_jm_update_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StreetAddressesEntity), pointer :: jtemp19
    class(BillingAddressesEntityFactory), pointer :: jtemp20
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
            j_success = 'Successfully Updated Billing Address'
            jtemp20 => BillingAddressesEntityFactory_jm_getInstance_0()
            jtemp19 => jtemp20%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
            call jtemp19%jm_update_1(this%f_streetAddress)
            associate (jstatic_N93067 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N93067%jm_contains_1(jtemp21%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successfull update of a user Billing Address table', this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BillingAddressHelper_jm_setToShippingAddress_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    class(ShippingAddressesEntityFactory), pointer :: j_shippingAddressesEntityFactory
    class(StreetAddress), pointer :: j_streetAddress
    character(len=:), allocatable :: j_error
    class(shippingAddressesEntityFactory), pointer :: jtemp23
    class(shippingAddressesEntityFactory), pointer :: jtemp24
    class(StringUtil), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_shippingAddressesEntityFactory => ShippingAddressesEntityFactory_jm_getInstance_0()
            jtemp23 => j_shippingAddressesEntityFactory%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
            j_streetAddress => jtemp23%jm_getDefault_0()
            if (associated(j_streetAddress)) then
                jtemp24 => j_shippingAddressesEntityFactory%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
                jdiscardBoolean = jtemp24%jm_add_1(j_streetAddress)
            else
                jresult = 'No Shipping Address'
                return
            end if
            jtemp25 => StringUtil_jm_getInstance_0()
            jresult = jtemp25%f_EMPTY_STRING
            return
  end function

  recursive function BillingAddressHelper_jm_delete_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StreetAddressesEntity), pointer :: jtemp27
    class(BillingAddressesEntityFactory), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Successfully Removed Billing Address'
            jtemp28 => BillingAddressesEntityFactory_jm_getInstance_0()
            jtemp27 => jtemp28%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
            call jtemp27%jm_remove_1(this%f_streetAddress%jm_getId_0())
            associate (jstatic_N94025 => LogConfigTypes_jstatic_LOGGING())
            jtemp29 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N94025%jm_contains_1(jtemp29%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BillingAddressHelper_jm_set_0(this) result(jresult)
    class(BillingAddressHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StreetAddressesEntity), pointer :: jtemp31
    class(BillingAddressesEntityFactory), pointer :: jtemp32
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Successfully Set Billing Address'
            jtemp32 => BillingAddressesEntityFactory_jm_getInstance_0()
            jtemp31 => jtemp32%jm_getInstance_1(this%f_weblisketSession%jm_getUserName_0())
            call jtemp31%jm_setDefault_1(this%f_streetAddress%jm_getId_0())
            associate (jstatic_N94488 => LogConfigTypes_jstatic_LOGGING())
            jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N94488%jm_contains_1(jtemp33%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'set()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module BillingAddressHelper_m

