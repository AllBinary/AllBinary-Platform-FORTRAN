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
module InitHelper_m
  use JR_m
  use HashMap_m
  use InitInfoEntity_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  implicit none

  type, extends(BasicTable) :: InitHelper
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_drop_0 => InitHelper_jm_drop_0
    procedure :: jm_create_0 => InitHelper_jm_create_0
    procedure :: jm_view_0 => InitHelper_jm_view_0
    procedure :: jm_restore_0 => InitHelper_jm_restore_0
    procedure :: jm_backup_0 => InitHelper_jm_backup_0
  end type


contains

  function InitHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitHelper)
      jresult => object
    end select
  end function

  recursive function InitHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(InitHelper), pointer :: this
    allocate(this)
    this%jclass = 'InitHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function InitHelper_jm_drop_0(this) result(jresult)
    class(InitHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(InitInfoEntity), pointer :: jtemp1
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
            jtemp1 => InitInfoEntity_jnew_0()
            if (jtemp1%jm_dropTable_0()) then
                jresult = 'Table Dropped Successfully'
            return
            else
                jresult = 'Failed To Drop Table'
            return
            end if
  end function

  recursive function InitHelper_jm_create_0(this) result(jresult)
    class(InitHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(InitInfoEntity), pointer :: jtemp3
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
            jtemp3 => InitInfoEntity_jnew_0()
            jresult = jtemp3%jm_createTable_0()
            return
  end function

  recursive function InitHelper_jm_view_0(this) result(jresult)
    class(InitHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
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
            j_success = 'Fix Me'
            associate (jstatic_N71368 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71368%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'view()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function InitHelper_jm_restore_0(this) result(jresult)
    class(InitHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_success = 'Restore Successful'
            j_result = 'Fix Me'
            associate (jstatic_N71786 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71786%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function InitHelper_jm_backup_0(this) result(jresult)
    class(InitHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_result = 'Fix Me'
            associate (jstatic_N72200 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72200%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module InitHelper_m

