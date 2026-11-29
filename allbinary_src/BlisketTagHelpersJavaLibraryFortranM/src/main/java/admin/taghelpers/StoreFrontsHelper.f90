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
module StoreFrontsHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontData_m
  use Portion_m
  use StoreFrontsEntityFactory_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use StringUtil_m
  use HtmlSelect_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTable_m
  use StoreFrontsEntity_m
  implicit none

  type, extends(BasicTable) :: StoreFrontsHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(Portion), pointer :: f_portion => null()
    class(CommonPhoneStrings), pointer :: f_commonPhoneStrings => null()
  contains
    procedure :: jm_drop_0 => StoreFrontsHelper_jm_drop_0
    procedure :: jm_create_0 => StoreFrontsHelper_jm_create_0
    procedure :: jm_restore_0 => StoreFrontsHelper_jm_restore_0
    procedure :: jm_backup_0 => StoreFrontsHelper_jm_backup_0
    procedure :: jm_generateSelect_0 => StoreFrontsHelper_jm_generateSelect_0
  end type

  character(len=:), allocatable, save :: StoreFrontsHelper_jcell_CLASS
  logical, save :: StoreFrontsHelper_jset_CLASS = .false.
  character(len=:), allocatable, save :: StoreFrontsHelper_jcell_TEXT
  logical, save :: StoreFrontsHelper_jset_TEXT = .false.

contains

  function StoreFrontsHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsHelper)
      jresult => object
    end select
  end function

  function StoreFrontsHelper_jstatic_CLASS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreFrontsHelper_jset_CLASS) then
      StoreFrontsHelper_jset_CLASS = .true.
      StoreFrontsHelper_jcell_CLASS = 'class'
    end if
    jresult = StoreFrontsHelper_jcell_CLASS
  end function

  subroutine StoreFrontsHelper_jsetstatic_CLASS(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreFrontsHelper_jset_CLASS = .true.
    StoreFrontsHelper_jcell_CLASS = jvalue
  end subroutine

  function StoreFrontsHelper_jstatic_TEXT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StoreFrontsHelper_jset_TEXT) then
      StoreFrontsHelper_jset_TEXT = .true.
      StoreFrontsHelper_jcell_TEXT = 'text'
    end if
    jresult = StoreFrontsHelper_jcell_TEXT
  end function

  subroutine StoreFrontsHelper_jsetstatic_TEXT(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreFrontsHelper_jset_TEXT = .true.
    StoreFrontsHelper_jcell_TEXT = jvalue
  end subroutine

  recursive function StoreFrontsHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(StoreFrontsHelper), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontsHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    this%f_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function StoreFrontsHelper_jm_drop_0(this) result(jresult)
    class(StoreFrontsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StoreFrontsEntity), pointer :: jtemp1
    class(StoreFrontsEntityFactory), pointer :: jtemp2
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
            jtemp2 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getStoreFrontsEntityInstance_0()
            j_success = jtemp1%jm_dropTable_0()
            associate (jstatic_N70858 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70858%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function StoreFrontsHelper_jm_create_0(this) result(jresult)
    class(StoreFrontsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StoreFrontsEntity), pointer :: jtemp5
    class(StoreFrontsEntityFactory), pointer :: jtemp6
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
            jtemp6 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getStoreFrontsEntityInstance_0()
            j_success = jtemp5%jm_createTable_0()
            associate (jstatic_N71299 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71299%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function StoreFrontsHelper_jm_restore_0(this) result(jresult)
    class(StoreFrontsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp9
    class(StoreFrontsEntityFactory), pointer :: jtemp10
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
            jtemp10 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp9 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp9%jm_restoreTable_2(jtemp10%jm_getStoreFrontsEntityInstance_0(), this%f_portion)
            associate (jstatic_N71782 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71782%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function StoreFrontsHelper_jm_backup_0(this) result(jresult)
    class(StoreFrontsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp13
    class(StoreFrontsEntityFactory), pointer :: jtemp14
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
            j_success = 'Restore Successful'
            jtemp14 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp13 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp13%jm_backupTable_1(jtemp14%jm_getStoreFrontsEntityInstance_0())
            associate (jstatic_N72254 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72254%jm_contains_1(jtemp15%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function StoreFrontsHelper_jm_generateSelect_0(this) result(jresult)
    class(StoreFrontsHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(BasicArrayList), pointer :: j_storeNamesVector
    class(HtmlSelect), pointer :: j_storeSelect
    integer(4) :: j_size
    character(len=:), allocatable :: j_storeName
    integer(4) :: j_index
    character(len=:), allocatable :: j_error
    class(CommonSeps), pointer :: jtemp17
    class(StoreFrontsEntity), pointer :: jtemp18
    class(StoreFrontsEntityFactory), pointer :: jtemp19
    class(StringUtil), pointer :: jtemp20
    class(StoreFrontData), pointer :: jtemp21
    class(StringUtil), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp17 => CommonSeps_jm_getInstance_0()
            j_success = jtemp17%f_SPACE
            jtemp19 => StoreFrontsEntityFactory_jm_getInstance_0()
            jtemp18 => jtemp19%jm_getStoreFrontsEntityInstance_0()
            j_storeNamesVector => jtemp18%jm_getStoreFrontNames_0()
            jtemp20 => StringUtil_jm_getInstance_0()
            jtemp21 => StoreFrontData_jm_getInstance_0()
            jtemp22 => StringUtil_jm_getInstance_0()
            j_storeSelect => HtmlSelect_jnew_4(jtemp20%f_EMPTY_STRING, this%f_commonPhoneStrings%f_ONE, jtemp21%f_SELECTSTORENAME, jtemp22%f_EMPTY_STRING)
            call j_storeSelect%jm_addAttribute_2(StoreFrontsHelper_jstatic_CLASS(), StoreFrontsHelper_jstatic_TEXT())
            j_size = j_storeNamesVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_storeName = JR_toString(j_storeNamesVector%jm_get_1(j_index))
                call j_storeSelect%jm_addOption_1(j_storeName)
                j_index = j_index + 1
            end do
            j_success = j_success // j_storeSelect
            associate (jstatic_N73277 => LogConfigTypes_jstatic_LOGGING())
            jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73277%jm_contains_1(jtemp23%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'generateSelect()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module StoreFrontsHelper_m

