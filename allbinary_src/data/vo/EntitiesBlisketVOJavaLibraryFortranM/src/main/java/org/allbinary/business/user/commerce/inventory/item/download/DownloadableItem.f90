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
module DownloadableItem_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use BasicItemData_m
  use ProductIdGenerator_m
  use StdUtil_m
  use StringUtil_m
  use StringValidationUtil_m
  use TimeUtil_m
  use Long_m
  use DownloadItemData_m
  use Long_m
  implicit none

  type, extends(JObject) :: DownloadableItem
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_basicItemId
    character(len=:), allocatable :: f_enabled
    character(len=:), allocatable :: f_system
    character(len=:), allocatable :: f_platform
    character(len=:), allocatable :: f_specialName
    character(len=:), allocatable :: f_version
    character(len=:), allocatable :: f_changes
    character(len=:), allocatable :: f_licenseFile
    character(len=:), allocatable :: f_file
    integer(8) :: f_size = 0_8
    integer(8) :: f_validTime = 0_8
    character(len=:), allocatable :: f_retries
  contains
    procedure :: jm_toVector_0 => DownloadableItem_jm_toVector_0
    procedure :: jm_toHashMap_0 => DownloadableItem_jm_toHashMap_0
    procedure :: jm_getId_0 => DownloadableItem_jm_getId_0
    procedure :: jm_getSystem_0 => DownloadableItem_jm_getSystem_0
    procedure :: jm_getPlatform_0 => DownloadableItem_jm_getPlatform_0
    procedure :: jm_getSpecialName_0 => DownloadableItem_jm_getSpecialName_0
    procedure :: jm_getVersion_0 => DownloadableItem_jm_getVersion_0
    procedure :: jm_getChanges_0 => DownloadableItem_jm_getChanges_0
    procedure :: jm_getLicenseFile_0 => DownloadableItem_jm_getLicenseFile_0
    procedure :: jm_getFile_0 => DownloadableItem_jm_getFile_0
    procedure :: jm_getSize_0 => DownloadableItem_jm_getSize_0
    procedure :: jm_getValidTime_0 => DownloadableItem_jm_getValidTime_0
    procedure :: jm_getRetries_0 => DownloadableItem_jm_getRetries_0
  end type


