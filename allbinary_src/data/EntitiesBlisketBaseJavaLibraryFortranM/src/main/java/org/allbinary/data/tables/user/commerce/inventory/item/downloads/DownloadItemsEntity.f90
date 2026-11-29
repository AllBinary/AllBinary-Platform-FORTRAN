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
! package org.allbinary.data.tables.user.commerce.inventory.item.downloads
module DownloadItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use DownloadItemData_m
  use DownloadableItem_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use DownloadItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: DownloadItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => DownloadItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => DownloadItemsEntity_jm_delete_1
    procedure :: jm_update_1 => DownloadItemsEntity_jm_update_1
    procedure :: jm_getForItem_1 => DownloadItemsEntity_jm_getForItem_1
    procedure :: jm_getForItem_2 => DownloadItemsEntity_jm_getForItem_2
    procedure :: jm_createTableStatement_0 => DownloadItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => DownloadItemsEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => DownloadItemsEntity_jm_dropTable_0
  end type

  ! DownloadItemsEntity used as a DownloadItemsEntityInterface
  type, extends(DownloadItemsEntityInterface) :: DownloadItemsEntity_jas_DownloadItemsEntityInterface
    class(DownloadItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_dede4ced
    procedure :: jm_delete_1 => DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_ef6f1b5f
    procedure :: jm_update_1 => DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_0d687efd
  end type


contains

  function DownloadItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsEntity)
      jresult => object
    class is (DownloadItemsEntity_jas_DownloadItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function DownloadItemsEntity_jas_DownloadItemsEntityInterface_jnew(object) result(jresult)
    class(DownloadItemsEntity), target :: object
    class(DownloadItemsEntity_jas_DownloadItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DownloadItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_dede4ced(this, j_values)
    class(DownloadItemsEntity_jas_DownloadItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_ef6f1b5f(this, j_value)
    class(DownloadItemsEntity_jas_DownloadItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine DownloadItemsEntity_jas_DownloadItemsEntityInterface_j_0d687efd(this, j_updatedValues)
    class(DownloadItemsEntity_jas_DownloadItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function DownloadItemsEntity_jnew_0() result(this)
    class(DownloadItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DownloadItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'downloaditems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine DownloadItemsEntity_jm_insert_1(this, j_values)
    class(DownloadItemsEntity), target :: this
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
            associate (jstatic_N73582 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73582%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine DownloadItemsEntity_jm_delete_1(this, j_value)
    class(DownloadItemsEntity), target :: this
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
            call this%AbSqlBean%jm_deleteWhere_2(DownloadItemData_jstatic_ID(), j_value)
            associate (jstatic_N73955 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73955%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive subroutine DownloadItemsEntity_jm_update_1(this, j_updatedValues)
    class(DownloadItemsEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_updateWhere_3(DownloadItemData_jstatic_ID(), JR_toString(j_updatedValues%jm_get_1(DownloadItemData_jstatic_ID())), j_updatedValues)
  end subroutine

  recursive function DownloadItemsEntity_jm_getForItem_1(this, j_id) result(jresult)
    class(DownloadItemsEntity), target :: this
    character(len=*), intent(in) :: j_id
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_returnVector
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(HashMap), pointer :: j_hashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_returnVector => BasicArrayListD_jnew_0()
        jtemp5 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp5%jm_createHashMap_0()
        jdiscardRef => j_keysAndValues%jm_put_2(this%f_basicItemData%f_ID, j_id)
        j_vector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_hashMap => HashMap_jcast(j_vector%jm_get_1(j_index))
            jdiscardBoolean = j_returnVector%jm_add_1(DownloadableItem_jnew_1(j_hashMap))
            j_index = j_index + 1
        end do
        associate (jstatic_N74852 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74852%jm_contains_1(jtemp6%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Found: ' // JR_intString(j_size)), this, 'getForItem')
        end if
        end associate
        jresult => j_returnVector
        return
  end function

  recursive function DownloadItemsEntity_jm_getForItem_2(this, j_id, j_downloadItemId) result(jresult)
    class(DownloadItemsEntity), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_downloadItemId
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_returnVector
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(HashMap), pointer :: j_hashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_returnVector => BasicArrayListD_jnew_0()
        jtemp7 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp7%jm_createHashMap_0()
        jdiscardRef => j_keysAndValues%jm_put_2(this%f_basicItemData%f_ID, j_id)
        jdiscardRef => j_keysAndValues%jm_put_2(DownloadItemData_jstatic_ID(), j_downloadItemId)
        j_vector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_hashMap => HashMap_jcast(j_vector%jm_get_1(j_index))
            jdiscardBoolean = j_returnVector%jm_add_1(DownloadableItem_jnew_1(j_hashMap))
            j_index = j_index + 1
        end do
        associate (jstatic_N75491 => LogConfigTypes_jstatic_LOGGING())
        jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75491%jm_contains_1(jtemp8%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Found: ' // JR_intString(j_size)), this, 'getForItem')
        end if
        end associate
        jresult => j_returnVector
        return
  end function

  recursive function DownloadItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(DownloadItemsEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(EntryData), pointer :: jtemp29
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
    class(EntryData), pointer :: jtemp44
    class(EntryData), pointer :: jtemp45
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp28 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp27 => jtemp28%jm_append_1(this%f_tableName)
        jtemp26 => jtemp27%jm_append_1(this%f_sqlStrings%f_START)
        jtemp25 => jtemp26%jm_append_1(DownloadItemData_jstatic_ID())
        jtemp24 => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp29 => EntryData_jm_getInstance_0()
        jtemp23 => jtemp24%jm_append_1(this%f_basicItemData%f_ID)
        jtemp22 => jtemp23%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp21 => jtemp22%jm_append_1(jtemp29%f_ENABLE)
        jtemp20 => jtemp21%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp19 => jtemp20%jm_append_1(DownloadItemData_jstatic_SPECIAL_NAME())
        jtemp18 => jtemp19%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp17 => jtemp18%jm_append_1(DownloadItemData_jstatic_VERSION())
        jtemp16 => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp15 => jtemp16%jm_append_1(DownloadItemData_jstatic_CHANGES())
        jtemp14 => jtemp15%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp13 => jtemp14%jm_append_1(DownloadItemData_jstatic_SYSTEM())
        jtemp12 => jtemp13%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => jtemp12%jm_append_1(DownloadItemData_jstatic_PLATFORM())
        jtemp10 => jtemp11%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp9 => jtemp10%jm_append_1(DownloadItemData_jstatic_LICENSE_FILE())
        jdiscardRef => jtemp9%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp43 => j_stringBuffer%jm_append_1(DownloadItemData_jstatic_FILE())
        jtemp42 => jtemp43%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp41 => jtemp42%jm_append_1(DownloadItemData_jstatic_SIZE())
        jtemp40 => jtemp41%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp39 => jtemp40%jm_append_1(DownloadItemData_jstatic_VALID_TIME())
        jtemp38 => jtemp39%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp44 => EntryData_jm_getInstance_0()
        jtemp37 => jtemp38%jm_append_1(DownloadItemData_jstatic_RETRIES())
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp45 => EntryData_jm_getInstance_0()
        jtemp35 => jtemp36%jm_append_1(jtemp44%f_TIMECREATED)
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp33 => jtemp34%jm_append_1(jtemp45%f_LASTMODIFIED)
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp31 => jtemp32%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp30 => jtemp31%jm_append_1(DownloadItemData_jstatic_ID())
        jdiscardRef => jtemp30%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function DownloadItemsEntity_jm_createTable_0(this) result(jresult)
    class(DownloadItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function DownloadItemsEntity_jm_dropTable_0(this) result(jresult)
    class(DownloadItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module DownloadItemsEntity_m

function DownloadItemsEntity_jnew_0_jext() result(this)
  use DownloadItemsEntity_m, only: JObject, DownloadItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DownloadItemsEntity_jnew_0()
end function

