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
module LogHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use LogTableEntity_m
  use LogTableEntityFactory_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  implicit none

  type, extends(BasicTable) :: LogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_drop_0 => LogHelper_jm_drop_0
    procedure :: jm_create_0 => LogHelper_jm_create_0
    procedure :: jm_restore_0 => LogHelper_jm_restore_0
    procedure :: jm_backup_0 => LogHelper_jm_backup_0
  end type


contains

  function LogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogHelper)
      jresult => object
    end select
  end function

  recursive function LogHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(LogHelper), pointer :: this
    allocate(this)
    this%jclass = 'LogHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function LogHelper_jm_drop_0(this) result(jresult)
    class(LogHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(LogTableEntity), pointer :: jtemp1
    class(LogTableEntityFactory), pointer :: jtemp2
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
            jtemp2 => LogTableEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getLogTableEntityInstance_0()
            jresult = jtemp1%jm_dropTable_0()
            return
  end function

  recursive function LogHelper_jm_create_0(this) result(jresult)
    class(LogHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(LogTableEntity), pointer :: jtemp4
    class(LogTableEntityFactory), pointer :: jtemp5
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
            jtemp5 => LogTableEntityFactory_jm_getInstance_0()
            jtemp4 => jtemp5%jm_getLogTableEntityInstance_0()
            jresult = jtemp4%jm_createTable_0()
            return
  end function

  recursive function LogHelper_jm_restore_0(this) result(jresult)
    class(LogHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(LogTableEntity), pointer :: j_logTableEntity
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(LogTableEntityFactory), pointer :: jtemp7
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
            jtemp7 => LogTableEntityFactory_jm_getInstance_0()
            j_logTableEntity => jtemp7%jm_getLogTableEntityInstance_0()
            jtemp8 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp8%jm_restoreTable_2(j_logTableEntity, this%f_portion)
            associate (jstatic_N72572 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72572%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function LogHelper_jm_backup_0(this) result(jresult)
    class(LogHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp11
    class(LogTableEntityFactory), pointer :: jtemp12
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
            jtemp12 => LogTableEntityFactory_jm_getInstance_0()
            jtemp11 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp11%jm_backupTable_1(jtemp12%jm_getLogTableEntityInstance_0())
            associate (jstatic_N73047 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73047%jm_contains_1(jtemp13%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module LogHelper_m

