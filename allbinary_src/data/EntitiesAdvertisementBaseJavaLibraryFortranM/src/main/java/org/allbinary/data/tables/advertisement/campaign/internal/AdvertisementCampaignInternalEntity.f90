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
! package org.allbinary.data.tables.advertisement.campaign.internal
module AdvertisementCampaignInternalEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AdvertisementCampaign_m
  use AdvertisementCampaignData_m
  use AdvertisementCampaignInterface_m
  use AdvertisementCampaigns_m
  use AdvertisementCampaignsInterface_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use TimeData_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementCampaignInternalEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: AdvertisementCampaignInternalEntity
  contains
    procedure :: jm_delete_1 => AdvertisementCampaignInternalEntity_jm_delete_1
    procedure :: jm_getCampaignsInStore_1 => AdvertisementCampaignInternalEntity_jm_getCampaignsInStore_1
    procedure :: jm_get_2 => AdvertisementCampaignInternalEntity_jm_get_2
    procedure :: jm_update_1 => AdvertisementCampaignInternalEntity_jm_update_1
    procedure :: jm_createTableStatement_0 => AdvertisementCampaignInternalEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => AdvertisementCampaignInternalEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => AdvertisementCampaignInternalEntity_jm_dropTable_0
    procedure :: jm_insert_1 => AdvertisementCampaignInternalEntity_jm_insert_1
  end type

  ! AdvertisementCampaignInternalEntity used as a AdvertisementCampaignInternalEntityInterface
  type, extends(AdvertisementCampaignInternalEntityInterface) :: AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011
    class(AdvertisementCampaignInternalEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_delete_1 => AdvertisementCampaignInternalEntity_jas_AdvertisementC_cceb0eeb
    procedure :: jm_update_1 => AdvertisementCampaignInternalEntity_jas_AdvertisementC_eae47289
    procedure :: jm_insert_1 => AdvertisementCampaignInternalEntity_jas_AdvertisementC_bc5a4079
  end type


contains

  function AdvertisementCampaignInternalEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignInternalEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignInternalEntity)
      jresult => object
    class is (AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011)
      jresult => object%jtarget
    end select
  end function

  function AdvertisementCampaignInternalEntity_jas_AdvertisementC_3fade464(object) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: object
    class(AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AdvertisementCampaignInternalEntity'
    jresult%jtarget => object
  end function

  recursive subroutine AdvertisementCampaignInternalEntity_jas_AdvertisementC_cceb0eeb(this, j_value)
    class(AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_delete_1(j_value)
  end subroutine

  recursive subroutine AdvertisementCampaignInternalEntity_jas_AdvertisementC_eae47289(this, j_updatedValues)
    class(AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive subroutine AdvertisementCampaignInternalEntity_jas_AdvertisementC_bc5a4079(this, j_values)
    class(AdvertisementCampaignInternalEntity_jas_AdvertisementC_732b1011), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function AdvertisementCampaignInternalEntity_jnew_0() result(this)
    class(AdvertisementCampaignInternalEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdvertisementCampaignInternalEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'adCampaignInternal'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine AdvertisementCampaignInternalEntity_jm_delete_1(this, j_value)
    class(AdvertisementCampaignInternalEntity), target :: this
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
            associate (jstatic_N73751 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73751%jm_contains_1(jtemp2%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function AdvertisementCampaignInternalEntity_jm_getCampaignsInStore_1(this, j_storeName) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(AdvertisementCampaignsInterface), pointer :: jresult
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
                jdiscardBoolean = j_vector%jm_add_1(AdvertisementCampaignInterface_jcast(AdvertisementCampaign_jnew_1(j_hashMap)))
            end if
            j_index = j_index + 1
        end do
        jresult => AdvertisementCampaignsInterface_jcast(AdvertisementCampaigns_jnew_1(j_vector))
        return
  end function

  recursive function AdvertisementCampaignInternalEntity_jm_get_2(this, j_storeName, j_name) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_name
    class(AdvertisementCampaignInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(AdvertisementCampaignData), pointer :: jtemp8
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
        jtemp8 => AdvertisementCampaignData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp8%f_NAME, j_name)
        j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if (associated(j_hashMap)) then
            jresult => AdvertisementCampaignInterface_jcast(AdvertisementCampaign_jnew_1(j_hashMap))
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive subroutine AdvertisementCampaignInternalEntity_jm_update_1(this, j_updatedValues)
    class(AdvertisementCampaignInternalEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(EntryData), pointer :: jtemp9
    class(EntryData), pointer :: jtemp10
    class(EntryData), pointer :: jtemp11
    class(EntryData), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => EntryData_jm_getInstance_0()
        jtemp11 => jtemp12%jm_getInstance_0()
        jtemp10 => EntryData_jm_getInstance_0()
        jtemp9 => jtemp10%jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp9%f_ID, JR_toString(j_updatedValues%jm_get_1(jtemp11%f_ID)), j_updatedValues)
  end subroutine

  recursive function AdvertisementCampaignInternalEntity_jm_createTableStatement_0(this) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(AdvertisementCampaignData), pointer :: j_advertisementCampaignData
    class(StringMaker), pointer :: j_stringBuffer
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
    class(StoreFrontData), pointer :: jtemp34
    class(TimeData), pointer :: jtemp35
    class(TimeData), pointer :: jtemp36
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => EntryData_jm_getInstance_0()
        j_entryData => jtemp13%jm_getInstance_0()
        j_advertisementCampaignData => AdvertisementCampaignData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getTableName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jtemp34 => StoreFrontData_jm_getInstance_0()
        jtemp33 => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp31 => jtemp32%jm_append_1(jtemp34%f_NAME)
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp29 => jtemp30%jm_append_1(j_advertisementCampaignData%f_NAME)
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(j_advertisementCampaignData%f_DESCRIPTION)
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp35 => TimeData_jm_getInstance_0()
        jtemp25 => jtemp26%jm_append_1(j_advertisementCampaignData%f_CONFIG)
        jtemp24 => jtemp25%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp36 => TimeData_jm_getInstance_0()
        jtemp23 => jtemp24%jm_append_1(jtemp35%f_START)
        jtemp22 => jtemp23%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp21 => jtemp22%jm_append_1(jtemp36%f_END)
        jtemp20 => jtemp21%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp19 => jtemp20%jm_append_1(j_entryData%f_TIMECREATED)
        jtemp18 => jtemp19%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp17 => jtemp18%jm_append_1(j_entryData%f_LASTMODIFIED)
        jtemp16 => jtemp17%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp15 => jtemp16%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp14 => jtemp15%jm_append_1(j_entryData%f_ID)
        jdiscardRef => jtemp14%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AdvertisementCampaignInternalEntity_jm_createTable_0(this) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_returnStr
        j_returnStr = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        jresult = j_returnStr
        return
  end function

  recursive function AdvertisementCampaignInternalEntity_jm_dropTable_0(this) result(jresult)
    class(AdvertisementCampaignInternalEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine AdvertisementCampaignInternalEntity_jm_insert_1(this, j_values)
    class(AdvertisementCampaignInternalEntity), target :: this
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
end module AdvertisementCampaignInternalEntity_m

function AdvertisementCampaignInternalEntity_jnew_0_jext() result(this)
  use AdvertisementCampaignInternalEntity_m, only: JObject, AdvertisementCampaignInternalEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdvertisementCampaignInternalEntity_jnew_0()
end function

