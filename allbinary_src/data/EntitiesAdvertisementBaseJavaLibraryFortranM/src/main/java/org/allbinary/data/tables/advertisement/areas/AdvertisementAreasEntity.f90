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
! package org.allbinary.data.tables.advertisement.areas
module AdvertisementAreasEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AdvertisementArea_m
  use AdvertisementAreaData_m
  use AdvertisementAreaInterface_m
  use AdvertisementCampaignData_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementAreasEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: AdvertisementAreasEntity
  contains
    procedure :: jm_delete_1 => AdvertisementAreasEntity_jm_delete_1
    procedure :: jm_get_1 => AdvertisementAreasEntity_jm_get_1
    procedure :: jm_get_2 => AdvertisementAreasEntity_jm_get_2
    procedure :: jm_createTableStatement_0 => AdvertisementAreasEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => AdvertisementAreasEntity_jm_createTable_0
    procedure :: jm_update_1 => AdvertisementAreasEntity_jm_update_1
    procedure :: jm_dropTable_0 => AdvertisementAreasEntity_jm_dropTable_0
    procedure :: jm_insert_1 => AdvertisementAreasEntity_jm_insert_1
  end type

  ! AdvertisementAreasEntity used as a AdvertisementAreasEntityInterface
  type, extends(AdvertisementAreasEntityInterface) :: AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface
    class(AdvertisementAreasEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_delete_1 => AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_c112d211
    procedure :: jm_get_1 => AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b70d7294
    procedure :: jm_get_2 => AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b70d7295
    procedure :: jm_update_1 => AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_df0c35af
    procedure :: jm_insert_1 => AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b082039f
  end type


contains

  function AdvertisementAreasEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreasEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreasEntity)
      jresult => object
    class is (AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_c45ebffe(object) result(jresult)
    class(AdvertisementAreasEntity), target :: object
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AdvertisementAreasEntity'
    jresult%jtarget => object
  end function

  recursive subroutine AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_c112d211(this, j_value)
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive function AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b70d7294(this, j_storeName) result(jresult)
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_get_1(j_storeName)
  end function

  recursive function AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b70d7295(this, j_storeName, j_advertisementAreaName) result(jresult)
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_advertisementAreaName
    class(AdvertisementAreaInterface), pointer :: jresult
    jresult => this%jtarget%jm_get_2(j_storeName, j_advertisementAreaName)
  end function

  recursive subroutine AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_df0c35af(this, j_updatedValues)
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine AdvertisementAreasEntity_jas_AdvertisementAreasEntityI_b082039f(this, j_values)
    class(AdvertisementAreasEntity_jas_AdvertisementAreasEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function AdvertisementAreasEntity_jnew_0() result(this)
    class(AdvertisementAreasEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdvertisementAreasEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'advertisements'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine AdvertisementAreasEntity_jm_delete_1(this, j_value)
    class(AdvertisementAreasEntity), target :: this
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
            associate (jstatic_N73471 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73471%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function AdvertisementAreasEntity_jm_get_1(this, j_storeName) result(jresult)
    class(AdvertisementAreasEntity), target :: this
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
            if (associated(j_hashMap)) then
                jdiscardBoolean = j_vector%jm_add_1(AdvertisementAreaInterface_jcast(AdvertisementArea_jnew_1(j_hashMap)))
            end if
            j_index = j_index + 1
        end do
        jresult => j_vector
        return
  end function

  recursive function AdvertisementAreasEntity_jm_get_2(this, j_storeName, j_advertisementAreaName) result(jresult)
    class(AdvertisementAreasEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_advertisementAreaName
    class(AdvertisementAreaInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(AdvertisementAreaData), pointer :: jtemp8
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
        jtemp8 => AdvertisementAreaData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp8%f_NAME, j_advertisementAreaName)
        j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if (associated(j_hashMap)) then
            jresult => AdvertisementAreaInterface_jcast(AdvertisementArea_jnew_1(j_hashMap))
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function AdvertisementAreasEntity_jm_createTableStatement_0(this) result(jresult)
    class(AdvertisementAreasEntity), target :: this
    character(len=:), allocatable :: jresult
    class(AdvertisementAreaData), pointer :: j_advertisementAreaData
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
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StoreFrontData), pointer :: jtemp25
    class(AdvertisementCampaignData), pointer :: jtemp26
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
        j_advertisementAreaData => AdvertisementAreaData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jtemp25 => StoreFrontData_jm_getInstance_0()
        jtemp24 => j_stringBuffer%jm_append_1(j_advertisementAreaData%f_NAME)
        jtemp23 => jtemp24%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp22 => jtemp23%jm_append_1(jtemp25%f_NAME)
        jtemp21 => jtemp22%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp20 => jtemp21%jm_append_1(j_advertisementAreaData%f_DESCRIPTION)
        jtemp19 => jtemp20%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp26 => AdvertisementCampaignData_jm_getInstance_0()
        jtemp18 => jtemp19%jm_append_1(j_advertisementAreaData%f_CONSTRAINTS)
        jtemp17 => jtemp18%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp27 => EntryData_jm_getInstance_0()
        jtemp16 => jtemp17%jm_append_1(jtemp26%f_NAME)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp28 => EntryData_jm_getInstance_0()
        jtemp14 => jtemp15%jm_append_1(jtemp27%f_TIMECREATED)
        jtemp13 => jtemp14%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp12 => jtemp13%jm_append_1(jtemp28%f_LASTMODIFIED)
        jtemp11 => jtemp12%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp10 => jtemp11%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp9 => jtemp10%jm_append_1(j_advertisementAreaData%f_NAME)
        jdiscardRef => jtemp9%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AdvertisementAreasEntity_jm_createTable_0(this) result(jresult)
    class(AdvertisementAreasEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        jresult = j_returnStr
        return
  end function

  recursive subroutine AdvertisementAreasEntity_jm_update_1(this, j_updatedValues)
    class(AdvertisementAreasEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(AdvertisementAreaData), pointer :: jtemp29
    class(AdvertisementAreaData), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp30 => AdvertisementAreaData_jm_getInstance_0()
        jtemp29 => AdvertisementAreaData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp29%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp30%f_NAME)), j_updatedValues)
  end subroutine

  recursive function AdvertisementAreasEntity_jm_dropTable_0(this) result(jresult)
    class(AdvertisementAreasEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine AdvertisementAreasEntity_jm_insert_1(this, j_values)
    class(AdvertisementAreasEntity), target :: this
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
end module AdvertisementAreasEntity_m

function AdvertisementAreasEntity_jnew_0_jext() result(this)
  use AdvertisementAreasEntity_m, only: JObject, AdvertisementAreasEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdvertisementAreasEntity_jnew_0()
end function

