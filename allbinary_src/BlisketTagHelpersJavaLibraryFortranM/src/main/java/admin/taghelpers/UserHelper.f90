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
module UserHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use Portion_m
  use NewUserFactory_m
  use UserData_m
  use UserInterface_m
  use UserName_m
  use UserEntityFactory_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use RequestParams_m
  use LogUtil_m
  use AbSqlTableUtil_m
  use StringMaker_m
  use StringValidationUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Table_m
  use UserEntity_m
  implicit none

  type, extends(Table) :: UserHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_path
    class(Portion), pointer :: f_portion => null()
  contains
    procedure :: jm_delete_0 => UserHelper_jm_delete_0
    procedure :: jm_insert_0 => UserHelper_jm_insert_0
    procedure :: jm_update_0 => UserHelper_jm_update_0
    procedure :: jm_drop_0 => UserHelper_jm_drop_0
    procedure :: jm_create_0 => UserHelper_jm_create_0
    procedure :: jm_restore_0 => UserHelper_jm_restore_0
    procedure :: jm_backup_0 => UserHelper_jm_backup_0
  end type


contains

  function UserHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserHelper)
      jresult => object
    end select
  end function

  recursive function UserHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(UserHelper), pointer :: this
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UserHelper'
    this%f_path = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
        this%f_hashMap => j_hashMap
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        this%f_path = (URLGLOBALS_jm_getMainPath_0() // jtemp1%f_XSLPATH)
        this%f_portion => Portion_jnew_1(j_hashMap)
  end function

  recursive function UserHelper_jm_delete_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: j_requestHashMap
    class(UserName), pointer :: j_userName
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(RequestParams), pointer :: jtemp2
    class(UserEntity), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => RequestParams_jnew_1(this%f_request)
            j_requestHashMap => jtemp2%jm_toHashMap_0()
            j_userName => UserName_jnew_1(j_requestHashMap)
            jtemp3 => UserEntityFactory_jm_getInstance_0()
            call jtemp3%jm_deleteWhere_2(UserData_jstatic_USERNAME(), j_userName%jm_get_0())
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Successfully Removed the user with ')
            jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_USERNAME())
            jdiscardRef => j_stringBuffer%jm_append_1('=')
            jdiscardRef => j_stringBuffer%jm_append_1(j_userName%jm_get_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' from to the user table')
            j_success = j_stringBuffer%jm_toString_0()
            associate (jstatic_N89428 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N89428%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function UserHelper_jm_insert_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    class(UserInterface), pointer :: j_userInterface
    character(len=:), allocatable :: j_enable
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(EntryData), pointer :: jtemp6
    class(StringValidationUtil), pointer :: jtemp7
    class(UserEntity), pointer :: jtemp8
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
            j_userInterface => NewUserFactory_jm_getInstance_2(this%f_request, this%f_hashMap)
            jtemp6 => EntryData_jm_getInstance_0()
            j_enable = JR_toString(this%f_hashMap%jm_get_1(jtemp6%f_ENABLE))
            jtemp7 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp7%jm_isEmpty_1(j_enable))) then
                call j_userInterface%jm_setEnable_1(j_enable)
            end if
            j_values => j_userInterface%jm_toVector_0()
            jtemp8 => UserEntityFactory_jm_getInstance_0()
            call jtemp8%jm_insert_1(j_values)
            j_success = 'New User Successfully added to the Users Table'
            associate (jstatic_N90159 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N90159%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'add()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function UserHelper_jm_update_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    class(UserInterface), pointer :: j_user
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(UserEntity), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_user => NewUserFactory_jm_getInstance_2(this%f_request, this%f_hashMap)
            j_values => j_user%jm_toHashMap_0()
            jtemp11 => UserEntityFactory_jm_getInstance_0()
            call jtemp11%jm_update_2(j_user%jm_getUserName_0(), j_values)
            j_success = 'New User Successfully added to the Users Table'
            associate (jstatic_N90716 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N90716%jm_contains_1(jtemp12%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function UserHelper_jm_drop_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(UserEntity), pointer :: jtemp14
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
            jtemp14 => UserEntityFactory_jm_getInstance_0()
            j_success = jtemp14%jm_dropTable_0()
            associate (jstatic_N91119 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N91119%jm_contains_1(jtemp15%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_commonStrings%f_DROP)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function UserHelper_jm_create_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(UserEntity), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp17 => UserEntityFactory_jm_getInstance_0()
            j_success = jtemp17%jm_createTable_0()
            associate (jstatic_N91552 => LogConfigTypes_jstatic_LOGGING())
            jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N91552%jm_contains_1(jtemp18%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'create()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function UserHelper_jm_restore_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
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
            jtemp20 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp20%jm_restoreTable_2(UserEntityFactory_jm_getInstance_0(), this%f_portion)
            associate (jstatic_N92030 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N92030%jm_contains_1(jtemp21%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'restore()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function UserHelper_jm_backup_0(this) result(jresult)
    class(UserHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AbSqlTableUtil), pointer :: jtemp23
    class(LogConfigTypeFactory), pointer :: jtemp24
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
            j_success = 'Restore Successful'
            jtemp23 => AbSqlTableUtil_jm_getInstance_0()
            j_result = jtemp23%jm_backupTable_1(UserEntityFactory_jm_getInstance_0())
            associate (jstatic_N92497 => LogConfigTypes_jstatic_LOGGING())
            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N92497%jm_contains_1(jtemp24%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'backup()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module UserHelper_m

