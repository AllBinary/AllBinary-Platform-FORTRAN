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
! package org.allbinary.data.tables.user.commerce.inventory.item.options
module BasicOptionItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use BasicOptionItemData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicOptionItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: BasicOptionItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => BasicOptionItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => BasicOptionItemsEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => BasicOptionItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => BasicOptionItemsEntity_jm_createTable_0
    procedure :: jm_update_1 => BasicOptionItemsEntity_jm_update_1
    procedure :: jm_dropTable_0 => BasicOptionItemsEntity_jm_dropTable_0
  end type

  ! BasicOptionItemsEntity used as a BasicOptionItemsEntityInterface
  type, extends(BasicOptionItemsEntityInterface) :: BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface
    class(BasicOptionItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_1b7e819f
    procedure :: jm_delete_1 => BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_2c0f5011
    procedure :: jm_update_1 => BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_4a08b3af
  end type


contains

  function BasicOptionItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsEntity)
      jresult => object
    class is (BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface_jnew(object) result(jresult)
    class(BasicOptionItemsEntity), target :: object
    class(BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicOptionItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_1b7e819f(this, j_values)
    class(BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_2c0f5011(this, j_value)
    class(BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine BasicOptionItemsEntity_jas_BasicOptionItemsEntityInter_4a08b3af(this, j_updatedValues)
    class(BasicOptionItemsEntity_jas_BasicOptionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function BasicOptionItemsEntity_jnew_0() result(this)
    class(BasicOptionItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicOptionItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'basicoptionitems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine BasicOptionItemsEntity_jm_insert_1(this, j_values)
    class(BasicOptionItemsEntity), target :: this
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
            associate (jstatic_N72330 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72330%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine BasicOptionItemsEntity_jm_delete_1(this, j_value)
    class(BasicOptionItemsEntity), target :: this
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
            associate (jstatic_N72703 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72703%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function BasicOptionItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(BasicOptionItemsEntity), target :: this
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
    class(StringMaker), pointer :: jtemp51
    class(StringMaker), pointer :: jtemp52
    class(StringMaker), pointer :: jtemp53
    class(StringMaker), pointer :: jtemp54
    class(StringMaker), pointer :: jtemp55
    class(EntryData), pointer :: jtemp56
    class(EntryData), pointer :: jtemp57
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp8 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp7 => jtemp8%jm_append_1(this%f_tableName)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlStrings%f_START)
        jtemp5 => jtemp6%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp5%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp13 => j_stringBuffer%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_TITLE())
        jtemp12 => jtemp13%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => jtemp12%jm_append_1(BasicOptionItemData_jstatic_DEFAULT_OPTION_ITEM())
        jtemp10 => jtemp11%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp9 => jtemp10%jm_append_1(BasicOptionItemData_jstatic_DEFAULT_OPTION_VALUE())
        jdiscardRef => jtemp9%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp55 => j_stringBuffer%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_ONE_ITEM())
        jtemp54 => jtemp55%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp53 => jtemp54%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_ONE_VALUE())
        jtemp52 => jtemp53%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp51 => jtemp52%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_TWO_ITEM())
        jtemp50 => jtemp51%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp49 => jtemp50%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_TWO_VALUE())
        jtemp48 => jtemp49%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp47 => jtemp48%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_THREE_ITEM())
        jtemp46 => jtemp47%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp45 => jtemp46%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_THREE_VALUE())
        jtemp44 => jtemp45%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp43 => jtemp44%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_ITEM())
        jtemp42 => jtemp43%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp41 => jtemp42%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_FOUR_VALUE())
        jtemp40 => jtemp41%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp39 => jtemp40%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_ITEM())
        jtemp38 => jtemp39%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp37 => jtemp38%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_FIVE_VALUE())
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp35 => jtemp36%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_SIX_ITEM())
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp33 => jtemp34%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_SIX_VALUE())
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp31 => jtemp32%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_ITEM())
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp29 => jtemp30%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_VALUE())
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_ITEM())
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp25 => jtemp26%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_VALUE())
        jtemp24 => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp23 => jtemp24%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_NINE_ITEM())
        jtemp22 => jtemp23%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp56 => EntryData_jm_getInstance_0()
        jtemp21 => jtemp22%jm_append_1(BasicOptionItemData_jstatic_OPTION_ONE_NINE_VALUE())
        jtemp20 => jtemp21%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp57 => EntryData_jm_getInstance_0()
        jtemp19 => jtemp20%jm_append_1(jtemp56%f_TIMECREATED)
        jtemp18 => jtemp19%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp17 => jtemp18%jm_append_1(jtemp57%f_LASTMODIFIED)
        jtemp16 => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp14 => jtemp15%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp14%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function BasicOptionItemsEntity_jm_createTable_0(this) result(jresult)
    class(BasicOptionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine BasicOptionItemsEntity_jm_update_1(this, j_updatedValues)
    class(BasicOptionItemsEntity), target :: this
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

  recursive function BasicOptionItemsEntity_jm_dropTable_0(this) result(jresult)
    class(BasicOptionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module BasicOptionItemsEntity_m

function BasicOptionItemsEntity_jnew_0_jext() result(this)
  use BasicOptionItemsEntity_m, only: JObject, BasicOptionItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicOptionItemsEntity_jnew_0()
end function

