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
! package org.allbinary.data.tables.staticpages
module StaticPagesEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontData_m
  use StaticPagesDbInitInfo_m
  use BasicItemData_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use SearchData_m
  use StringMaker_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StaticPagesEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: StaticPagesEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
    character(len=:), allocatable :: f_TABLENAME
  contains
    procedure :: jm_insert_1 => StaticPagesEntity_jm_insert_1
    procedure :: jm_getFile_2 => StaticPagesEntity_jm_getFile_2
    procedure :: jm_delete_1 => StaticPagesEntity_jm_delete_1
    procedure :: jm_dropTable_0 => StaticPagesEntity_jm_dropTable_0
    procedure :: jm_update_1 => StaticPagesEntity_jm_update_1
    procedure :: jm_createTableStatement_0 => StaticPagesEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => StaticPagesEntity_jm_createTable_0
  end type

  ! StaticPagesEntity used as a StaticPagesEntityInterface
  type, extends(StaticPagesEntityInterface) :: StaticPagesEntity_jas_StaticPagesEntityInterface
    class(StaticPagesEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => StaticPagesEntity_jas_StaticPagesEntityInterface_jm_insert_1
    procedure :: jm_getFile_2 => StaticPagesEntity_jas_StaticPagesEntityInterface_jm_getFile_2
    procedure :: jm_delete_1 => StaticPagesEntity_jas_StaticPagesEntityInterface_jm_delete_1
    procedure :: jm_update_1 => StaticPagesEntity_jas_StaticPagesEntityInterface_jm_update_1
  end type


contains

  function StaticPagesEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesEntity)
      jresult => object
    class is (StaticPagesEntity_jas_StaticPagesEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function StaticPagesEntity_jas_StaticPagesEntityInterface_jnew(object) result(jresult)
    class(StaticPagesEntity), target :: object
    class(StaticPagesEntity_jas_StaticPagesEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StaticPagesEntity'
    jresult%jtarget => object
  end function

  recursive subroutine StaticPagesEntity_jas_StaticPagesEntityInterface_jm_insert_1(this, j_values)
    class(StaticPagesEntity_jas_StaticPagesEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function StaticPagesEntity_jas_StaticPagesEntityInterface_jm_getFile_2(this, j_store, j_keywords) result(jresult)
    class(StaticPagesEntity_jas_StaticPagesEntityInterface), target :: this
    character(len=*), intent(in) :: j_store
    character(len=*), intent(in) :: j_keywords
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getFile_2(j_store, j_keywords)
  end function

  recursive subroutine StaticPagesEntity_jas_StaticPagesEntityInterface_jm_delete_1(this, j_value)
    class(StaticPagesEntity_jas_StaticPagesEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine StaticPagesEntity_jas_StaticPagesEntityInterface_jm_update_1(this, j_updatedValues)
    class(StaticPagesEntity_jas_StaticPagesEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function StaticPagesEntity_jnew_0() result(this)
    class(StaticPagesEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StaticPagesEntity'
    this%f_TABLENAME = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_TABLENAME = 'staticpages'
        continue ! super()
        call this%jm_setTableName_1(this%f_TABLENAME)
  end function

  recursive subroutine StaticPagesEntity_jm_insert_1(this, j_values)
    class(StaticPagesEntity), target :: this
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
            associate (jstatic_N73379 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73379%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive function StaticPagesEntity_jm_getFile_2(this, j_store, j_keywords) result(jresult)
    class(StaticPagesEntity), target :: this
    character(len=*), intent(in) :: j_store
    character(len=*), intent(in) :: j_keywords
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: j_whereHashMap
    character(len=:), allocatable :: j_file
    class(StdUtil), pointer :: jtemp3
    class(StoreFrontData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_whereHashMap => jtemp3%jm_createHashMap_0()
        jtemp4 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_whereHashMap%jm_put_2(jtemp4%f_NAME, j_store)
        jdiscardRef => j_whereHashMap%jm_put_2(this%f_basicItemData%f_KEYWORDS, j_keywords)
        j_file = this%AbSqlBean%jm_getField_2(j_whereHashMap, SearchData_jstatic_PAGE())
        jresult = j_file
        return
  end function

  recursive subroutine StaticPagesEntity_jm_delete_1(this, j_keywords)
    class(StaticPagesEntity), target :: this
    character(len=*), intent(in) :: j_keywords
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_deleteWhere_2(this%f_basicItemData%f_KEYWORDS, j_keywords)
  end subroutine

  recursive function StaticPagesEntity_jm_dropTable_0(this) result(jresult)
    class(StaticPagesEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_dropTable_0()
        jresult = j_returnStr
        return
  end function

  recursive subroutine StaticPagesEntity_jm_update_1(this, j_updatedValues)
    class(StaticPagesEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_updateWhere_3(this%f_basicItemData%f_KEYWORDS, JR_toString(j_updatedValues%jm_get_1(this%f_basicItemData%f_KEYWORDS)), j_updatedValues)
  end subroutine

  recursive function StaticPagesEntity_jm_createTableStatement_0(this) result(jresult)
    class(StaticPagesEntity), target :: this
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
    class(StoreFrontData), pointer :: jtemp18
    class(StoreFrontData), pointer :: jtemp19
    class(CommonSeps), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp17 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp18 => StoreFrontData_jm_getInstance_0()
        jtemp16 => jtemp17%jm_append_1(this%f_TABLENAME)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlStrings%f_START)
        jtemp14 => jtemp15%jm_append_1(jtemp18%f_NAME)
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_SIXTY_CHAR_COLUMN_NOT_NULL)
        jtemp12 => jtemp13%jm_append_1(this%f_basicItemData%f_KEYWORDS)
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp10 => jtemp11%jm_append_1(SearchData_jstatic_PAGE())
        jtemp19 => StoreFrontData_jm_getInstance_0()
        jtemp9 => jtemp10%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => CommonSeps_jm_getInstance_0()
        jtemp8 => jtemp9%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp7 => jtemp8%jm_append_1(jtemp19%f_NAME)
        jtemp6 => jtemp7%jm_append_1(jtemp20%f_COMMA_SEP)
        jtemp5 => jtemp6%jm_append_1(this%f_basicItemData%f_KEYWORDS)
        jdiscardRef => jtemp5%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function StaticPagesEntity_jm_createTable_0(this) result(jresult)
    class(StaticPagesEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function
end module StaticPagesEntity_m

function StaticPagesEntity_jnew_0_jext() result(this)
  use StaticPagesEntity_m, only: JObject, StaticPagesEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StaticPagesEntity_jnew_0()
end function

