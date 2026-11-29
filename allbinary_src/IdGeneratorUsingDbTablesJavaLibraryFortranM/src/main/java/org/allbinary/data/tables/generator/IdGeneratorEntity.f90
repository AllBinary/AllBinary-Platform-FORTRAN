! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.data.tables.generator
module IdGeneratorEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use Long_m
  use IdGeneratorEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: IdGeneratorEntity
    character(len=:), allocatable :: f_tableData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VALUE
  contains
    procedure :: jm_get_1 => IdGeneratorEntity_jm_get_1
    procedure :: jm_insert_1 => IdGeneratorEntity_jm_insert_1
    procedure :: jm_delete_1 => IdGeneratorEntity_jm_delete_1
    procedure :: jm_update_2 => IdGeneratorEntity_jm_update_2
    procedure :: jm_update_1 => IdGeneratorEntity_jm_update_1
    procedure :: jm_createTable_0 => IdGeneratorEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => IdGeneratorEntity_jm_dropTable_0
    procedure :: jm_deleteWhere_2 => IdGeneratorEntity_jm_deleteWhere_2
  end type

  ! IdGeneratorEntity used as a IdGeneratorEntityInterface
  type, extends(IdGeneratorEntityInterface) :: IdGeneratorEntity_jas_IdGeneratorEntityInterface
    class(IdGeneratorEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_get_1 => IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_get_1
    procedure :: jm_insert_1 => IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_insert_1
    procedure :: jm_update_1 => IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_update_1
    procedure :: jm_deleteWhere_2 => IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_de_3d72d12d
  end type


contains

  function IdGeneratorEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IdGeneratorEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IdGeneratorEntity)
      jresult => object
    class is (IdGeneratorEntity_jas_IdGeneratorEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function IdGeneratorEntity_jas_IdGeneratorEntityInterface_jnew(object) result(jresult)
    class(IdGeneratorEntity), target :: object
    class(IdGeneratorEntity_jas_IdGeneratorEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'IdGeneratorEntity'
    jresult%jtarget => object
  end function

  recursive function IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_get_1(this, j_name) result(jresult)
    class(IdGeneratorEntity_jas_IdGeneratorEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    integer(8) :: jresult
    jresult = this%jtarget%jm_get_1(j_name)
  end function

  recursive subroutine IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_insert_1(this, j_values)
    class(IdGeneratorEntity_jas_IdGeneratorEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_update_1(this, j_updatedValues)
    class(IdGeneratorEntity_jas_IdGeneratorEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine IdGeneratorEntity_jas_IdGeneratorEntityInterface_jm_de_3d72d12d(this, j_key, j_value)
    class(IdGeneratorEntity_jas_IdGeneratorEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_deleteWhere_2(j_key, j_value)
  end subroutine

  recursive function IdGeneratorEntity_jnew_0() result(this)
    class(IdGeneratorEntity), pointer :: this
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'IdGeneratorEntity'
    this%f_tableName = ''
    this%f_tableData = ''
    this%f_NAME = ''
    this%f_VALUE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'idgenerator'
    
    this%f_NAME = 'NAME'
    this%f_VALUE = 'VALUE'
        continue ! super()
        jtemp11 => StringMaker_jnew_0()
        jtemp10 => jtemp11%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp9 => jtemp10%jm_append_1(this%f_tableName)
        jtemp8 => jtemp9%jm_append_1(this%f_sqlStrings%f_START)
        jtemp7 => jtemp8%jm_append_1(this%f_NAME)
        jtemp6 => jtemp7%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp5 => jtemp6%jm_append_1(this%f_VALUE)
        jtemp4 => jtemp5%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp3 => jtemp4%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp2 => jtemp3%jm_append_1(this%f_NAME)
        jtemp1 => jtemp2%jm_append_1(this%f_sqlStrings%f_END)
        this%f_tableData = jtemp1%jm_toString_0()
        call this%AbSqlBean%jm_setTableName_1(this%f_tableName)
  end function

  recursive function IdGeneratorEntity_jm_get_1(this, j_name) result(jresult)
    class(IdGeneratorEntity), target :: this
    character(len=*), intent(in) :: j_name
    integer(8) :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_value
    class(StdUtil), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp12%jm_createHashMap_0()
        jdiscardRef => j_keysAndValues%jm_put_2(this%f_NAME, j_name)
        j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if ((JR_compareTo(JR_toString(j_hashMap%jm_get_1(this%f_NAME)), j_name) /= 0)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_value = JR_toString(j_hashMap%jm_get_1(this%f_VALUE))
        jresult = Long_jm_parseLong_1(j_value)
        return
  end function

  recursive subroutine IdGeneratorEntity_jm_insert_1(this, j_values)
    class(IdGeneratorEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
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
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
  end subroutine

  recursive subroutine IdGeneratorEntity_jm_delete_1(this, j_value)
    class(IdGeneratorEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_deleteWhere_2(this%f_NAME, j_value)
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
  end subroutine

  recursive subroutine IdGeneratorEntity_jm_update_2(this, j_name, j_value)
    class(IdGeneratorEntity), target :: this
    character(len=*), intent(in) :: j_name
    integer(8), value :: j_value
    class(HashMap), pointer :: j_map
    class(StdUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => StdUtil_jm_getInstance_0()
        j_map => jtemp13%jm_createHashMap_0()
        jdiscardRef => j_map%jm_put_2(this%f_NAME, j_name)
        jdiscardRef => j_map%jm_put_2(this%f_VALUE, JR_toString(j_value))
        call this%jm_update_1(j_map)
  end subroutine

  recursive subroutine IdGeneratorEntity_jm_update_1(this, j_hashMap)
    class(IdGeneratorEntity), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbSqlBean%jm_updateWhere_3(this%f_NAME, JR_toString(j_hashMap%jm_get_1(this%f_NAME)), j_hashMap)
  end subroutine

  recursive function IdGeneratorEntity_jm_createTable_0(this) result(jresult)
    class(IdGeneratorEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_createTable_1(this%f_tableData)
        jresult = j_returnStr
        return
  end function

  recursive function IdGeneratorEntity_jm_dropTable_0(this) result(jresult)
    class(IdGeneratorEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine IdGeneratorEntity_jm_deleteWhere_2(this, j_key, j_value)
    class(IdGeneratorEntity), target :: this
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
end module IdGeneratorEntity_m

function IdGeneratorEntity_jnew_0_jext() result(this)
  use IdGeneratorEntity_m, only: JObject, IdGeneratorEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => IdGeneratorEntity_jnew_0()
end function

