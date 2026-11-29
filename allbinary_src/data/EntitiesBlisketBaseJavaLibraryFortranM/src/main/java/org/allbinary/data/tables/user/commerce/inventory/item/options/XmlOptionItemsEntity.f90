! 
! AllBinary Open License Version 1 
! Copyright (c) 2011 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
! ` 
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot 
!   
! Generated Code Do Not Modify
! package org.allbinary.data.tables.user.commerce.inventory.item.options
module XmlOptionItemsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use InventoryDbInitInfo_m
  use BasicItemData_m
  use XmlOptionItemData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use XmlOptionItemsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: XmlOptionItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_1 => XmlOptionItemsEntity_jm_insert_1
    procedure :: jm_delete_1 => XmlOptionItemsEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => XmlOptionItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => XmlOptionItemsEntity_jm_createTable_0
    procedure :: jm_update_1 => XmlOptionItemsEntity_jm_update_1
    procedure :: jm_dropTable_0 => XmlOptionItemsEntity_jm_dropTable_0
  end type

  ! XmlOptionItemsEntity used as a XmlOptionItemsEntityInterface
  type, extends(XmlOptionItemsEntityInterface) :: XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface
    class(XmlOptionItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_d754c93f
    procedure :: jm_delete_1 => XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_e7e597b1
    procedure :: jm_update_1 => XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_05defb4f
  end type


contains

  function XmlOptionItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsEntity)
      jresult => object
    class is (XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_jnew(object) result(jresult)
    class(XmlOptionItemsEntity), target :: object
    class(XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'XmlOptionItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_d754c93f(this, j_values)
    class(XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_e7e597b1(this, j_value)
    class(XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface_05defb4f(this, j_updatedValues)
    class(XmlOptionItemsEntity_jas_XmlOptionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function XmlOptionItemsEntity_jnew_0() result(this)
    class(XmlOptionItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlOptionItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'xmloptionitems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine XmlOptionItemsEntity_jm_insert_1(this, j_values)
    class(XmlOptionItemsEntity), target :: this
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

  recursive subroutine XmlOptionItemsEntity_jm_delete_1(this, j_value)
    class(XmlOptionItemsEntity), target :: this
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

  recursive function XmlOptionItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(XmlOptionItemsEntity), target :: this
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
    class(EntryData), pointer :: jtemp19
    class(EntryData), pointer :: jtemp20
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
        jtemp18 => j_stringBuffer%jm_append_1(XmlOptionItemData_jstatic_XML_FILE_STATUS())
        jtemp17 => jtemp18%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp19 => EntryData_jm_getInstance_0()
        jtemp16 => jtemp17%jm_append_1(XmlOptionItemData_jstatic_OPTION_XML_FILE())
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => EntryData_jm_getInstance_0()
        jtemp14 => jtemp15%jm_append_1(jtemp19%f_TIMECREATED)
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp12 => jtemp13%jm_append_1(jtemp20%f_LASTMODIFIED)
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp10 => jtemp11%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp9 => jtemp10%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => jtemp9%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function XmlOptionItemsEntity_jm_createTable_0(this) result(jresult)
    class(XmlOptionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine XmlOptionItemsEntity_jm_update_1(this, j_updatedValues)
    class(XmlOptionItemsEntity), target :: this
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

  recursive function XmlOptionItemsEntity_jm_dropTable_0(this) result(jresult)
    class(XmlOptionItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module XmlOptionItemsEntity_m

function XmlOptionItemsEntity_jnew_0_jext() result(this)
  use XmlOptionItemsEntity_m, only: JObject, XmlOptionItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => XmlOptionItemsEntity_jnew_0()
end function

