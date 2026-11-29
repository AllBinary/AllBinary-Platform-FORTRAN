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
! package org.allbinary.data.tables.user.commerce.inventory.item.permissions
module PermissionItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use PermissionItemData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PermissionItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: PermissionItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => PermissionItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => PermissionItemsEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => PermissionItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => PermissionItemsEntity_jm_createTable_0
    procedure :: jm_update_1 => PermissionItemsEntity_jm_update_1
    procedure :: jm_dropTable_0 => PermissionItemsEntity_jm_dropTable_0
  end type

  ! PermissionItemsEntity used as a PermissionItemsEntityInterface
  type, extends(PermissionItemsEntityInterface) :: PermissionItemsEntity_jas_PermissionItemsEntityInterface
    class(PermissionItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => PermissionItemsEntity_jas_PermissionItemsEntityInterfa_15235efb
    procedure :: jm_delete_1 => PermissionItemsEntity_jas_PermissionItemsEntityInterfa_25b42d6d
    procedure :: jm_update_1 => PermissionItemsEntity_jas_PermissionItemsEntityInterfa_43ad910b
  end type


contains

  function PermissionItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsEntity)
      jresult => object
    class is (PermissionItemsEntity_jas_PermissionItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function PermissionItemsEntity_jas_PermissionItemsEntityInterface_jnew(object) result(jresult)
    class(PermissionItemsEntity), target :: object
    class(PermissionItemsEntity_jas_PermissionItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PermissionItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine PermissionItemsEntity_jas_PermissionItemsEntityInterfa_15235efb(this, j_values)
    class(PermissionItemsEntity_jas_PermissionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine PermissionItemsEntity_jas_PermissionItemsEntityInterfa_25b42d6d(this, j_value)
    class(PermissionItemsEntity_jas_PermissionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine PermissionItemsEntity_jas_PermissionItemsEntityInterfa_43ad910b(this, j_updatedValues)
    class(PermissionItemsEntity_jas_PermissionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function PermissionItemsEntity_jnew_0() result(this)
    class(PermissionItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PermissionItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'permissionitems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine PermissionItemsEntity_jm_insert_1(this, j_values)
    class(PermissionItemsEntity), target :: this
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
            associate (jstatic_N72255 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72255%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine PermissionItemsEntity_jm_delete_1(this, j_value)
    class(PermissionItemsEntity), target :: this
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
            associate (jstatic_N72628 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72628%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function PermissionItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(PermissionItemsEntity), target :: this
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
    class(EntryData), pointer :: jtemp13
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
    class(EntryData), pointer :: jtemp34
    class(EntryData), pointer :: jtemp35
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp12 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp11 => jtemp12%jm_append_1(this%f_tableName)
        jtemp10 => jtemp11%jm_append_1(this%f_sqlStrings%f_START)
        jtemp9 => jtemp10%jm_append_1(this%f_basicItemData%f_ID)
        jtemp8 => jtemp9%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp13 => EntryData_jm_getInstance_0()
        jtemp7 => jtemp8%jm_append_1(this%f_basicItemData%f_NUMBER)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp5 => jtemp6%jm_append_1(jtemp13%f_ENABLE)
        jdiscardRef => jtemp5%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp33 => j_stringBuffer%jm_append_1(PermissionItemData_jstatic_WHO())
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp31 => jtemp32%jm_append_1(PermissionItemData_jstatic_WHAT())
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp29 => jtemp30%jm_append_1(PermissionItemData_jstatic_TYPE())
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(PermissionItemData_jstatic_REMOTE_ADDR())
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp25 => jtemp26%jm_append_1(PermissionItemData_jstatic_START_TIME())
        jtemp24 => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp23 => jtemp24%jm_append_1(PermissionItemData_jstatic_END_TIME())
        jtemp22 => jtemp23%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp34 => EntryData_jm_getInstance_0()
        jtemp21 => jtemp22%jm_append_1(this%f_basicItemData%f_PRICE)
        jtemp20 => jtemp21%jm_append_1(' DECIMAL (11,2) NOT NULL,')
        jtemp35 => EntryData_jm_getInstance_0()
        jtemp19 => jtemp20%jm_append_1(jtemp34%f_TIMECREATED)
        jtemp18 => jtemp19%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp17 => jtemp18%jm_append_1(jtemp35%f_LASTMODIFIED)
        jtemp16 => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp14 => jtemp15%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp14%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function PermissionItemsEntity_jm_createTable_0(this) result(jresult)
    class(PermissionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine PermissionItemsEntity_jm_update_1(this, j_updatedValues)
    class(PermissionItemsEntity), target :: this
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

  recursive function PermissionItemsEntity_jm_dropTable_0(this) result(jresult)
    class(PermissionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module PermissionItemsEntity_m

function PermissionItemsEntity_jnew_0_jext() result(this)
  use PermissionItemsEntity_m, only: JObject, PermissionItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PermissionItemsEntity_jnew_0()
end function

