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
module DownloadItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: DownloadItemData
  end type

  character(len=:), allocatable, save :: DownloadItemData_jcell_NAME
  logical, save :: DownloadItemData_jset_NAME = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_ID
  logical, save :: DownloadItemData_jset_ID = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_SYSTEM
  logical, save :: DownloadItemData_jset_SYSTEM = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_PLATFORM
  logical, save :: DownloadItemData_jset_PLATFORM = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_SPECIAL_NAME
  logical, save :: DownloadItemData_jset_SPECIAL_NAME = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VERSION
  logical, save :: DownloadItemData_jset_VERSION = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_CHANGES
  logical, save :: DownloadItemData_jset_CHANGES = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_LICENSE_FILE
  logical, save :: DownloadItemData_jset_LICENSE_FILE = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_FILE
  logical, save :: DownloadItemData_jset_FILE = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_EXTRA_FILES
  logical, save :: DownloadItemData_jset_EXTRA_FILES = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_SIZE
  logical, save :: DownloadItemData_jset_SIZE = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME
  logical, save :: DownloadItemData_jset_VALID_TIME = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_YEARS
  logical, save :: DownloadItemData_jset_VALID_TIME_YEARS = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_MONTHS
  logical, save :: DownloadItemData_jset_VALID_TIME_MONTHS = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_DAYS
  logical, save :: DownloadItemData_jset_VALID_TIME_DAYS = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_HOURS
  logical, save :: DownloadItemData_jset_VALID_TIME_HOURS = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_MINUTES
  logical, save :: DownloadItemData_jset_VALID_TIME_MINUTES = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_VALID_TIME_SECONDS
  logical, save :: DownloadItemData_jset_VALID_TIME_SECONDS = .false.
  character(len=:), allocatable, save :: DownloadItemData_jcell_RETRIES
  logical, save :: DownloadItemData_jset_RETRIES = .false.

