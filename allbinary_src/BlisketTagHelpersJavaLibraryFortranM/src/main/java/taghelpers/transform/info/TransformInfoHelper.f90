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
! package taghelpers.transform.info
module TransformInfoHelper_m
  use JR_m
  use HashMap_m
  use BasicTable_m
  use Portion_m
  use TransformInfoEntityBuilder_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoEntity_m
  implicit none

  type, extends(BasicTable) :: TransformInfoHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_drop_0 => TransformInfoHelper_jm_drop_0
    procedure :: jm_create_0 => TransformInfoHelper_jm_create_0
    procedure :: jm_restore_0 => TransformInfoHelper_jm_restore_0
    procedure :: jm_backup_0 => TransformInfoHelper_jm_backup_0
  end type


contains

  function TransformInfoHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHelper)
      jresult => object
    end select
  end function

  recursive function TransformInfoHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHelper), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function TransformInfoHelper_jm_drop_0(this) result(jresult)
    class(TransformInfoHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(TransformInfoEntity), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => TransformInfoEntityBuilder_jm_getInstance_0()
            jresult = jtemp1%jm_dropTable_0()
            return
  end function

  recursive function TransformInfoHelper_jm_create_0(this) result(jresult)
    class(TransformInfoHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(TransformInfoEntity), pointer :: jtemp3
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
            jtemp3 => TransformInfoEntityBuilder_jm_getInstance_0()
            jresult = jtemp3%jm_createTable_0()
            return
  end function

  recursive function TransformInfoHelper_jm_restore_0(this) result(jresult)
    class(TransformInfoHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp5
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
            j_success = 'Restore Successful'
            jtemp5 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp5%jm_restoreTable_2(TransformInfoEntityBuilder_jm_getInstance_0(), this%f_portion)
            associate (jstatic_N70599 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70599%jm_contains_1(jtemp6%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function TransformInfoHelper_jm_backup_0(this) result(jresult)
    class(TransformInfoHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_success = 'Backup Successful'
            jtemp8 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp8%jm_backupTable_1(TransformInfoEntityBuilder_jm_getInstance_0())
            associate (jstatic_N71066 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71066%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module TransformInfoHelper_m

