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
! package org.allbinary.data.tables.category
module CategoryEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Category_m
  use CategoryData_m
  use CategoryFactoryInterface_m
  use InventoryDbInitInfo_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: CategoryEntity
  contains
    procedure :: jm_insert_1 => CategoryEntity_jm_insert_1
    procedure :: jm_delete_1 => CategoryEntity_jm_delete_1
    procedure :: jm_createTableStatement_0 => CategoryEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => CategoryEntity_jm_createTable_0
    procedure :: jm_update_1 => CategoryEntity_jm_update_1
    procedure :: jm_dropTable_0 => CategoryEntity_jm_dropTable_0
    procedure :: jm_insert_1b => CategoryEntity_jm_insert_1b
  end type

  ! CategoryEntity used as a CategoryEntityInterface
  type, extends(CategoryEntityInterface) :: CategoryEntity_jas_CategoryEntityInterface
    class(CategoryEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => CategoryEntity_jas_CategoryEntityInterface_jm_insert_1
    procedure :: jm_delete_1 => CategoryEntity_jas_CategoryEntityInterface_jm_delete_1
    procedure :: jm_update_1 => CategoryEntity_jas_CategoryEntityInterface_jm_update_1
    procedure :: jm_insert_1b => CategoryEntity_jas_CategoryEntityInterface_jm_insert_1b
  end type


contains

  function CategoryEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryEntity)
      jresult => object
    class is (CategoryEntity_jas_CategoryEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function CategoryEntity_jas_CategoryEntityInterface_jnew(object) result(jresult)
    class(CategoryEntity), target :: object
    class(CategoryEntity_jas_CategoryEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CategoryEntity'
    jresult%jtarget => object
  end function

  recursive subroutine CategoryEntity_jas_CategoryEntityInterface_jm_insert_1(this, j_values)
    class(CategoryEntity_jas_CategoryEntityInterface), target :: this
    class(Category), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine CategoryEntity_jas_CategoryEntityInterface_jm_delete_1(this, j_value)
    class(CategoryEntity_jas_CategoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine CategoryEntity_jas_CategoryEntityInterface_jm_update_1(this, j_updatedValues)
    class(CategoryEntity_jas_CategoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine CategoryEntity_jas_CategoryEntityInterface_jm_insert_1b(this, j_values)
    class(CategoryEntity_jas_CategoryEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1b(j_values)
  end subroutine

  recursive function CategoryEntity_jnew_1(j_categoryFactoryInterface) result(this)
    class(CategoryFactoryInterface), target, optional :: j_categoryFactoryInterface
    class(CategoryEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'categories'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive function CategoryEntity_jnew_0() result(this)
    class(CategoryEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'categories'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine CategoryEntity_jm_insert_1(this, j_category)
    class(CategoryEntity), target :: this
    class(Category), target, optional :: j_category
    class(BasicArrayList), pointer :: j_categoryVector
    class(BasicArrayList), pointer :: j_values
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
            j_categoryVector => j_category%jm_toVector_0()
            j_values => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_values%jm_add_1(j_categoryVector%jm_get_1(0))
            jdiscardBoolean = j_values%jm_add_1(j_categoryVector%jm_get_1(1))
            call this%AbSqlBean%jm_insert_1b(j_values)
            associate (jstatic_N74250 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74250%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine CategoryEntity_jm_delete_1(this, j_value)
    class(CategoryEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(CategoryData), pointer :: jtemp3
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
            jtemp3 => CategoryData_jm_getInstance_0()
            call this%AbSqlBean%jm_deleteWhere_2(jtemp3%f_NAME, j_value)
            associate (jstatic_N74635 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74635%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function CategoryEntity_jm_createTableStatement_0(this) result(jresult)
    class(CategoryEntity), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CategoryData), pointer :: jtemp6
    class(CategoryData), pointer :: jtemp7
    class(CategoryData), pointer :: jtemp8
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
        jtemp6 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp7 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_LEVEL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp8 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function CategoryEntity_jm_createTable_0(this) result(jresult)
    class(CategoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine CategoryEntity_jm_update_1(this, j_updatedValues)
    class(CategoryEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(CategoryData), pointer :: jtemp9
    class(CategoryData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => CategoryData_jm_getInstance_0()
        jtemp9 => CategoryData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp9%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp10%f_NAME)), j_updatedValues)
  end subroutine

  recursive function CategoryEntity_jm_dropTable_0(this) result(jresult)
    class(CategoryEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine CategoryEntity_jm_insert_1b(this, j_values)
    class(CategoryEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_insert_1b(j_values)
  end subroutine
end module CategoryEntity_m

function CategoryEntity_jnew_0_jext() result(this)
  use CategoryEntity_m, only: JObject, CategoryEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CategoryEntity_jnew_0()
end function

