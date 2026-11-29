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
module BasicOptionItemsRequestHelper_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use BasicItemData_m
  use BasicOptionItemData_m
  use BasicOptionItemsEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use ModifyTable_m
  use Long_m
  use BasicOptionItemsEntity_m
  implicit none

  type, extends(ModifyTable) :: BasicOptionItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_optionOneTitle
    character(len=:), allocatable :: f_defaultOptionItem
    character(len=:), allocatable :: f_defaultOptionValue
    class(BasicArrayList), pointer :: f_optionItem => null()
    class(BasicArrayList), pointer :: f_optionValue => null()
    character(len=:), allocatable :: f_timeEntered
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_getFormData_0 => BasicOptionItemsRequestHelper_jm_getFormData_0
    procedure :: jm_getHashMap_0 => BasicOptionItemsRequestHelper_jm_getHashMap_0
    procedure :: jm_insert_0 => BasicOptionItemsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => BasicOptionItemsRequestHelper_jm_delete_0
    procedure :: jm_update_0 => BasicOptionItemsRequestHelper_jm_update_0
  end type


contains

  function BasicOptionItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function BasicOptionItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicOptionItemsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicOptionItemsRequestHelper'
    this%f_id = ''
    this%f_optionOneTitle = ''
    this%f_defaultOptionItem = ''
    this%f_defaultOptionValue = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine BasicOptionItemsRequestHelper_jm_getFormData_0(this)
    class(BasicOptionItemsRequestHelper), target :: this
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_optionItem => BasicArrayListD_jnew_0()
        this%f_optionValue => BasicArrayListD_jnew_0()
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
        this%f_optionOneTitle = this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_TITLE())
        this%f_defaultOptionItem = this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_DEFAULT_OPTION_ITEM())
        this%f_defaultOptionValue = this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_DEFAULT_OPTION_VALUE())
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_ONE_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_ONE_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_TWO_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_TWO_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_THREE_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_THREE_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_SIX_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_SIX_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_VALUE()))
        jdiscardBoolean = this%f_optionItem%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_NINE_ITEM()))
        jdiscardBoolean = this%f_optionValue%jm_add_1(this%f_request%jm_getParameter_1(BasicOptionItemData_jstatic_OPTION_ONE_NINE_VALUE()))
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_timeEntered = this%f_request%jm_getParameter_1(jtemp1%f_TIMECREATED)
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_lastModified = this%f_request%jm_getParameter_1(jtemp2%f_LASTMODIFIED)
  end subroutine

  recursive function BasicOptionItemsRequestHelper_jm_getHashMap_0(this) result(jresult)
    class(BasicOptionItemsRequestHelper), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp3
    integer(8) :: jtemp4
    class(EntryData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_values => jtemp3%jm_createHashMap_0()
        jdiscardRef => j_values%jm_put_2(this%f_basicItemData%f_ID, this%f_id)
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_ONE_ITEM(), this%f_optionItem%jm_get_1(0))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_ONE_VALUE(), this%f_optionValue%jm_get_1(0))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_TWO_ITEM(), this%f_optionItem%jm_get_1(1))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_TWO_VALUE(), this%f_optionValue%jm_get_1(1))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_THREE_ITEM(), this%f_optionItem%jm_get_1(2))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_THREE_VALUE(), this%f_optionValue%jm_get_1(2))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_ITEM(), this%f_optionItem%jm_get_1(3))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_VALUE(), this%f_optionValue%jm_get_1(3))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_ITEM(), this%f_optionItem%jm_get_1(4))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_VALUE(), this%f_optionValue%jm_get_1(4))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_SIX_ITEM(), this%f_optionItem%jm_get_1(5))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_SIX_VALUE(), this%f_optionValue%jm_get_1(5))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_ITEM(), this%f_optionItem%jm_get_1(6))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_VALUE(), this%f_optionValue%jm_get_1(6))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_ITEM(), this%f_optionItem%jm_get_1(7))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_VALUE(), this%f_optionValue%jm_get_1(7))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_NINE_ITEM(), this%f_optionItem%jm_get_1(8))
        jdiscardRef => j_values%jm_put_2(BasicOptionItemData_jstatic_OPTION_ONE_NINE_VALUE(), this%f_optionValue%jm_get_1(8))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp4 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp4%jm_toString_0()
        jtemp5 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp5%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function BasicOptionItemsRequestHelper_jm_insert_0(this) result(jresult)
    class(BasicOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(BasicArrayList), pointer :: j_values
    integer(4) :: j_size
    integer(4) :: j_index
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    integer(8) :: jtemp6
    class(BasicOptionItemsEntity), pointer :: jtemp7
    class(BasicOptionItemsEntityFactory), pointer :: jtemp8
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
            j_calendar => Calendar_jm_getInstance_0()
            jtemp6 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp6%jm_toString_0()
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_id))
            j_size = this%f_optionValue%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                jdiscardBoolean = j_values%jm_add_1(this%f_optionValue%jm_get_1(j_index))
                jdiscardBoolean = j_values%jm_add_1(this%f_optionItem%jm_get_1(j_index))
                j_index = j_index + 1
            end do
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jtemp8 => BasicOptionItemsEntityFactory_jm_getInstance_0()
            jtemp7 => jtemp8%jm_getBasicOptionItemsEntityInstance_0()
            call jtemp7%jm_insert_1(j_values)
            j_success = (('Successfully inserted ' // this%f_id) // ' into items table')
            associate (jstatic_N75565 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75565%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicOptionItemsRequestHelper_jm_delete_0(this) result(jresult)
    class(BasicOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BasicOptionItemsEntity), pointer :: jtemp11
    class(BasicOptionItemsEntityFactory), pointer :: jtemp12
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
            jtemp12 => BasicOptionItemsEntityFactory_jm_getInstance_0()
            jtemp11 => jtemp12%jm_getBasicOptionItemsEntityInstance_0()
            call jtemp11%jm_delete_1(this%f_id)
            j_success = 'Successfully deleted'
            associate (jstatic_N76023 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76023%jm_contains_1(jtemp13%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicOptionItemsRequestHelper_jm_update_0(this) result(jresult)
    class(BasicOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(BasicOptionItemsEntity), pointer :: jtemp15
    class(BasicOptionItemsEntityFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(CommonSeps), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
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
            jtemp16 => BasicOptionItemsEntityFactory_jm_getInstance_0()
            jtemp15 => jtemp16%jm_getBasicOptionItemsEntityInstance_0()
            call jtemp15%jm_update_1(j_values)
            associate (jstatic_N76491 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76491%jm_contains_1(jtemp17%f_SQLTAGS)) then
                jtemp22 => CommonSeps_jm_getInstance_0()
                jtemp21 => StringMaker_jnew_0()
                jtemp20 => jtemp21%jm_append_1(this%f_id)
                jtemp19 => jtemp20%jm_append_1(jtemp22%f_SPACE)
                jtemp18 => jtemp19%jm_append_1(j_success)
                call this%f_logUtil%jm_putF_3(jtemp18%jm_toString_0(), this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module BasicOptionItemsRequestHelper_m

