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
! package org.allbinary.data.tables.context.module.storefronts
module StoreFrontsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFront_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StoreFrontsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: StoreFrontsEntity
  contains
    procedure :: jm_insert_1 => StoreFrontsEntity_jm_insert_1
    procedure :: jm_delete_1 => StoreFrontsEntity_jm_delete_1
    procedure :: jm_getStoreFrontInterface_1 => StoreFrontsEntity_jm_getStoreFrontInterface_1
    procedure :: jm_getStoreFrontNames_0 => StoreFrontsEntity_jm_getStoreFrontNames_0
    procedure :: jm_update_1 => StoreFrontsEntity_jm_update_1
    procedure :: jm_createTableStatement_0 => StoreFrontsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => StoreFrontsEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => StoreFrontsEntity_jm_dropTable_0
  end type

  ! StoreFrontsEntity used as a StoreFrontsEntityInterface
  type, extends(StoreFrontsEntityInterface) :: StoreFrontsEntity_jas_StoreFrontsEntityInterface
    class(StoreFrontsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_insert_1
    procedure :: jm_delete_1 => StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_delete_1
    procedure :: jm_getStoreFrontInterface_1 => StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_ge_212cc1e9
    procedure :: jm_getStoreFrontNames_0 => StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_ge_5c683337
    procedure :: jm_update_1 => StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_update_1
  end type


contains

  function StoreFrontsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsEntity)
      jresult => object
    class is (StoreFrontsEntity_jas_StoreFrontsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreFrontsEntity_jas_StoreFrontsEntityInterface_jnew(object) result(jresult)
    class(StoreFrontsEntity), target :: object
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreFrontsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_insert_1(this, j_values)
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_delete_1(this, j_value)
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive function StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_ge_212cc1e9(this, j_name) result(jresult)
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    class(StoreFront), pointer :: jresult
    jresult => this%jtarget%jm_getStoreFrontInterface_1(j_name)
  end function

  recursive function StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_ge_5c683337(this) result(jresult)
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getStoreFrontNames_0()
  end function

  recursive subroutine StoreFrontsEntity_jas_StoreFrontsEntityInterface_jm_update_1(this, j_updatedValues)
    class(StoreFrontsEntity_jas_StoreFrontsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function StoreFrontsEntity_jnew_0() result(this)
    class(StoreFrontsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'storefronts'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine StoreFrontsEntity_jm_insert_1(this, j_values)
    class(StoreFrontsEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N74408 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74408%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine StoreFrontsEntity_jm_delete_1(this, j_value)
    class(StoreFrontsEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(StoreFrontData), pointer :: jtemp3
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
            jtemp3 => StoreFrontData_jm_getInstance_0()
            call this%AbSqlBean%jm_deleteWhere_2(jtemp3%f_NAME, j_value)
            associate (jstatic_N74789 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74789%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function StoreFrontsEntity_jm_getStoreFrontInterface_1(this, j_name) result(jresult)
    class(StoreFrontsEntity), target :: this
    character(len=*), intent(in) :: j_name
    class(StoreFront), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_storeHashMap
    class(StdUtil), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp6%jm_createHashMap_0()
        jtemp7 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp7%f_NAME, j_name)
        j_storeHashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if (associated(j_storeHashMap)) then
            jresult => StoreFront_jnew_1(j_storeHashMap)
            return
        else
            jresult => StoreFront_jnew_0()
            return
        end if
  end function

  recursive function StoreFrontsEntity_jm_getStoreFrontNames_0(this) result(jresult)
    class(StoreFrontsEntity), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_storeFrontNames
    class(StoreFrontData), pointer :: jtemp8
        jtemp8 => StoreFrontData_jm_getInstance_0()
        j_storeFrontNames => this%AbSqlBean%jm_getColumn_1(jtemp8%f_NAME)
        jresult => j_storeFrontNames
        return
  end function

  recursive subroutine StoreFrontsEntity_jm_update_1(this, j_updatedValues)
    class(StoreFrontsEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(StoreFrontData), pointer :: jtemp9
    class(StoreFrontData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StoreFrontData_jm_getInstance_0()
        jtemp9 => StoreFrontData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp9%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp10%f_NAME)), j_updatedValues)
  end subroutine

  recursive function StoreFrontsEntity_jm_createTableStatement_0(this) result(jresult)
    class(StoreFrontsEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontData), pointer :: j_storeFrontData
    class(StringMaker), pointer :: j_stringBuffer
    class(EntryData), pointer :: jtemp11
    class(EntryData), pointer :: jtemp12
    class(EntryData), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeFrontData => StoreFrontData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_SIXTY_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_HOMEHOSTNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_HOMEHOSTNAMEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_HOSTNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_HOSTNAMEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTHOMEHOSTNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTHOMEHOSTNAMEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTHOSTNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTHOSTNAMEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_IMAGEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_STATICPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_CATEGORYPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_INVENTORYCONTROL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_CONFIGURATION)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_SUBSTORES)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TAGLOCATION)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_PACKAGELOCATION)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_FTP)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_FTPPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_FTPUSERNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_FTPPASSWORD)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTFTP)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTFTPPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTFTPUSERNAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_TESTFTPPASSWORD)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%f_TIMECREATED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp13 => EntryData_jm_getInstance_0()
        jtemp12 => jtemp13%jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%f_LASTMODIFIED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontData%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function StoreFrontsEntity_jm_createTable_0(this) result(jresult)
    class(StoreFrontsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function StoreFrontsEntity_jm_dropTable_0(this) result(jresult)
    class(StoreFrontsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module StoreFrontsEntity_m

function StoreFrontsEntity_jnew_0_jext() result(this)
  use StoreFrontsEntity_m, only: JObject, StoreFrontsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreFrontsEntity_jnew_0()
end function

