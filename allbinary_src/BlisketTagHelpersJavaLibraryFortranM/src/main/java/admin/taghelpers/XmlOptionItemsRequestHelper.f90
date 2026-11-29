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
module XmlOptionItemsRequestHelper_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use BasicItemData_m
  use XmlOptionItemData_m
  use XmlOptionItemsEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use ModifyTable_m
  use Long_m
  use XmlOptionItemsEntity_m
  implicit none

  type, extends(ModifyTable) :: XmlOptionItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_xmlFileStatus
    character(len=:), allocatable :: f_optionXmlFile
    character(len=:), allocatable :: f_timeEntered
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_getFormData_0 => XmlOptionItemsRequestHelper_jm_getFormData_0
    procedure :: jm_getHashMap_0 => XmlOptionItemsRequestHelper_jm_getHashMap_0
    procedure :: jm_insert_0 => XmlOptionItemsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => XmlOptionItemsRequestHelper_jm_delete_0
    procedure :: jm_update_0 => XmlOptionItemsRequestHelper_jm_update_0
  end type


contains

  function XmlOptionItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function XmlOptionItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(XmlOptionItemsRequestHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlOptionItemsRequestHelper'
    this%f_id = ''
    this%f_xmlFileStatus = ''
    this%f_optionXmlFile = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive subroutine XmlOptionItemsRequestHelper_jm_getFormData_0(this)
    class(XmlOptionItemsRequestHelper), target :: this
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
        this%f_xmlFileStatus = this%f_request%jm_getParameter_1(XmlOptionItemData_jstatic_XML_FILE_STATUS())
        this%f_optionXmlFile = this%f_request%jm_getParameter_1(XmlOptionItemData_jstatic_OPTION_XML_FILE())
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_timeEntered = this%f_request%jm_getParameter_1(jtemp1%f_TIMECREATED)
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_lastModified = this%f_request%jm_getParameter_1(jtemp2%f_LASTMODIFIED)
  end subroutine

  recursive function XmlOptionItemsRequestHelper_jm_getHashMap_0(this) result(jresult)
    class(XmlOptionItemsRequestHelper), target :: this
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
        jdiscardRef => j_values%jm_put_2(XmlOptionItemData_jstatic_XML_FILE_STATUS(), this%f_xmlFileStatus)
        jdiscardRef => j_values%jm_put_2(XmlOptionItemData_jstatic_OPTION_XML_FILE(), this%f_optionXmlFile)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp4 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp4%jm_toString_0()
        jtemp5 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp5%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function XmlOptionItemsRequestHelper_jm_insert_0(this) result(jresult)
    class(XmlOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    integer(8) :: jtemp6
    class(XmlOptionItemsEntity), pointer :: jtemp7
    class(XmlOptionItemsEntityFactory), pointer :: jtemp8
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
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_xmlFileStatus))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_optionXmlFile))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            jtemp8 => XmlOptionItemsEntityFactory_jm_getInstance_0()
            jtemp7 => jtemp8%jm_getXmlOptionItemsEntityInstance_0()
            call jtemp7%jm_insert_1(j_values)
            j_success = (('Successfully inserted ' // this%f_id) // ' into items table')
            associate (jstatic_N72814 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72814%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function XmlOptionItemsRequestHelper_jm_delete_0(this) result(jresult)
    class(XmlOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(XmlOptionItemsEntity), pointer :: jtemp11
    class(XmlOptionItemsEntityFactory), pointer :: jtemp12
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
            jtemp12 => XmlOptionItemsEntityFactory_jm_getInstance_0()
            jtemp11 => jtemp12%jm_getXmlOptionItemsEntityInstance_0()
            call jtemp11%jm_delete_1(this%f_id)
            j_success = 'Successfully deleted'
            associate (jstatic_N73272 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73272%jm_contains_1(jtemp13%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function XmlOptionItemsRequestHelper_jm_update_0(this) result(jresult)
    class(XmlOptionItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(XmlOptionItemsEntity), pointer :: jtemp15
    class(XmlOptionItemsEntityFactory), pointer :: jtemp16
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
            j_success = 'Update Successful'
            j_values => this%jm_getHashMap_0()
            jtemp16 => XmlOptionItemsEntityFactory_jm_getInstance_0()
            jtemp15 => jtemp16%jm_getXmlOptionItemsEntityInstance_0()
            call jtemp15%jm_update_1(j_values)
            associate (jstatic_N73740 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73740%jm_contains_1(jtemp17%f_SQLTAGS)) then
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
end module XmlOptionItemsRequestHelper_m

