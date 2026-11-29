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
! package org.allbinary.business.user.commerce.inventory.item.download
module DownloadableItemView_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use Set_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use StringUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use DownloadableItem_m
  use DownloadItemData_m
  use Long_m
  implicit none

  type, extends(DomNodeInterface) :: DownloadableItemView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(DownloadableItem), pointer :: f_downloadableItem => null()
  contains
    procedure :: jm_toXmlNode_1 => DownloadableItemView_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => DownloadableItemView_jm_toXmlDoc_0
    procedure :: jm_view_0 => DownloadableItemView_jm_view_0
  end type


contains

  function DownloadableItemView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadableItemView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadableItemView)
      jresult => object
    end select
  end function

  recursive function DownloadableItemView_jnew_1(j_downloadableItem) result(this)
    class(DownloadableItem), target, optional :: j_downloadableItem
    class(DownloadableItemView), pointer :: this
    allocate(this)
    this%jclass = 'DownloadableItemView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_downloadableItem => j_downloadableItem
  end function

  recursive function DownloadableItemView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(DownloadableItemView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    integer(8) :: j_totalTime
    class(Calendar), pointer :: j_calendar
    integer(4) :: j_year
    integer(4) :: j_month
    integer(4) :: j_day
    integer(4) :: j_hour
    integer(4) :: j_minute
    integer(4) :: j_second
    integer(4) :: j_yearDelta
    integer(4) :: j_monthDelta
    integer(4) :: j_dayDelta
    integer(4) :: j_hourDelta
    integer(4) :: j_minuteDelta
    integer(4) :: j_secondDelta
    class(JObject), pointer :: j_keySet
    class(Node), pointer :: j_node
    class(StringUtil), pointer :: j_stringUtil
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp1
    integer(8) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70392 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70392%jm_contains_1(jtemp1%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toXmlNode')
        end if
        end associate
        j_hashMap => this%f_downloadableItem%jm_toHashMap_0()
        jtemp2 = this%f_downloadableItem%jm_getValidTime_0()
        j_totalTime = int(jtemp2, 8)
        j_calendar => Calendar_jm_getInstance_0()
        j_year = j_calendar%jm_get_1(Calendar_jstatic_YEAR())
        j_month = j_calendar%jm_get_1(Calendar_jstatic_MONTH())
        j_day = j_calendar%jm_get_1(Calendar_jstatic_DAY_OF_MONTH())
        j_hour = j_calendar%jm_get_1(Calendar_jstatic_HOUR())
        j_minute = j_calendar%jm_get_1(Calendar_jstatic_MINUTE())
        j_second = j_calendar%jm_get_1(Calendar_jstatic_SECOND())
        call j_calendar%jm_setTimeInMillis_1((j_calendar%jm_getTimeInMillis_0() + j_totalTime))
        j_yearDelta = j_calendar%jm_get_1(Calendar_jstatic_YEAR())
        j_monthDelta = j_calendar%jm_get_1(Calendar_jstatic_MONTH())
        j_dayDelta = j_calendar%jm_get_1(Calendar_jstatic_DAY_OF_MONTH())
        j_hourDelta = j_calendar%jm_get_1(Calendar_jstatic_HOUR())
        j_minuteDelta = j_calendar%jm_get_1(Calendar_jstatic_MINUTE())
        j_secondDelta = j_calendar%jm_get_1(Calendar_jstatic_SECOND())
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_YEARS(), JR_intString((j_yearDelta - j_year)))
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_MONTHS(), JR_intString((j_monthDelta - j_month)))
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_DAYS(), JR_intString((j_dayDelta - j_day)))
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_HOURS(), JR_intString((j_hourDelta - j_hour)))
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_MINUTES(), JR_intString((j_minuteDelta - j_minute)))
        jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_VALID_TIME_SECONDS(), JR_intString((j_secondDelta - j_second)))
        j_keySet => j_hashMap%jm_keySet_0()
        j_node => j_document%jm_createElement_1(DownloadItemData_jstatic_NAME())
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_nameArray = j_keySet%jm_toArray_0()
        j_size = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_name = JR_toString(j_nameArray((j_index) + 1)%v)
            j_value = JR_toString(j_hashMap%jm_get_1(j_name))
            j_value = j_stringUtil%jm_getNonNull_1(j_value)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function DownloadableItemView_jm_toXmlDoc_0(this) result(jresult)
    class(DownloadableItemView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DownloadableItemView_jm_view_0(this) result(jresult)
    class(DownloadableItemView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module DownloadableItemView_m

