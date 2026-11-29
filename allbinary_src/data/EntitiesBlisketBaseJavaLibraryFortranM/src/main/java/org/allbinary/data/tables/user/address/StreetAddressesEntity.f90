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
! package org.allbinary.data.tables.user.address
module StreetAddressesEntity_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use UserDbInitInfo_m
  use UserData_m
  use StreetAddress_m
  use StreetAddressData_m
  use TableDataFactory_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Long_m
  use StreetAddressesEntityInterface_m
  use Long_m
  implicit none

  type, extends(AbSqlBean) :: StreetAddressesEntity
    character(len=:), allocatable :: f_userName
  contains
    procedure :: jm_remove_1 => StreetAddressesEntity_jm_remove_1
    procedure :: jm_add_1 => StreetAddressesEntity_jm_add_1
    procedure :: jm_add_2 => StreetAddressesEntity_jm_add_2
    procedure :: jm_update_1 => StreetAddressesEntity_jm_update_1
    procedure :: jm_getLastId_0 => StreetAddressesEntity_jm_getLastId_0
    procedure :: jm_get_0 => StreetAddressesEntity_jm_get_0
    procedure :: jm_get_1 => StreetAddressesEntity_jm_get_1
    procedure :: jm_getDefault_0 => StreetAddressesEntity_jm_getDefault_0
    procedure :: jm_setDefault_1 => StreetAddressesEntity_jm_setDefault_1
    procedure :: jm_getUserName_0 => StreetAddressesEntity_jm_getUserName_0
    procedure :: jm_createTableStatement_0 => StreetAddressesEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => StreetAddressesEntity_jm_createTable_0
    procedure :: jm_drop_0 => StreetAddressesEntity_jm_drop_0
    procedure :: jm_dropTable_0 => StreetAddressesEntity_jm_dropTable_0
  end type

  ! StreetAddressesEntity used as a StreetAddressesEntityInterface
  type, extends(StreetAddressesEntityInterface) :: StreetAddressesEntity_jas_StreetAddressesEntityInterface
    class(StreetAddressesEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_remove_1 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_547c1aaa
    procedure :: jm_add_1 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_67d30d1f
    procedure :: jm_update_1 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_c1e25daf
    procedure :: jm_getLastId_0 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_cc9a7b44
    procedure :: jm_getDefault_0 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_f6691470
    procedure :: jm_setDefault_1 => StreetAddressesEntity_jas_StreetAddressesEntityInterfa_52bcd4e5
  end type


contains

  function StreetAddressesEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StreetAddressesEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StreetAddressesEntity)
      jresult => object
    class is (StreetAddressesEntity_jas_StreetAddressesEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function StreetAddressesEntity_jas_StreetAddressesEntityInterface_jnew(object) result(jresult)
    class(StreetAddressesEntity), target :: object
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StreetAddressesEntity'
    jresult%jtarget => object
  end function

  recursive subroutine StreetAddressesEntity_jas_StreetAddressesEntityInterfa_547c1aaa(this, j_index)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    integer(4), value :: j_index
    call this%jtarget%jm_remove_1(j_index)
  end subroutine

  recursive subroutine StreetAddressesEntity_jas_StreetAddressesEntityInterfa_67d30d1f(this, j_address)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    class(StreetAddress), target, optional :: j_address
    call this%jtarget%jm_add_1(j_address)
  end subroutine

  recursive subroutine StreetAddressesEntity_jas_StreetAddressesEntityInterfa_c1e25daf(this, j_address)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    class(StreetAddress), target, optional :: j_address
    call this%jtarget%jm_update_1(j_address)
  end subroutine

  recursive function StreetAddressesEntity_jas_StreetAddressesEntityInterfa_cc9a7b44(this) result(jresult)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getLastId_0()
  end function

  recursive function StreetAddressesEntity_jas_StreetAddressesEntityInterfa_f6691470(this) result(jresult)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    class(StreetAddress), pointer :: jresult
    jresult => this%jtarget%jm_getDefault_0()
  end function

  recursive subroutine StreetAddressesEntity_jas_StreetAddressesEntityInterfa_52bcd4e5(this, j_value)
    class(StreetAddressesEntity_jas_StreetAddressesEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setDefault_1(j_value)
  end subroutine

  recursive function StreetAddressesEntity_jnew_0() result(this)
    class(StreetAddressesEntity), pointer :: this
    allocate(this)
    this%jclass = 'StreetAddressesEntity'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive function StreetAddressesEntity_jnew_1(j_userName) result(this)
    character(len=*), intent(in) :: j_userName
    class(StreetAddressesEntity), pointer :: this
    allocate(this)
    this%jclass = 'StreetAddressesEntity'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_userName = j_userName
  end function

  recursive subroutine StreetAddressesEntity_jm_remove_1(this, j_index)
    class(StreetAddressesEntity), target :: this
    integer(4), value :: j_index
    class(HashMap), pointer :: j_whereHashMap
    class(StdUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp1%jm_createHashMap_0()
            jdiscardRef => j_whereHashMap%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            jdiscardRef => j_whereHashMap%jm_put_2(StreetAddressData_jstatic_ID(), JR_toString(j_index))
            call this%AbSqlBean%jm_deleteWhere_1(j_whereHashMap)
            associate (jstatic_N74604 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74604%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'remove')
            end if
            end associate
  end subroutine

  recursive subroutine StreetAddressesEntity_jm_add_1(this, j_address)
    class(StreetAddressesEntity), target :: this
    class(StreetAddress), target, optional :: j_address
    class(TableDataFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => TableDataFactory_jm_getInstance_0()
        call this%jm_add_2(j_address, jtemp4%f_INTEGER_MAX_VALUE_STRING)
  end subroutine

  recursive subroutine StreetAddressesEntity_jm_add_2(this, j_address, j_index)
    class(StreetAddressesEntity), target :: this
    class(StreetAddress), target, optional :: j_address
    character(len=*), intent(in) :: j_index
    class(BasicArrayList), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StringUtil), pointer :: jtemp5
    integer(8) :: jtemp6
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
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_index))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_userName))
            jtemp5 => StringUtil_jm_getInstance_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(jtemp5%f_EMPTY_STRING))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getName_0()))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getStreet_0()))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getCity_0()))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getState_0()))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getCode_0()))
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_address%jm_getCountry_0()))
            j_calendar => Calendar_jm_getInstance_0()
            jtemp6 = j_calendar%jm_getTimeInMillis_0()
            j_time = jtemp6%jm_toString_0()
            jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
            call this%AbSqlBean%jm_insert_1(j_values)
            call this%jm_setDefault_1(this%jm_getLastId_0())
            associate (jstatic_N75614 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75614%jm_contains_1(jtemp7%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'add')
            end if
            end associate
  end subroutine

  recursive subroutine StreetAddressesEntity_jm_update_1(this, j_address)
    class(StreetAddressesEntity), target :: this
    class(StreetAddress), target, optional :: j_address
    class(HashMap), pointer :: j_addressHashMap
    class(HashMap), pointer :: j_whereKeyValuePairs
    class(StdUtil), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_addressHashMap => j_address%jm_toHashMap_0()
            jtemp9 => StdUtil_jm_getInstance_0()
            j_whereKeyValuePairs => jtemp9%jm_createHashMap_0()
            jdiscardRef => j_whereKeyValuePairs%jm_put_2(StreetAddressData_jstatic_ID(), j_address%jm_getId_0())
            jdiscardRef => j_whereKeyValuePairs%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            call this%AbSqlBean%jm_updateWhere_2(j_whereKeyValuePairs, j_addressHashMap)
            call this%jm_setDefault_1(j_address%jm_getId_0())
            associate (jstatic_N76225 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76225%jm_contains_1(jtemp10%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'update')
            end if
            end associate
  end subroutine

  recursive function StreetAddressesEntity_jm_getLastId_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_getLargestIntegerInColumnWhere_3(StreetAddressData_jstatic_ID(), UserData_jstatic_USERNAME(), this%f_userName)
        return
  end function

  recursive function StreetAddressesEntity_jm_get_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_streetAddressVector
    class(HashMap), pointer :: j_keyAndValue
    class(BasicArrayList), pointer :: j_addressList
    integer(4) :: j_size
    class(HashMap), pointer :: j_addressHashMap
    class(StreetAddress), pointer :: j_streetAddress
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp12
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
            j_streetAddressVector => BasicArrayListD_jnew_0()
            jtemp12 => StdUtil_jm_getInstance_0()
            j_keyAndValue => jtemp12%jm_createHashMap_0()
            jdiscardRef => j_keyAndValue%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            j_addressList => this%AbSqlBean%jm_getRows_1(j_keyAndValue)
            j_size = j_addressList%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_addressHashMap => HashMap_jcast(j_addressList%jm_get_1(j_index))
                j_streetAddress => StreetAddress_jnew_1(j_addressHashMap)
                if (associated(j_streetAddress)) then
                    jdiscardBoolean = j_streetAddressVector%jm_add_1(j_streetAddress)
                end if
                j_index = j_index + 1
            end do
            jresult => j_streetAddressVector
            return
  end function

  recursive function StreetAddressesEntity_jm_get_1(this, j_index) result(jresult)
    class(StreetAddressesEntity), target :: this
    integer(4), value :: j_index
    class(StreetAddress), pointer :: jresult
    class(HashMap), pointer :: j_keyAndValue
    class(HashMap), pointer :: j_addressHashMap
    class(StdUtil), pointer :: jtemp14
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
            jtemp14 => StdUtil_jm_getInstance_0()
            j_keyAndValue => jtemp14%jm_createHashMap_0()
            jdiscardRef => j_keyAndValue%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            jdiscardRef => j_keyAndValue%jm_put_2(StreetAddressData_jstatic_ID(), JR_toString(j_index))
            j_addressHashMap => this%AbSqlBean%jm_getRow_1(j_keyAndValue)
            if (associated(j_addressHashMap)) then
                jresult => StreetAddress_jnew_1(j_addressHashMap)
                return
            else
                jresult => null()
                return
            end if
  end function

  recursive function StreetAddressesEntity_jm_getDefault_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    class(StreetAddress), pointer :: jresult
    class(HashMap), pointer :: j_addressHashMap
    class(HashMap), pointer :: j_updateKeyAndValue
    class(StreetAddress), pointer :: j_streetAddress
    class(StdUtil), pointer :: jtemp16
    class(StdUtil), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp16 => StdUtil_jm_getInstance_0()
            j_addressHashMap => jtemp16%jm_createHashMap_0()
            jtemp17 => StdUtil_jm_getInstance_0()
            j_updateKeyAndValue => jtemp17%jm_createHashMap_0()
            jdiscardRef => j_updateKeyAndValue%jm_put_2(StreetAddressData_jstatic_DEFAULT(), StreetAddressData_jstatic_DEFAULT())
            jdiscardRef => j_updateKeyAndValue%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            j_addressHashMap => this%AbSqlBean%jm_getRow_1(j_updateKeyAndValue)
            if (associated(j_addressHashMap)) then
                j_streetAddress => StreetAddress_jnew_1(j_addressHashMap)
                associate (jstatic_N78297 => LogConfigTypes_jstatic_LOGGING())
                jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78297%jm_contains_1(jtemp19%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'getDefault')
                end if
                end associate
                jresult => j_streetAddress
                return
            else
                associate (jstatic_N78134 => LogConfigTypes_jstatic_LOGGING())
                jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78134%jm_contains_1(jtemp18%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3('No Default Address Found', this, 'getDefault')
                end if
                end associate
                jresult => null()
                return
            end if
  end function

  recursive subroutine StreetAddressesEntity_jm_setDefault_1(this, j_value)
    class(StreetAddressesEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: j_updateKeyAndValue
    class(HashMap), pointer :: j_whereKeyAndValue
    class(StreetAddress), pointer :: j_streetAddress
    class(StdUtil), pointer :: jtemp21
    class(StdUtil), pointer :: jtemp22
    class(StringUtil), pointer :: jtemp23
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
            jtemp21 => StdUtil_jm_getInstance_0()
            j_updateKeyAndValue => jtemp21%jm_createHashMap_0()
            jtemp22 => StdUtil_jm_getInstance_0()
            j_whereKeyAndValue => jtemp22%jm_createHashMap_0()
            jdiscardRef => j_whereKeyAndValue%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
            j_streetAddress => this%jm_getDefault_0()
            if (associated(j_streetAddress)) then
                jtemp23 => StringUtil_jm_getInstance_0()
                jdiscardRef => j_updateKeyAndValue%jm_put_2(StreetAddressData_jstatic_DEFAULT(), jtemp23%f_EMPTY_STRING)
                jdiscardRef => j_whereKeyAndValue%jm_put_2(StreetAddressData_jstatic_ID(), j_streetAddress%jm_getId_0())
                call this%AbSqlBean%jm_updateWhere_2(j_whereKeyAndValue, j_updateKeyAndValue)
            end if
            jdiscardRef => j_whereKeyAndValue%jm_put_2(StreetAddressData_jstatic_ID(), j_value)
            jdiscardRef => j_updateKeyAndValue%jm_put_2(StreetAddressData_jstatic_DEFAULT(), StreetAddressData_jstatic_DEFAULT())
            call this%AbSqlBean%jm_updateWhere_2(j_whereKeyAndValue, j_updateKeyAndValue)
            associate (jstatic_N79140 => LogConfigTypes_jstatic_LOGGING())
            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79140%jm_contains_1(jtemp24%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, 'setDefault')
            end if
            end associate
  end subroutine

  recursive function StreetAddressesEntity_jm_getUserName_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function StreetAddressesEntity_jm_createTableStatement_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(StringMaker), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(StringMaker), pointer :: jtemp44
    class(StringMaker), pointer :: jtemp45
    class(StringMaker), pointer :: jtemp46
    class(StringMaker), pointer :: jtemp47
    class(StringMaker), pointer :: jtemp48
    class(StringMaker), pointer :: jtemp49
    class(StringMaker), pointer :: jtemp50
    class(EntryData), pointer :: jtemp51
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp50 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp49 => jtemp50%jm_append_1(this%jm_getTableName_0())
        jtemp48 => jtemp49%jm_append_1(this%f_sqlStrings%f_START)
        jtemp47 => jtemp48%jm_append_1(StreetAddressData_jstatic_ID())
        jtemp46 => jtemp47%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        jtemp45 => jtemp46%jm_append_1(UserData_jstatic_USERNAME())
        jtemp44 => jtemp45%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp43 => jtemp44%jm_append_1(StreetAddressData_jstatic_DEFAULT())
        jtemp42 => jtemp43%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp41 => jtemp42%jm_append_1(StreetAddressData_jstatic_NAME())
        jtemp40 => jtemp41%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp39 => jtemp40%jm_append_1(StreetAddressData_jstatic_STREET())
        jtemp38 => jtemp39%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp37 => jtemp38%jm_append_1(StreetAddressData_jstatic_CITY())
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp35 => jtemp36%jm_append_1(StreetAddressData_jstatic_STATE())
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp33 => jtemp34%jm_append_1(StreetAddressData_jstatic_CODE())
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp51 => EntryData_jm_getInstance_0()
        jtemp31 => jtemp32%jm_append_1(StreetAddressData_jstatic_COUNTRY())
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN)
        jtemp29 => jtemp30%jm_append_1(jtemp51%f_TIMECREATED)
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp26 => jtemp27%jm_append_1(StreetAddressData_jstatic_ID())
        jdiscardRef => jtemp26%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function StreetAddressesEntity_jm_createTable_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function StreetAddressesEntity_jm_drop_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive function StreetAddressesEntity_jm_dropTable_0(this) result(jresult)
    class(StreetAddressesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module StreetAddressesEntity_m

function StreetAddressesEntity_jnew_0_jext() result(this)
  use StreetAddressesEntity_m, only: JObject, StreetAddressesEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StreetAddressesEntity_jnew_0()
end function

function StreetAddressesEntity_jnew_1_jext(p1) result(this)
  use StreetAddressesEntity_m, only: JObject, StreetAddressesEntity_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => StreetAddressesEntity_jnew_1(p1)
end function

