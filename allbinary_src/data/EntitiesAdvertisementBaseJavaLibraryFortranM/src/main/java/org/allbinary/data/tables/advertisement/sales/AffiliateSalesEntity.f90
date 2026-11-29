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
! package org.allbinary.data.tables.advertisement.sales
module AffiliateSalesEntity_m
  use JR_m
  use HashMap_m
  use DynamicObjectData_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use GroupData_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use BasicArrayList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AffiliateSalesEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: AffiliateSalesEntity
  contains
    procedure :: jm_delete_1 => AffiliateSalesEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => AffiliateSalesEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => AffiliateSalesEntity_jm_createTable_0
    procedure :: jm_update_1 => AffiliateSalesEntity_jm_update_1
    procedure :: jm_dropTable_0 => AffiliateSalesEntity_jm_dropTable_0
    procedure :: jm_insert_1 => AffiliateSalesEntity_jm_insert_1
  end type

  ! AffiliateSalesEntity used as a AffiliateSalesEntityInterface
  type, extends(AffiliateSalesEntityInterface) :: AffiliateSalesEntity_jas_AffiliateSalesEntityInterface
    class(AffiliateSalesEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_delete_1 => AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_77df8951
    procedure :: jm_update_1 => AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_95d8ecef
    procedure :: jm_insert_1 => AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_674ebadf
  end type


contains

  function AffiliateSalesEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AffiliateSalesEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AffiliateSalesEntity)
      jresult => object
    class is (AffiliateSalesEntity_jas_AffiliateSalesEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_jnew(object) result(jresult)
    class(AffiliateSalesEntity), target :: object
    class(AffiliateSalesEntity_jas_AffiliateSalesEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AffiliateSalesEntity'
    jresult%jtarget => object
  end function

  recursive subroutine AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_77df8951(this, j_value)
    class(AffiliateSalesEntity_jas_AffiliateSalesEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_95d8ecef(this, j_updatedValues)
    class(AffiliateSalesEntity_jas_AffiliateSalesEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine AffiliateSalesEntity_jas_AffiliateSalesEntityInterface_674ebadf(this, j_values)
    class(AffiliateSalesEntity_jas_AffiliateSalesEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function AffiliateSalesEntity_jnew_0() result(this)
    class(AffiliateSalesEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AffiliateSalesEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'affiliate'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine AffiliateSalesEntity_jm_delete_1(this, j_value)
    class(AffiliateSalesEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(StoreFrontData), pointer :: jtemp1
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
            jtemp1 => StoreFrontData_jm_getInstance_0()
            call this%AbSqlBean%jm_deleteWhere_2(jtemp1%f_NAME, j_value)
            associate (jstatic_N72186 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72186%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function AffiliateSalesEntity_jm_createTableStatement_0(this) result(jresult)
    class(AffiliateSalesEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp4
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
    class(StoreFrontData), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_entryData => EntryData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jtemp18 => StoreFrontData_jm_getInstance_0()
        jtemp17 => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jtemp16 => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp15 => jtemp16%jm_append_1(jtemp18%f_NAME)
        jtemp14 => jtemp15%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp13 => jtemp14%jm_append_1(GroupData_jstatic_NAME())
        jtemp12 => jtemp13%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => jtemp12%jm_append_1(DynamicObjectData_jstatic_NAME())
        jtemp10 => jtemp11%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp9 => jtemp10%jm_append_1(j_entryData%f_TIMECREATED)
        jtemp8 => jtemp9%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp7 => jtemp8%jm_append_1(j_entryData%f_LASTMODIFIED)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp5 => jtemp6%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp4 => jtemp5%jm_append_1(j_entryData%f_ID)
        jdiscardRef => jtemp4%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AffiliateSalesEntity_jm_createTable_0(this) result(jresult)
    class(AffiliateSalesEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        jresult = j_returnStr
        return
  end function

  recursive subroutine AffiliateSalesEntity_jm_update_1(this, j_updatedValues)
    class(AffiliateSalesEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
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
        jtemp20 => EntryData_jm_getInstance_0()
        jtemp19 => EntryData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp19%f_ID, JR_toString(j_updatedValues%jm_get_1(jtemp20%f_ID)), j_updatedValues)
  end subroutine

  recursive function AffiliateSalesEntity_jm_dropTable_0(this) result(jresult)
    class(AffiliateSalesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine AffiliateSalesEntity_jm_insert_1(this, j_values)
    class(AffiliateSalesEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_insert_1(j_values)
  end subroutine
end module AffiliateSalesEntity_m

function AffiliateSalesEntity_jnew_0_jext() result(this)
  use AffiliateSalesEntity_m, only: JObject, AffiliateSalesEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AffiliateSalesEntity_jnew_0()
end function

