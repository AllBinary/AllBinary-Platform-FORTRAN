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
module PermissionItemsHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use PermissionItemsEntityFactory_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  use PermissionItemsEntity_m
  implicit none

  type, extends(BasicTable) :: PermissionItemsHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_create_0 => PermissionItemsHelper_jm_create_0
    procedure :: jm_drop_0 => PermissionItemsHelper_jm_drop_0
    procedure :: jm_restore_0 => PermissionItemsHelper_jm_restore_0
    procedure :: jm_backup_0 => PermissionItemsHelper_jm_backup_0
  end type


contains

  function PermissionItemsHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsHelper)
      jresult => object
    end select
  end function

  recursive function PermissionItemsHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(PermissionItemsHelper), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemsHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function PermissionItemsHelper_jm_create_0(this) result(jresult)
    class(PermissionItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PermissionItemsEntity), pointer :: jtemp1
    class(PermissionItemsEntityFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getPermissionItemsEntityInstance_0()
            j_success = jtemp1%jm_createTable_0()
            associate (jstatic_N69945 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69945%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PermissionItemsHelper_jm_drop_0(this) result(jresult)
    class(PermissionItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PermissionItemsEntity), pointer :: jtemp5
    class(PermissionItemsEntityFactory), pointer :: jtemp6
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
            jtemp6 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getPermissionItemsEntityInstance_0()
            j_success = jtemp5%jm_dropTable_0()
            associate (jstatic_N70356 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70356%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PermissionItemsHelper_jm_restore_0(this) result(jresult)
    class(PermissionItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp9
    class(PermissionItemsEntityFactory), pointer :: jtemp10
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
            jtemp10 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp9 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp9%jm_restoreTable_2(jtemp10%jm_getPermissionItemsEntityInstance_0(), this%f_portion)
            associate (jstatic_N70872 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70872%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function PermissionItemsHelper_jm_backup_0(this) result(jresult)
    class(PermissionItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp13
    class(PermissionItemsEntityFactory), pointer :: jtemp14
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
            j_success = 'Backup Successful'
            jtemp14 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp13 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp13%jm_backupTable_1(jtemp14%jm_getPermissionItemsEntityInstance_0())
            associate (jstatic_N71354 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71354%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module PermissionItemsHelper_m

