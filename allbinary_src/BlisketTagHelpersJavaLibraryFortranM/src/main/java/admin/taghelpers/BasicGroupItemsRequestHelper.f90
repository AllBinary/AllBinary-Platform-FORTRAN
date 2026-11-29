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
module BasicGroupItemsRequestHelper_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use BasicItemData_m
  use BasicGroupItemData_m
  use BasicGroupItemsEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use ModifyTable_m
  use Long_m
  use BasicGroupItemsEntity_m
  implicit none

  type, extends(ModifyTable) :: BasicGroupItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_itemOne
    character(len=:), allocatable :: f_itemTwo
    character(len=:), allocatable :: f_itemThree
    character(len=:), allocatable :: f_itemFour
    character(len=:), allocatable :: f_itemFive
    character(len=:), allocatable :: f_itemSix
    character(len=:), allocatable :: f_itemSeven
    character(len=:), allocatable :: f_itemEight
    character(len=:), allocatable :: f_itemNine
    character(len=:), allocatable :: f_itemTen
    character(len=:), allocatable :: f_timeEntered
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_getFormData_0 => BasicGroupItemsRequestHelper_jm_getFormData_0
    procedure :: jm_getHashMap_0 => BasicGroupItemsRequestHelper_jm_getHashMap_0
    procedure :: jm_insert_0 => BasicGroupItemsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => BasicGroupItemsRequestHelper_jm_delete_0
    procedure :: jm_update_0 => BasicGroupItemsRequestHelper_jm_update_0
  end type


contains

  function BasicGroupItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function BasicGroupItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicGroupItemsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicGroupItemsRequestHelper'
    this%f_id = ''
    this%f_itemOne = ''
    this%f_itemTwo = ''
    this%f_itemThree = ''
    this%f_itemFour = ''
    this%f_itemFive = ''
    this%f_itemSix = ''
    this%f_itemSeven = ''
    this%f_itemEight = ''
    this%f_itemNine = ''
    this%f_itemTen = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine BasicGroupItemsRequestHelper_jm_getFormData_0(this)
    class(BasicGroupItemsRequestHelper), target :: this
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
        this%f_itemOne = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_ONE())
        this%f_itemTwo = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_TWO())
        this%f_itemThree = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_THREE())
        this%f_itemFour = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_FOUR())
        this%f_itemFive = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_FIVE())
        this%f_itemSix = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_SIX())
        this%f_itemSeven = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_SEVEN())
        this%f_itemEight = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_EIGHT())
        this%f_itemNine = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_NINE())
        this%f_itemTen = this%f_request%jm_getParameter_1(BasicGroupItemData_jstatic_ITEM_TEN())
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_timeEntered = this%f_request%jm_getParameter_1(jtemp1%f_TIMECREATED)
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_lastModified = this%f_request%jm_getParameter_1(jtemp2%f_LASTMODIFIED)
  end subroutine

  recursive function BasicGroupItemsRequestHelper_jm_getHashMap_0(this) result(jresult)
    class(BasicGroupItemsRequestHelper), target :: this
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
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_ONE(), this%f_itemOne)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_TWO(), this%f_itemTwo)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_THREE(), this%f_itemThree)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_FOUR(), this%f_itemFour)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_FIVE(), this%f_itemFive)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_SIX(), this%f_itemSix)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_SEVEN(), this%f_itemSeven)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_EIGHT(), this%f_itemEight)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_NINE(), this%f_itemNine)
        jdiscardRef => j_values%jm_put_2(BasicGroupItemData_jstatic_ITEM_TEN(), this%f_itemTen)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp4 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp4%jm_toString_0()
        jtemp5 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp5%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function BasicGroupItemsRequestHelper_jm_insert_0(this) result(jresult)
    class(BasicGroupItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    integer(8) :: jtemp6
    class(BasicGroupItemsEntity), pointer :: jtemp7
    class(BasicGroupItemsEntityFactory), pointer :: jtemp8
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
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemOne))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemTwo))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemThree))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemFour))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemFive))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemSix))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemSeven))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemEight))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemNine))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemTen))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jtemp8 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp7 => jtemp8%jm_getBasicGroupItemsEntityInstance_0()
            call jtemp7%jm_insert_1(j_values)
            j_success = (('Successfully inserted ' // this%f_id) // ' into items table')
            associate (jstatic_N74267 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74267%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicGroupItemsRequestHelper_jm_delete_0(this) result(jresult)
    class(BasicGroupItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(BasicGroupItemsEntity), pointer :: jtemp11
    class(BasicGroupItemsEntityFactory), pointer :: jtemp12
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
            jtemp12 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp11 => jtemp12%jm_getBasicGroupItemsEntityInstance_0()
            call jtemp11%jm_delete_1(this%f_id)
            j_success = 'Successfully deleted'
            associate (jstatic_N74725 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74725%jm_contains_1(jtemp13%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function BasicGroupItemsRequestHelper_jm_update_0(this) result(jresult)
    class(BasicGroupItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(BasicGroupItemsEntity), pointer :: jtemp15
    class(BasicGroupItemsEntityFactory), pointer :: jtemp16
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
            jtemp16 => BasicGroupItemsEntityFactory_jm_getInstance_0()
            jtemp15 => jtemp16%jm_getBasicGroupItemsEntityInstance_0()
            call jtemp15%jm_update_1(j_values)
            associate (jstatic_N75193 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75193%jm_contains_1(jtemp17%f_SQLTAGS)) then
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
end module BasicGroupItemsRequestHelper_m

