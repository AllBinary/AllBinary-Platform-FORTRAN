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
! package org.allbinary.business.init
module InitInfoEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use UserDbInitInfo_m
  use StdUtil_m
  use PreLogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbPathData_m
  use StringMaker_m
  use InitSql_m
  use InitInfo_m
  implicit none

  type, extends(InitSql) :: InitInfoEntity
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_NOTHING
    character(len=:), allocatable :: f_tableData
    character(len=:), allocatable :: f_NOT_IN_DB
    character(len=:), allocatable :: f_METHOD_GET
    character(len=:), allocatable :: f_METHOD_IS
    character(len=:), allocatable :: f_METHOD_ADD
    character(len=:), allocatable :: f_CREATED_SUCCESS
    character(len=:), allocatable :: f_FAILED_TO_CREATE
  contains
    procedure :: jm_get_0 => InitInfoEntity_jm_get_0
    procedure :: jm_is_0 => InitInfoEntity_jm_is_0
    procedure :: jm_update_0 => InitInfoEntity_jm_update_0
    procedure :: jm_add_0 => InitInfoEntity_jm_add_0
    procedure :: jm_createTable_0 => InitInfoEntity_jm_createTable_0
  end type


contains

  function InitInfoEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitInfoEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitInfoEntity)
      jresult => object
    end select
  end function

  recursive function InitInfoEntity_jnew_0() result(this)
    class(InitInfoEntity), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(InitInfo), pointer :: jtemp1
    class(InitInfo), pointer :: jtemp2
    class(InitInfo), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InitInfoEntity'
    this%f_NAME = ''
    this%f_NOTHING = ''
    this%f_tableName = ''
    this%f_tableData = ''
    this%f_NOT_IN_DB = ''
    this%f_METHOD_GET = ''
    this%f_METHOD_IS = ''
    this%f_METHOD_ADD = ''
    this%f_CREATED_SUCCESS = ''
    this%f_FAILED_TO_CREATE = ''
    this%f_NAME = 'InitInfoEntity'
    this%f_NOTHING = 'NOTHING'
    this%f_tableName = 'initdata'
    
    this%f_NOT_IN_DB = 'Not In DB'
    this%f_METHOD_GET = 'get()'
    this%f_METHOD_IS = 'is()'
    this%f_METHOD_ADD = 'add()'
    this%f_CREATED_SUCCESS = ' Created Successfully'
    this%f_FAILED_TO_CREATE = 'Failed to create '
        continue ! super()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_NOTHING)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp1 => InitInfo_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_TESTING_u7)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp2 => InitInfo_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_TESTHTMLPATH_u12)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp3 => InitInfo_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_MAINPATH_u8)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_NOTHING)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        this%f_tableData = j_stringBuffer%jm_toString_0()
        call this%jm_setTable_1(this%f_tableName)
  end function

  recursive function InitInfoEntity_jm_get_0(this) result(jresult)
    class(InitInfoEntity), target :: this
    logical :: jresult
    class(HashMap), pointer :: j_keyAndValue
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(InitInfo), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 => StdUtil_jm_getInstance_0()
            j_keyAndValue => jtemp4%jm_createHashMap_0()
            jdiscardRef => j_keyAndValue%jm_put_2(this%f_NOTHING, this%f_NOTHING)
            j_hashMap => this%jm_getRow_1(j_keyAndValue)
            if (associated(j_hashMap)) then
                jtemp6 => InitInfo_jm_getInstance_0()
                call jtemp6%jm_set_1(j_hashMap)
                jresult = .true.
                return
            else
                associate (jstatic_N73141 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73141%jm_contains_1(jtemp5%f_PRELOADER)) then
                    call PreLogUtil_jm_put_3(this%f_NOT_IN_DB, this%f_NAME, this%f_METHOD_GET)
                end if
                end associate
                jresult = .false.
                return
            end if
  end function

  recursive function InitInfoEntity_jm_is_0(this) result(jresult)
    class(InitInfoEntity), target :: this
    logical :: jresult
    class(HashMap), pointer :: j_keyAndValue
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp8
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
            jtemp8 => StdUtil_jm_getInstance_0()
            j_keyAndValue => jtemp8%jm_createHashMap_0()
            jdiscardRef => j_keyAndValue%jm_put_2(this%f_NOTHING, this%f_NOTHING)
            j_hashMap => this%jm_getRow_1(j_keyAndValue)
            if (associated(j_hashMap)) then
                jresult = .true.
                return
            else
                associate (jstatic_N73697 => LogConfigTypes_jstatic_LOGGING())
                jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73697%jm_contains_1(jtemp9%f_PRELOADER)) then
                    call PreLogUtil_jm_put_3(this%f_NOT_IN_DB, this%f_NAME, this%f_METHOD_IS)
                end if
                end associate
                jresult = .false.
                return
            end if
  end function

  recursive subroutine InitInfoEntity_jm_update_0(this)
    class(InitInfoEntity), target :: this
    class(InitInfo), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => InitInfo_jm_getInstance_0()
        call this%jm_updateWhere_3(this%f_NOTHING, this%f_NOTHING, jtemp11%jm_toHashMap_0())
  end subroutine

  recursive subroutine InitInfoEntity_jm_add_0(this)
    class(InitInfoEntity), target :: this
    class(BasicArrayList), pointer :: j_values
    class(InitInfo), pointer :: jtemp12
    class(InitInfo), pointer :: jtemp13
    class(InitInfo), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_NOTHING))
            jtemp12 => InitInfo_jm_getInstance_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(jtemp12%jm_getTesting_0()))
            jtemp13 => InitInfo_jm_getInstance_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(jtemp13%jm_getTestHtmlPath_0()))
            jtemp14 => InitInfo_jm_getInstance_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(jtemp14%jm_getMainPath_0()))
            call this%jm_insert_1(j_values)
  end subroutine

  recursive function InitInfoEntity_jm_createTable_0(this) result(jresult)
    class(InitInfoEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPathData), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%InitSql%jm_createTable_1(this%f_tableData)) then
            jresult = (this%f_tableName // this%f_CREATED_SUCCESS)
            return
        else
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_FAILED_TO_CREATE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableData)
            jtemp16 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp16%f_EXTENSION_SEP)
            jresult = j_stringBuffer%jm_toString_0()
            return
        end if
  end function
end module InitInfoEntity_m

function InitInfoEntity_jnew_0_jext() result(this)
  use InitInfoEntity_m, only: JObject, InitInfoEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InitInfoEntity_jnew_0()
end function