contains

  function DownloadableItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadableItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadableItem)
      jresult => object
    end select
  end function

  recursive function DownloadableItem_jnew_1(j_id) result(this)
    character(len=*), intent(in) :: j_id
    class(DownloadableItem), pointer :: this
    character(len=:), allocatable :: j_EMPTY_STRING
    class(StringUtil), pointer :: jtemp1
    class(ProductIdGenerator), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    allocate(this)
    this%jclass = 'DownloadableItem'
    this%f_id = ''
    this%f_basicItemId = ''
    this%f_enabled = ''
    this%f_system = ''
    this%f_platform = ''
    this%f_specialName = ''
    this%f_version = ''
    this%f_changes = ''
    this%f_licenseFile = ''
    this%f_file = ''
    this%f_retries = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        jtemp1 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp1%f_EMPTY_STRING
        jtemp2 => ProductIdGenerator_jnew_0()
        this%f_id = jtemp2%jm_getNext_0()
        this%f_basicItemId = j_id
        jtemp3 => EntryData_jm_getInstance_0()
        this%f_enabled = jtemp3%f_YES
        this%f_system = 'Java'
        this%f_platform = 'Android'
        this%f_specialName = j_EMPTY_STRING
        this%f_version = j_EMPTY_STRING
        this%f_changes = j_EMPTY_STRING
        this%f_licenseFile = j_EMPTY_STRING
        this%f_file = j_EMPTY_STRING
        this%f_size = JR_intString(0)
        this%f_validTime = JR_intString(0)
        this%f_retries = j_EMPTY_STRING
  end function

  recursive function DownloadableItem_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(DownloadableItem), pointer :: this
    character(len=:), allocatable :: j_value
    character(len=:), allocatable :: j_validTime
    character(len=:), allocatable :: j_totalYears
    character(len=:), allocatable :: j_totalMonths
    character(len=:), allocatable :: j_totalDays
    character(len=:), allocatable :: j_totalHours
    character(len=:), allocatable :: j_totalMinutes
    character(len=:), allocatable :: j_totalSeconds
    integer(8) :: j_totalTime
    class(BasicItemData), pointer :: jtemp4
    class(EntryData), pointer :: jtemp5
    class(StringValidationUtil), pointer :: jtemp6
    class(StringValidationUtil), pointer :: jtemp7
    class(TimeUtil), pointer :: jtemp8
    allocate(this)
    this%jclass = 'DownloadableItem'
    this%f_id = ''
    this%f_basicItemId = ''
    this%f_enabled = ''
    this%f_system = ''
    this%f_platform = ''
    this%f_specialName = ''
    this%f_version = ''
    this%f_changes = ''
    this%f_licenseFile = ''
    this%f_file = ''
    this%f_retries = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_id = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_ID()))
        jtemp4 => BasicItemData_jm_getInstance_0()
        this%f_basicItemId = JR_toString(j_hashMap%jm_get_1(jtemp4%f_ID))
        jtemp5 => EntryData_jm_getInstance_0()
        this%f_enabled = JR_toString(j_hashMap%jm_get_1(jtemp5%f_ENABLE))
        this%f_system = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_SYSTEM()))
        this%f_platform = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_PLATFORM()))
        this%f_specialName = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_SPECIAL_NAME()))
        this%f_version = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VERSION()))
        this%f_changes = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_CHANGES()))
        this%f_licenseFile = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_LICENSE_FILE()))
        this%f_file = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_FILE()))
        j_value = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_SIZE()))
        jtemp6 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp6%jm_isEmpty_1(j_value))) then
            this%f_size = j_value
        else
            this%f_size = 0
        end if
        j_validTime = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME()))
        jtemp7 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp7%jm_isEmpty_1(j_validTime))) then
            this%f_validTime = j_validTime
        else
            j_totalYears = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_YEARS()))
            j_totalMonths = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_MONTHS()))
            j_totalDays = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_DAYS()))
            j_totalHours = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_HOURS()))
            j_totalMinutes = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_MINUTES()))
            j_totalSeconds = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_VALID_TIME_SECONDS()))
            jtemp8 => TimeUtil_jm_getInstance_0()
            j_totalTime = jtemp8%jm_getTotalTime_6(j_totalYears, j_totalMonths, j_totalDays, j_totalHours, j_totalMinutes, j_totalSeconds)
            this%f_validTime = j_totalTime
        end if
        this%f_retries = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_RETRIES()))
  end function

  recursive function DownloadableItem_jm_toVector_0(this) result(jresult)
    class(DownloadableItem), target :: this
    class(BasicArrayList), pointer :: jresult
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(BasicArrayList), pointer :: j_values
    integer(8) :: jtemp9
    integer(8) :: jtemp10
    integer(8) :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp9 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp9%jm_toString_0()
        j_values => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_values%jm_add_1(this%jm_getId_0())
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_basicItemId))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_enabled))
        jdiscardBoolean = j_values%jm_add_1(this%jm_getSpecialName_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getVersion_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getChanges_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getSystem_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getPlatform_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getLicenseFile_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getFile_0())
        jtemp10 = this%jm_getSize_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(JR_toString(jtemp10)))
        jtemp11 = this%jm_getValidTime_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(JR_toString(jtemp11)))
        jdiscardBoolean = j_values%jm_add_1(this%jm_getRetries_0())
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jresult => j_values
        return
  end function

  recursive function DownloadableItem_jm_toHashMap_0(this) result(jresult)
    class(DownloadableItem), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp12
    class(BasicItemData), pointer :: jtemp13
    class(EntryData), pointer :: jtemp14
    integer(8) :: jtemp15
    integer(8) :: jtemp16
    integer(8) :: jtemp17
    class(EntryData), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => StdUtil_jm_getInstance_0()
        j_values => jtemp12%jm_createHashMap_0()
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_ID(), this%jm_getId_0())
        jtemp13 => BasicItemData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp13%f_ID, this%f_basicItemId)
        jtemp14 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp14%f_ENABLE, this%f_enabled)
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_SYSTEM(), this%jm_getSystem_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_PLATFORM(), this%jm_getPlatform_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_SPECIAL_NAME(), this%jm_getSpecialName_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_VERSION(), this%jm_getVersion_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_CHANGES(), this%jm_getChanges_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_LICENSE_FILE(), this%jm_getLicenseFile_0())
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_FILE(), this%jm_getFile_0())
        jtemp15 = this%jm_getSize_0()
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_SIZE(), JR_toString(jtemp15))
        jtemp16 = this%jm_getValidTime_0()
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_VALID_TIME(), JR_toString(jtemp16))
        jdiscardRef => j_values%jm_put_2(DownloadItemData_jstatic_RETRIES(), this%jm_getRetries_0())
        j_calendar => Calendar_jm_getInstance_0()
        jtemp17 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp17%jm_toString_0()
        jtemp18 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp18%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive function DownloadableItem_jm_getId_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_id
        return
  end function

  recursive function DownloadableItem_jm_getSystem_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_system
        return
  end function

  recursive function DownloadableItem_jm_getPlatform_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_platform
        return
  end function

  recursive function DownloadableItem_jm_getSpecialName_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_specialName
        return
  end function

  recursive function DownloadableItem_jm_getVersion_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_version
        return
  end function

  recursive function DownloadableItem_jm_getChanges_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_changes
        return
  end function

  recursive function DownloadableItem_jm_getLicenseFile_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_licenseFile
        return
  end function

  recursive function DownloadableItem_jm_getFile_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_file
        return
  end function

  recursive function DownloadableItem_jm_getSize_0(this) result(jresult)
    class(DownloadableItem), target :: this
    integer(8) :: jresult
        jresult = this%f_size
        return
  end function

  recursive function DownloadableItem_jm_getValidTime_0(this) result(jresult)
    class(DownloadableItem), target :: this
    integer(8) :: jresult
        jresult = this%f_validTime
        return
  end function

  recursive function DownloadableItem_jm_getRetries_0(this) result(jresult)
    class(DownloadableItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_retries
        return
  end function
end module DownloadableItem_m