contains

  function DownloadItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemData)
      jresult => object
    end select
  end function

  function DownloadItemData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_NAME) then
      DownloadItemData_jset_NAME = .true.
      DownloadItemData_jcell_NAME = 'DOWNLOADITEM_NAME'
    end if
    jresult = DownloadItemData_jcell_NAME
  end function

  subroutine DownloadItemData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_NAME = .true.
    DownloadItemData_jcell_NAME = jvalue
  end subroutine

  function DownloadItemData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_ID) then
      DownloadItemData_jset_ID = .true.
      DownloadItemData_jcell_ID = 'DOWNLOADITEM_ID'
    end if
    jresult = DownloadItemData_jcell_ID
  end function

  subroutine DownloadItemData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_ID = .true.
    DownloadItemData_jcell_ID = jvalue
  end subroutine

  function DownloadItemData_jstatic_SYSTEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_SYSTEM) then
      DownloadItemData_jset_SYSTEM = .true.
      DownloadItemData_jcell_SYSTEM = 'DOWNLOADITEM_SYSTEM'
    end if
    jresult = DownloadItemData_jcell_SYSTEM
  end function

  subroutine DownloadItemData_jsetstatic_SYSTEM(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_SYSTEM = .true.
    DownloadItemData_jcell_SYSTEM = jvalue
  end subroutine

  function DownloadItemData_jstatic_PLATFORM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_PLATFORM) then
      DownloadItemData_jset_PLATFORM = .true.
      DownloadItemData_jcell_PLATFORM = 'DOWNLOADITEM_PLATFORM'
    end if
    jresult = DownloadItemData_jcell_PLATFORM
  end function

  subroutine DownloadItemData_jsetstatic_PLATFORM(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_PLATFORM = .true.
    DownloadItemData_jcell_PLATFORM = jvalue
  end subroutine

  function DownloadItemData_jstatic_SPECIAL_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_SPECIAL_NAME) then
      DownloadItemData_jset_SPECIAL_NAME = .true.
      DownloadItemData_jcell_SPECIAL_NAME = 'DOWNLOADITEM_SPECIAL_NAME'
    end if
    jresult = DownloadItemData_jcell_SPECIAL_NAME
  end function

  subroutine DownloadItemData_jsetstatic_SPECIAL_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_SPECIAL_NAME = .true.
    DownloadItemData_jcell_SPECIAL_NAME = jvalue
  end subroutine

  function DownloadItemData_jstatic_VERSION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VERSION) then
      DownloadItemData_jset_VERSION = .true.
      DownloadItemData_jcell_VERSION = 'DOWNLOADITEM_VERSION'
    end if
    jresult = DownloadItemData_jcell_VERSION
  end function

  subroutine DownloadItemData_jsetstatic_VERSION(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VERSION = .true.
    DownloadItemData_jcell_VERSION = jvalue
  end subroutine

  function DownloadItemData_jstatic_CHANGES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_CHANGES) then
      DownloadItemData_jset_CHANGES = .true.
      DownloadItemData_jcell_CHANGES = 'DOWNLOADITEM_CHANGES'
    end if
    jresult = DownloadItemData_jcell_CHANGES
  end function

  subroutine DownloadItemData_jsetstatic_CHANGES(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_CHANGES = .true.
    DownloadItemData_jcell_CHANGES = jvalue
  end subroutine

  function DownloadItemData_jstatic_LICENSE_FILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_LICENSE_FILE) then
      DownloadItemData_jset_LICENSE_FILE = .true.
      DownloadItemData_jcell_LICENSE_FILE = 'DOWNLOADITEM_LICENSE_FILE'
    end if
    jresult = DownloadItemData_jcell_LICENSE_FILE
  end function

  subroutine DownloadItemData_jsetstatic_LICENSE_FILE(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_LICENSE_FILE = .true.
    DownloadItemData_jcell_LICENSE_FILE = jvalue
  end subroutine

  function DownloadItemData_jstatic_FILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_FILE) then
      DownloadItemData_jset_FILE = .true.
      DownloadItemData_jcell_FILE = 'DOWNLOADITEM_FILE'
    end if
    jresult = DownloadItemData_jcell_FILE
  end function

  subroutine DownloadItemData_jsetstatic_FILE(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_FILE = .true.
    DownloadItemData_jcell_FILE = jvalue
  end subroutine

  function DownloadItemData_jstatic_EXTRA_FILES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_EXTRA_FILES) then
      DownloadItemData_jset_EXTRA_FILES = .true.
      DownloadItemData_jcell_EXTRA_FILES = 'DOWNLOADITEM_EXTRA_FILES'
    end if
    jresult = DownloadItemData_jcell_EXTRA_FILES
  end function

  subroutine DownloadItemData_jsetstatic_EXTRA_FILES(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_EXTRA_FILES = .true.
    DownloadItemData_jcell_EXTRA_FILES = jvalue
  end subroutine

  function DownloadItemData_jstatic_SIZE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_SIZE) then
      DownloadItemData_jset_SIZE = .true.
      DownloadItemData_jcell_SIZE = 'DOWNLOADITEM_SIZE'
    end if
    jresult = DownloadItemData_jcell_SIZE
  end function

  subroutine DownloadItemData_jsetstatic_SIZE(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_SIZE = .true.
    DownloadItemData_jcell_SIZE = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME) then
      DownloadItemData_jset_VALID_TIME = .true.
      DownloadItemData_jcell_VALID_TIME = 'DOWNLOADITEM_VALID_TIME'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME = .true.
    DownloadItemData_jcell_VALID_TIME = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_YEARS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_YEARS) then
      DownloadItemData_jset_VALID_TIME_YEARS = .true.
      DownloadItemData_jcell_VALID_TIME_YEARS = 'DOWNLOADITEM_VALID_TIME_YEAR'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_YEARS
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_YEARS(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_YEARS = .true.
    DownloadItemData_jcell_VALID_TIME_YEARS = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_MONTHS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_MONTHS) then
      DownloadItemData_jset_VALID_TIME_MONTHS = .true.
      DownloadItemData_jcell_VALID_TIME_MONTHS = 'DOWNLOADITEM_VALID_TIME_MONTH'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_MONTHS
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_MONTHS(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_MONTHS = .true.
    DownloadItemData_jcell_VALID_TIME_MONTHS = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_DAYS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_DAYS) then
      DownloadItemData_jset_VALID_TIME_DAYS = .true.
      DownloadItemData_jcell_VALID_TIME_DAYS = 'DOWNLOADITEM_VALID_TIME_DAY'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_DAYS
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_DAYS(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_DAYS = .true.
    DownloadItemData_jcell_VALID_TIME_DAYS = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_HOURS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_HOURS) then
      DownloadItemData_jset_VALID_TIME_HOURS = .true.
      DownloadItemData_jcell_VALID_TIME_HOURS = 'DOWNLOADITEM_VALID_TIME_HOUR'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_HOURS
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_HOURS(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_HOURS = .true.
    DownloadItemData_jcell_VALID_TIME_HOURS = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_MINUTES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_MINUTES) then
      DownloadItemData_jset_VALID_TIME_MINUTES = .true.
      DownloadItemData_jcell_VALID_TIME_MINUTES = 'DOWNLOADITEM_VALID_TIME_MINUTES'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_MINUTES
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_MINUTES(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_MINUTES = .true.
    DownloadItemData_jcell_VALID_TIME_MINUTES = jvalue
  end subroutine

  function DownloadItemData_jstatic_VALID_TIME_SECONDS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_VALID_TIME_SECONDS) then
      DownloadItemData_jset_VALID_TIME_SECONDS = .true.
      DownloadItemData_jcell_VALID_TIME_SECONDS = 'DOWNLOADITEM_VALID_TIME_SECONDS'
    end if
    jresult = DownloadItemData_jcell_VALID_TIME_SECONDS
  end function

  subroutine DownloadItemData_jsetstatic_VALID_TIME_SECONDS(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_VALID_TIME_SECONDS = .true.
    DownloadItemData_jcell_VALID_TIME_SECONDS = jvalue
  end subroutine

  function DownloadItemData_jstatic_RETRIES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DownloadItemData_jset_RETRIES) then
      DownloadItemData_jset_RETRIES = .true.
      DownloadItemData_jcell_RETRIES = 'DOWNLOADITEM_RETRIES'
    end if
    jresult = DownloadItemData_jcell_RETRIES
  end function

  subroutine DownloadItemData_jsetstatic_RETRIES(jvalue)
    character(len=*), intent(in) :: jvalue
    DownloadItemData_jset_RETRIES = .true.
    DownloadItemData_jcell_RETRIES = jvalue
  end subroutine

  function DownloadItemData_jnew_0() result(this)
    class(DownloadItemData), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemData'
  end function
end module DownloadItemData_m

