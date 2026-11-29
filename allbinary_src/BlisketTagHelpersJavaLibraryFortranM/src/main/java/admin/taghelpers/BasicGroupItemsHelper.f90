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
module BasicGroupItemsHelper_m
  use JR_m
  use HashMap_m
  use Portion_m
  use BasicGroupItemsEntity_m
  use BasicGroupItemsEntityFactory_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  implicit none

  type, extends(BasicTable) :: BasicGroupItemsHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_create_0 => BasicGroupItemsHelper_jm_create_0
    procedure :: jm_drop_0 => BasicGroupItemsHelper_jm_drop_0
    procedure :: jm_restore_0 => BasicGroupItemsHelper_jm_restore_0
    procedure :: jm_backup_0 => BasicGroupItemsHelper_jm_backup_0
  end type


contains

  function BasicGroupItemsHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsHelper)
      jresult => object
    end select
  end function

  recursive function BasicGroupItemsHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicGroupItemsHelper), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemsHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function BasicGroupItemsHelper_jm_create_0(this) result(jresult)
    class(BasicGroupItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BasicGroupItemsEntity), pointer :: jtemp1
    class(BasicGroupItemsEntityFactory), pointer :: jtemp2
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
            jtemp2 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getBasicGroupItemsEntityInstance_0()
            j_success = jtemp1%jm_createTable_0()
            associate (jstatic_N72116 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72116%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicGroupItemsHelper_jm_drop_0(this) result(jresult)
    class(BasicGroupItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BasicGroupItemsEntity), pointer :: jtemp5
    class(BasicGroupItemsEntityFactory), pointer :: jtemp6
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
            jtemp6 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getBasicGroupItemsEntityInstance_0()
            j_success = jtemp5%jm_dropTable_0()
            associate (jstatic_N72527 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72527%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicGroupItemsHelper_jm_restore_0(this) result(jresult)
    class(BasicGroupItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(BasicGroupItemsEntity), pointer :: j_basicGroupItemsEntity
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(BasicGroupItemsEntityFactory), pointer :: jtemp9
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
            jtemp9 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            j_basicGroupItemsEntity => jtemp9%jm_getBasicGroupItemsEntityInstance_0()
            jtemp10 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp10%jm_restoreTable_2(j_basicGroupItemsEntity, this%f_portion)
            associate (jstatic_N73085 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73085%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function BasicGroupItemsHelper_jm_backup_0(this) result(jresult)
    class(BasicGroupItemsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp13
    class(BasicGroupItemsEntityFactory), pointer :: jtemp14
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
            jtemp14 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp13 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp13%jm_backupTable_1(jtemp14%jm_getBasicGroupItemsEntityInstance_0())
            associate (jstatic_N73553 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73553%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module BasicGroupItemsHelper_m

