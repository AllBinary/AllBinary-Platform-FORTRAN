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
! package org.allbinary.data.tables.user.commerce.inventory.item
module InventoryEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontInterface_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItem_m
  use BasicItemData_m
  use ItemInterface_m
  use MoneyException_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use StringValidationUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventoryEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: InventoryEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => InventoryEntity_jm_insert_1
    procedure :: jm_delete_1 => InventoryEntity_jm_delete_1
    procedure :: jm_getItems_1 => InventoryEntity_jm_getItems_1
    procedure :: jm_getItem_1 => InventoryEntity_jm_getItem_1
    procedure :: jm_getWeight_1 => InventoryEntity_jm_getWeight_1
    procedure :: jm_createTableStatement_0 => InventoryEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => InventoryEntity_jm_createTable_0
    procedure :: jm_update_1 => InventoryEntity_jm_update_1
    procedure :: jm_dropTable_0 => InventoryEntity_jm_dropTable_0
    procedure :: jm_deleteWhere_2 => InventoryEntity_jm_deleteWhere_2
  end type

  ! InventoryEntity used as a InventoryEntityInterface
  type, extends(InventoryEntityInterface) :: InventoryEntity_jas_InventoryEntityInterface
    class(InventoryEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => InventoryEntity_jas_InventoryEntityInterface_jm_insert_1
    procedure :: jm_getItems_1 => InventoryEntity_jas_InventoryEntityInterface_jm_getItems_1
    procedure :: jm_getItem_1 => InventoryEntity_jas_InventoryEntityInterface_jm_getItem_1
    procedure :: jm_getWeight_1 => InventoryEntity_jas_InventoryEntityInterface_jm_getWeight_1
    procedure :: jm_update_1 => InventoryEntity_jas_InventoryEntityInterface_jm_update_1
    procedure :: jm_deleteWhere_2 => InventoryEntity_jas_InventoryEntityInterface_jm_deleteWhere_2
  end type


contains

  function InventoryEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryEntity)
      jresult => object
    class is (InventoryEntity_jas_InventoryEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function InventoryEntity_jas_InventoryEntityInterface_jnew(object) result(jresult)
    class(InventoryEntity), target :: object
    class(InventoryEntity_jas_InventoryEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InventoryEntity'
    jresult%jtarget => object
  end function

  recursive subroutine InventoryEntity_jas_InventoryEntityInterface_jm_insert_1(this, j_values)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function InventoryEntity_jas_InventoryEntityInterface_jm_getItems_1(this, j_storeFrontInterface) result(jresult)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getItems_1(j_storeFrontInterface)
  end function

  recursive function InventoryEntity_jas_InventoryEntityInterface_jm_getItem_1(this, j_id) result(jresult)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    class(ItemInterface), pointer :: jresult
    jresult => this%jtarget%jm_getItem_1(j_id)
  end function

  recursive function InventoryEntity_jas_InventoryEntityInterface_jm_getWeight_1(this, j_id) result(jresult)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_id
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getWeight_1(j_id)
  end function

  recursive subroutine InventoryEntity_jas_InventoryEntityInterface_jm_update_1(this, j_updatedValues)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine InventoryEntity_jas_InventoryEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(InventoryEntity_jas_InventoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive function InventoryEntity_jnew_0() result(this)
    class(InventoryEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InventoryEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'basicinventory'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine InventoryEntity_jm_insert_1(this, j_values)
    class(InventoryEntity), target :: this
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
            associate (jstatic_N75065 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75065%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine InventoryEntity_jm_delete_1(this, j_value)
    class(InventoryEntity), target :: this
    character(len=*), intent(in) :: j_value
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
            call this%AbSqlBean%jm_deleteWhere_2(this%f_basicItemData%f_ID, j_value)
            associate (jstatic_N75438 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75438%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function InventoryEntity_jm_getItems_1(this, j_storeFrontInterface) result(jresult)
    class(InventoryEntity), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_itemVector
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_itemHashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_itemHashMap
    character(len=:), allocatable :: j_category
    integer(4) :: j_i
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(StdUtil), pointer :: jtemp6
    class(StringValidationUtil), pointer :: jtemp7
    logical :: jsc_N76254
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N75783 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75783%jm_contains_1(jtemp5%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Getting Items For: ' // j_storeFrontInterface%jm_getName_0()), this, 'getItems')
        end if
        end associate
        j_itemVector => BasicArrayListD_jnew_0()
        jtemp6 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp6%jm_createHashMap_0()
        j_itemHashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_itemHashMapVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_itemHashMap => HashMap_jcast(j_itemHashMapVector%jm_get_1(j_i))
            if (associated(j_itemHashMap)) then
                j_category = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_CATEGORY))
                jtemp7 => StringValidationUtil_jm_getInstance_0()
                jsc_N76254 = (.not. jtemp7%jm_isEmpty_1(j_category))
                if (jsc_N76254) then
                    jsc_N76254 = JR_startsWith(j_category, j_storeFrontInterface%jm_getCategoryPath_0())
                end if
                if (jsc_N76254) then
                    jdiscardBoolean = j_itemVector%jm_add_1(BasicItem_jnew_1(j_itemHashMap))
                end if
            end if
            j_i = j_i + 1
        end do
        jresult => j_itemVector
        return
  end function

  recursive function InventoryEntity_jm_getItem_1(this, j_id) result(jresult)
    class(InventoryEntity), target :: this
    character(len=*), intent(in) :: j_id
    class(ItemInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_itemHashMap
    class(StdUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp8%jm_createHashMap_0()
        jdiscardRef => j_keysAndValues%jm_put_2(this%f_basicItemData%f_ID, j_id)
        j_itemHashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if (associated(j_itemHashMap)) then
            jresult => BasicItem_jnew_1(j_itemHashMap)
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function InventoryEntity_jm_getWeight_1(this, j_id) result(jresult)
    class(InventoryEntity), target :: this
    character(len=*), intent(in) :: j_id
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_getField_3(this%f_basicItemData%f_ID, j_id, this%f_basicItemData%f_WEIGHT)
        return
  end function

  recursive function InventoryEntity_jm_createTableStatement_0(this) result(jresult)
    class(InventoryEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(EntryData), pointer :: jtemp9
    class(EntryData), pointer :: jtemp10
    class(EntryData), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_NUMBER)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_INBASKETS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_WEIGHT)
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(20) NOT NULL,')
        jtemp9 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp9%f_ENABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_NEWORUSED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_SUMMARY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DISTRIBUTOR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_IDUSEDBYDISTRIBUTOR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRODUCEDBY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRODUCTIONDATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_STARTPRODUCTIONDATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DESCRIPTION)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_KEYWORDS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_CATEGORY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_TYPE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_SMALLIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_MEDIUMIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_LARGEIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp10 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp10%f_LASTMODIFIED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp11 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%f_TIMECREATED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRICE)
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(20) NOT NULL,')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_COMMENT)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_CUSTOMS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DOWNLOADS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_GROUPS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_OPTIONS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PERMISSIONS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_SPECIALS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function InventoryEntity_jm_createTable_0(this) result(jresult)
    class(InventoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine InventoryEntity_jm_update_1(this, j_updatedValues)
    class(InventoryEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_updateWhere_3(this%f_basicItemData%f_ID, JR_toString(j_updatedValues%jm_get_1(this%f_basicItemData%f_ID)), j_updatedValues)
  end subroutine

  recursive function InventoryEntity_jm_dropTable_0(this) result(jresult)
    class(InventoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine InventoryEntity_jm_deleteWhere_2(this, j_key, j_value)
    class(InventoryEntity), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_deleteWhere_2(j_key, j_value)
  end subroutine
end module InventoryEntity_m

function InventoryEntity_jnew_0_jext() result(this)
  use InventoryEntity_m, only: JObject, InventoryEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryEntity_jnew_0()
end function

