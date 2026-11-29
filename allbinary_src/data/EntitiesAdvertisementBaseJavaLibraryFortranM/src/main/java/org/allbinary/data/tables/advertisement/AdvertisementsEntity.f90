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
! package org.allbinary.data.tables.advertisement
module AdvertisementsEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DynamicObjectData_m
  use AdvertisementData_m
  use AdvertisementInterface_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementsEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: AdvertisementsEntity
    character(len=:), allocatable :: f__INDEX
  contains
    procedure :: jm_delete_1 => AdvertisementsEntity_jm_delete_1
    procedure :: jm_get_1 => AdvertisementsEntity_jm_get_1
    procedure :: jm_get_2 => AdvertisementsEntity_jm_get_2
    procedure :: jm_createTableStatement_0 => AdvertisementsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => AdvertisementsEntity_jm_createTable_0
    procedure :: jm_update_1 => AdvertisementsEntity_jm_update_1
    procedure :: jm_dropTable_0 => AdvertisementsEntity_jm_dropTable_0
    procedure :: jm_insert_1 => AdvertisementsEntity_jm_insert_1
  end type

  ! AdvertisementsEntity used as a AdvertisementsEntityInterface
  type, extends(AdvertisementsEntityInterface) :: AdvertisementsEntity_jas_AdvertisementsEntityInterface
    class(AdvertisementsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_delete_1 => AdvertisementsEntity_jas_AdvertisementsEntityInterface_a0ae3671
    procedure :: jm_update_1 => AdvertisementsEntity_jas_AdvertisementsEntityInterface_bea79a0f
    procedure :: jm_insert_1 => AdvertisementsEntity_jas_AdvertisementsEntityInterface_901d67ff
  end type


contains

  function AdvertisementsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementsEntity)
      jresult => object
    class is (AdvertisementsEntity_jas_AdvertisementsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function AdvertisementsEntity_jas_AdvertisementsEntityInterface_jnew(object) result(jresult)
    class(AdvertisementsEntity), target :: object
    class(AdvertisementsEntity_jas_AdvertisementsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AdvertisementsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine AdvertisementsEntity_jas_AdvertisementsEntityInterface_a0ae3671(this, j_value)
    class(AdvertisementsEntity_jas_AdvertisementsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine AdvertisementsEntity_jas_AdvertisementsEntityInterface_bea79a0f(this, j_updatedValues)
    class(AdvertisementsEntity_jas_AdvertisementsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine AdvertisementsEntity_jas_AdvertisementsEntityInterface_901d67ff(this, j_values)
    class(AdvertisementsEntity_jas_AdvertisementsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function AdvertisementsEntity_jnew_0() result(this)
    class(AdvertisementsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdvertisementsEntity'
    this%f_tableName = ''
    this%f__INDEX = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'advertisements'
    this%f__INDEX = '_index'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine AdvertisementsEntity_jm_delete_1(this, j_value)
    class(AdvertisementsEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(EntryData), pointer :: jtemp1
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
            jtemp1 => EntryData_jm_getInstance_0()
            call this%AbSqlBean%jm_deleteWhere_2(jtemp1%f_ID, j_value)
            associate (jstatic_N73584 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73584%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function AdvertisementsEntity_jm_get_1(this, j_storeName) result(jresult)
    class(AdvertisementsEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_hashMapVector
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(HashMap), pointer :: j_hashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp4
    class(StoreFrontData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp4%jm_createHashMap_0()
        jtemp5 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp5%f_NAME, j_storeName)
        j_hashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
        j_vector => BasicArrayListD_jnew_0()
        j_size = j_hashMapVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_hashMap => HashMap_jcast(j_hashMapVector%jm_get_1(j_index))
            j_index = j_index + 1
        end do
        jresult => j_vector
        return
  end function

  recursive function AdvertisementsEntity_jm_get_2(this, j_storeName, j_advertismentName) result(jresult)
    class(AdvertisementsEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_advertismentName
    class(AdvertisementInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(AdvertisementData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp6%jm_createHashMap_0()
        jtemp7 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp7%f_NAME, j_storeName)
        jtemp8 => AdvertisementData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp8%f_NAME, j_advertismentName)
        j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        jresult => null()
        return
  end function

  recursive function AdvertisementsEntity_jm_createTableStatement_0(this) result(jresult)
    class(AdvertisementsEntity), target :: this
    character(len=:), allocatable :: jresult
    class(AdvertisementData), pointer :: j_advertisementData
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
    class(StoreFrontData), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(EntryData), pointer :: jtemp28
    class(EntryData), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_advertisementData => AdvertisementData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp18 => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jtemp17 => jtemp18%jm_append_1(this%f_sqlStrings%f_START)
        jtemp16 => jtemp17%jm_append_1(j_advertisementData%f_NAME)
        jtemp15 => jtemp16%jm_append_1(this%f__INDEX)
        jtemp14 => jtemp15%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp19 => StoreFrontData_jm_getInstance_0()
        jtemp13 => jtemp14%jm_append_1(j_advertisementData%f_NAME)
        jtemp12 => jtemp13%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => jtemp12%jm_append_1(jtemp19%f_NAME)
        jtemp10 => jtemp11%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp9 => jtemp10%jm_append_1(j_advertisementData%f_DESCRIPTION)
        jdiscardRef => jtemp9%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp28 => EntryData_jm_getInstance_0()
        jtemp27 => j_stringBuffer%jm_append_1(DynamicObjectData_jstatic_NAME())
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp29 => EntryData_jm_getInstance_0()
        jtemp25 => jtemp26%jm_append_1(jtemp28%f_TIMECREATED)
        jtemp24 => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp23 => jtemp24%jm_append_1(jtemp29%f_LASTMODIFIED)
        jtemp22 => jtemp23%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp21 => jtemp22%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp20 => jtemp21%jm_append_1(j_advertisementData%f_NAME)
        jdiscardRef => jtemp20%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AdvertisementsEntity_jm_createTable_0(this) result(jresult)
    class(AdvertisementsEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        jresult = j_returnStr
        return
  end function

  recursive subroutine AdvertisementsEntity_jm_update_1(this, j_updatedValues)
    class(AdvertisementsEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(EntryData), pointer :: jtemp30
    class(EntryData), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp31 => EntryData_jm_getInstance_0()
        jtemp30 => EntryData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp30%f_ID, JR_toString(j_updatedValues%jm_get_1(jtemp31%f_ID)), j_updatedValues)
  end subroutine

  recursive function AdvertisementsEntity_jm_dropTable_0(this) result(jresult)
    class(AdvertisementsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine AdvertisementsEntity_jm_insert_1(this, j_values)
    class(AdvertisementsEntity), target :: this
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
end module AdvertisementsEntity_m

function AdvertisementsEntity_jnew_0_jext() result(this)
  use AdvertisementsEntity_m, only: JObject, AdvertisementsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdvertisementsEntity_jnew_0()
end function

