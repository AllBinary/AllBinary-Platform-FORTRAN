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
! package org.allbinary.data.tables.user.commerce.inventory.item.groups
module BasicGroupItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use BasicGroupItemData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicGroupItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: BasicGroupItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => BasicGroupItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => BasicGroupItemsEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => BasicGroupItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => BasicGroupItemsEntity_jm_createTable_0
    procedure :: jm_update_1 => BasicGroupItemsEntity_jm_update_1
    procedure :: jm_dropTable_0 => BasicGroupItemsEntity_jm_dropTable_0
  end type

  ! BasicGroupItemsEntity used as a BasicGroupItemsEntityInterface
  type, extends(BasicGroupItemsEntityInterface) :: BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface
    class(BasicGroupItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_d7ebfabf
    procedure :: jm_delete_1 => BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_e87cc931
    procedure :: jm_update_1 => BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_06762ccf
  end type


contains

  function BasicGroupItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsEntity)
      jresult => object
    class is (BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface_jnew(object) result(jresult)
    class(BasicGroupItemsEntity), target :: object
    class(BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicGroupItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_d7ebfabf(this, j_values)
    class(BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_e87cc931(this, j_value)
    class(BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterfa_06762ccf(this, j_updatedValues)
    class(BasicGroupItemsEntity_jas_BasicGroupItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function BasicGroupItemsEntity_jnew_0() result(this)
    class(BasicGroupItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicGroupItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'basicgroupeditems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine BasicGroupItemsEntity_jm_insert_1(this, j_values)
    class(BasicGroupItemsEntity), target :: this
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
            associate (jstatic_N72275 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72275%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine BasicGroupItemsEntity_jm_delete_1(this, j_value)
    class(BasicGroupItemsEntity), target :: this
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
            associate (jstatic_N72648 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72648%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function BasicGroupItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(BasicGroupItemsEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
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
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(EntryData), pointer :: jtemp36
    class(EntryData), pointer :: jtemp37
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp35 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp34 => jtemp35%jm_append_1(this%f_tableName)
        jtemp33 => jtemp34%jm_append_1(this%f_sqlStrings%f_START)
        jtemp32 => jtemp33%jm_append_1(this%f_basicItemData%f_ID)
        jtemp31 => jtemp32%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp30 => jtemp31%jm_append_1(BasicGroupItemData_jstatic_ITEM_ONE())
        jtemp29 => jtemp30%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp28 => jtemp29%jm_append_1(BasicGroupItemData_jstatic_ITEM_TWO())
        jtemp27 => jtemp28%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp26 => jtemp27%jm_append_1(BasicGroupItemData_jstatic_ITEM_THREE())
        jtemp25 => jtemp26%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp24 => jtemp25%jm_append_1(BasicGroupItemData_jstatic_ITEM_FOUR())
        jtemp23 => jtemp24%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp22 => jtemp23%jm_append_1(BasicGroupItemData_jstatic_ITEM_FIVE())
        jtemp21 => jtemp22%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => jtemp21%jm_append_1(BasicGroupItemData_jstatic_ITEM_SIX())
        jtemp19 => jtemp20%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp18 => jtemp19%jm_append_1(BasicGroupItemData_jstatic_ITEM_SEVEN())
        jtemp17 => jtemp18%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp16 => jtemp17%jm_append_1(BasicGroupItemData_jstatic_ITEM_EIGHT())
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp14 => jtemp15%jm_append_1(BasicGroupItemData_jstatic_ITEM_NINE())
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp36 => EntryData_jm_getInstance_0()
        jtemp12 => jtemp13%jm_append_1(BasicGroupItemData_jstatic_ITEM_TEN())
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp37 => EntryData_jm_getInstance_0()
        jtemp10 => jtemp11%jm_append_1(jtemp36%f_TIMECREATED)
        jtemp9 => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp8 => jtemp9%jm_append_1(jtemp37%f_LASTMODIFIED)
        jtemp7 => jtemp8%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp5 => jtemp6%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp5%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function BasicGroupItemsEntity_jm_createTable_0(this) result(jresult)
    class(BasicGroupItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine BasicGroupItemsEntity_jm_update_1(this, j_updatedValues)
    class(BasicGroupItemsEntity), target :: this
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

  recursive function BasicGroupItemsEntity_jm_dropTable_0(this) result(jresult)
    class(BasicGroupItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module BasicGroupItemsEntity_m

function BasicGroupItemsEntity_jnew_0_jext() result(this)
  use BasicGroupItemsEntity_m, only: JObject, BasicGroupItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicGroupItemsEntity_jnew_0()
end function

