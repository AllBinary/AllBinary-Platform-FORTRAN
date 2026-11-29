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
module PermissionItemsRequestHelper_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use BasicItemData_m
  use PermissionItemData_m
  use PermissionItemsEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use ModifyTable_m
  use Long_m
  use PermissionItemsEntity_m
  implicit none

  type, extends(ModifyTable) :: PermissionItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_enabled
    character(len=:), allocatable :: f_number
    character(len=:), allocatable :: f_who
    character(len=:), allocatable :: f_what
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_remoteAddr
    character(len=:), allocatable :: f_startTime
    character(len=:), allocatable :: f_endTime
    character(len=:), allocatable :: f_price
    character(len=:), allocatable :: f_timeEntered
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_getFormData_0 => PermissionItemsRequestHelper_jm_getFormData_0
    procedure :: jm_getHashMap_0 => PermissionItemsRequestHelper_jm_getHashMap_0
    procedure :: jm_insert_0 => PermissionItemsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => PermissionItemsRequestHelper_jm_delete_0
    procedure :: jm_update_0 => PermissionItemsRequestHelper_jm_update_0
  end type


contains

  function PermissionItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function PermissionItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(PermissionItemsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PermissionItemsRequestHelper'
    this%f_id = ''
    this%f_enabled = ''
    this%f_number = ''
    this%f_who = ''
    this%f_what = ''
    this%f_type = ''
    this%f_remoteAddr = ''
    this%f_startTime = ''
    this%f_endTime = ''
    this%f_price = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine PermissionItemsRequestHelper_jm_getFormData_0(this)
    class(PermissionItemsRequestHelper), target :: this
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
        this%f_number = this%f_request%jm_getParameter_1(this%f_basicItemData%f_NUMBER)
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_enabled = this%f_request%jm_getParameter_1(jtemp1%f_ENABLE)
        this%f_who = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_WHO())
        this%f_what = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_WHAT())
        this%f_type = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_TYPE())
        this%f_remoteAddr = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_REMOTE_ADDR())
        this%f_startTime = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_START_TIME())
        this%f_endTime = this%f_request%jm_getParameter_1(PermissionItemData_jstatic_END_TIME())
        this%f_price = this%f_request%jm_getParameter_1(this%f_basicItemData%f_PRICE)
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_timeEntered = this%f_request%jm_getParameter_1(jtemp2%f_TIMECREATED)
        jtemp3 => EntryData_jm_getInstance_0()
        this%f_lastModified = this%f_request%jm_getParameter_1(jtemp3%f_LASTMODIFIED)
  end subroutine

  recursive function PermissionItemsRequestHelper_jm_getHashMap_0(this) result(jresult)
    class(PermissionItemsRequestHelper), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp4
    class(EntryData), pointer :: jtemp5
    integer(8) :: jtemp6
    class(EntryData), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StdUtil_jm_getInstance_0()
        j_values => jtemp4%jm_createHashMap_0()
        jdiscardRef => j_values%jm_put_2(this%f_basicItemData%f_ID, this%f_id)
        jdiscardRef => j_values%jm_put_2(this%f_basicItemData%f_NUMBER, this%f_number)
        jtemp5 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp5%f_ENABLE, this%f_enabled)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_WHO(), this%f_who)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_WHAT(), this%f_what)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_TYPE(), this%f_type)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_REMOTE_ADDR(), this%f_remoteAddr)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_START_TIME(), this%f_startTime)
        jdiscardRef => j_values%jm_put_2(PermissionItemData_jstatic_END_TIME(), this%f_endTime)
        jdiscardRef => j_values%jm_put_2(this%f_basicItemData%f_PRICE, this%f_price)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp6 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp6%jm_toString_0()
        jtemp7 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp7%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function PermissionItemsRequestHelper_jm_insert_0(this) result(jresult)
    class(PermissionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    integer(8) :: jtemp8
    class(PermissionItemsEntity), pointer :: jtemp9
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
            j_calendar => Calendar_jm_getInstance_0()
            jtemp8 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp8%jm_toString_0()
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_id))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_number))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_enabled))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_who))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_what))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_type))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_remoteAddr))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_startTime))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_endTime))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_price))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jtemp10 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp9 => jtemp10%jm_getPermissionItemsEntityInstance_0()
            call jtemp9%jm_insert_1(j_values)
            j_success = (('Successfully inserted ' // this%f_id) // ' into items table')
            associate (jstatic_N74089 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74089%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PermissionItemsRequestHelper_jm_delete_0(this) result(jresult)
    class(PermissionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(PermissionItemsEntity), pointer :: jtemp13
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
            jtemp14 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp13 => jtemp14%jm_getPermissionItemsEntityInstance_0()
            call jtemp13%jm_delete_1(this%f_id)
            j_success = 'Successfully deleted'
            associate (jstatic_N74547 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74547%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function PermissionItemsRequestHelper_jm_update_0(this) result(jresult)
    class(PermissionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(PermissionItemsEntity), pointer :: jtemp17
    class(PermissionItemsEntityFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(CommonSeps), pointer :: jtemp24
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
            j_success = 'Update Pricing Successful'
            j_values => this%jm_getHashMap_0()
            jtemp18 => PermissionItemsEntityFactory_jm_getInstance_0()
            jtemp17 => jtemp18%jm_getPermissionItemsEntityInstance_0()
            call jtemp17%jm_update_1(j_values)
            associate (jstatic_N75015 => LogConfigTypes_jstatic_LOGGING())
            jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75015%jm_contains_1(jtemp19%f_SQLTAGS)) then
                jtemp24 => CommonSeps_jm_getInstance_0()
                jtemp23 => StringMaker_jnew_0()
                jtemp22 => jtemp23%jm_append_1(this%f_id)
                jtemp21 => jtemp22%jm_append_1(jtemp24%f_SPACE)
                jtemp20 => jtemp21%jm_append_1(j_success)
                call this%f_logUtil%jm_putF_3(jtemp20%jm_toString_0(), this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module PermissionItemsRequestHelper_m

