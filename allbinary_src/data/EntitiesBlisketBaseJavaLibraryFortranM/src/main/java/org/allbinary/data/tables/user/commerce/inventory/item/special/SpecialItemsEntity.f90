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
! package org.allbinary.data.tables.user.commerce.inventory.item.special
module SpecialItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use SpecialItemData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use SpecialItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: SpecialItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => SpecialItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => SpecialItemsEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => SpecialItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => SpecialItemsEntity_jm_createTable_0
    procedure :: jm_update_1 => SpecialItemsEntity_jm_update_1
    procedure :: jm_dropTable_0 => SpecialItemsEntity_jm_dropTable_0
  end type

  ! SpecialItemsEntity used as a SpecialItemsEntityInterface
  type, extends(SpecialItemsEntityInterface) :: SpecialItemsEntity_jas_SpecialItemsEntityInterface
    class(SpecialItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_insert_1
    procedure :: jm_delete_1 => SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_delete_1
    procedure :: jm_update_1 => SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_update_1
  end type


contains

  function SpecialItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsEntity)
      jresult => object
    class is (SpecialItemsEntity_jas_SpecialItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function SpecialItemsEntity_jas_SpecialItemsEntityInterface_jnew(object) result(jresult)
    class(SpecialItemsEntity), target :: object
    class(SpecialItemsEntity_jas_SpecialItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SpecialItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_insert_1(this, j_values)
    class(SpecialItemsEntity_jas_SpecialItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_delete_1(this, j_value)
    class(SpecialItemsEntity_jas_SpecialItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine SpecialItemsEntity_jas_SpecialItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(SpecialItemsEntity_jas_SpecialItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function SpecialItemsEntity_jnew_0() result(this)
    class(SpecialItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SpecialItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'specialitems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine SpecialItemsEntity_jm_insert_1(this, j_values)
    class(SpecialItemsEntity), target :: this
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
            associate (jstatic_N72235 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72235%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine SpecialItemsEntity_jm_delete_1(this, j_value)
    class(SpecialItemsEntity), target :: this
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
            associate (jstatic_N72608 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72608%jm_contains_1(jtemp3%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function SpecialItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(SpecialItemsEntity), target :: this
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
    class(EntryData), pointer :: jtemp26
    class(EntryData), pointer :: jtemp27
    class(EntryData), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp25 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp24 => jtemp25%jm_append_1(this%f_tableName)
        jtemp23 => jtemp24%jm_append_1(this%f_sqlStrings%f_START)
        jtemp22 => jtemp23%jm_append_1(this%f_basicItemData%f_ID)
        jtemp21 => jtemp22%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp26 => EntryData_jm_getInstance_0()
        jtemp20 => jtemp21%jm_append_1(this%f_basicItemData%f_NUMBER)
        jtemp19 => jtemp20%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp18 => jtemp19%jm_append_1(jtemp26%f_ENABLE)
        jtemp17 => jtemp18%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp16 => jtemp17%jm_append_1(SpecialItemData_jstatic_START_TIME())
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp14 => jtemp15%jm_append_1(SpecialItemData_jstatic_END_TIME())
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp27 => EntryData_jm_getInstance_0()
        jtemp12 => jtemp13%jm_append_1(this%f_basicItemData%f_PRICE)
        jtemp11 => jtemp12%jm_append_1(' DECIMAL (11,2) NOT NULL,')
        jtemp28 => EntryData_jm_getInstance_0()
        jtemp10 => jtemp11%jm_append_1(jtemp27%f_TIMECREATED)
        jtemp9 => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp8 => jtemp9%jm_append_1(jtemp28%f_LASTMODIFIED)
        jtemp7 => jtemp8%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp5 => jtemp6%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp5%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function SpecialItemsEntity_jm_createTable_0(this) result(jresult)
    class(SpecialItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine SpecialItemsEntity_jm_update_1(this, j_updatedValues)
    class(SpecialItemsEntity), target :: this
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

  recursive function SpecialItemsEntity_jm_dropTable_0(this) result(jresult)
    class(SpecialItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module SpecialItemsEntity_m

function SpecialItemsEntity_jnew_0_jext() result(this)
  use SpecialItemsEntity_m, only: JObject, SpecialItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SpecialItemsEntity_jnew_0()
end function

