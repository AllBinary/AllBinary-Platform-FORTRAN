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
! package org.allbinary.data.tables.user.commerce.inventory.order
module OrderItemsEntity_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use HistoryDbInitInfo_m
  use StdUtil_m
  use UserData_m
  use ShippingAddressData_m
  use BasketInterface_m
  use BasketReview_m
  use BasicItemData_m
  use Item_m
  use ItemInterface_m
  use OrderData_m
  use OrderHistoryData_m
  use OrderInterface_m
  use ShippingMethodData_m
  use OrderItemIdGenerator_m
  use TableDataFactory_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use LogUtil_m
  use AbSqlBean_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use OrderItemsEntityInterface_m
  use Integer_m
  use Money_m
  implicit none

  type, extends(AbSqlBean) :: OrderItemsEntity
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_insert_2 => OrderItemsEntity_jm_insert_2
    procedure :: jm_setStatus_3 => OrderItemsEntity_jm_setStatus_3
    procedure :: jm_isEverythingShipped_1 => OrderItemsEntity_jm_isEverythingShipped_1
    procedure :: jm_getBasketReview_1 => OrderItemsEntity_jm_getBasketReview_1
    procedure :: jm_createTableStatement_0 => OrderItemsEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => OrderItemsEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => OrderItemsEntity_jm_dropTable_0
    procedure :: jm_insert_1 => OrderItemsEntity_jm_insert_1
  end type

  ! OrderItemsEntity used as a OrderItemsEntityInterface
  type, extends(OrderItemsEntityInterface) :: OrderItemsEntity_jas_OrderItemsEntityInterface
    class(OrderItemsEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_2 => OrderItemsEntity_jas_OrderItemsEntityInterface_jm_insert_2
    procedure :: jm_setStatus_3 => OrderItemsEntity_jas_OrderItemsEntityInterface_jm_setStatus_3
    procedure :: jm_isEverythingShipped_1 => OrderItemsEntity_jas_OrderItemsEntityInterface_jm_isEv_200d04f4
    procedure :: jm_getBasketReview_1 => OrderItemsEntity_jas_OrderItemsEntityInterface_jm_getB_a75ab792
    procedure :: jm_insert_1 => OrderItemsEntity_jas_OrderItemsEntityInterface_jm_insert_1
  end type


contains

  function OrderItemsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemsEntity)
      jresult => object
    class is (OrderItemsEntity_jas_OrderItemsEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function OrderItemsEntity_jas_OrderItemsEntityInterface_jnew(object) result(jresult)
    class(OrderItemsEntity), target :: object
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'OrderItemsEntity'
    jresult%jtarget => object
  end function

  recursive subroutine OrderItemsEntity_jas_OrderItemsEntityInterface_jm_insert_2(this, j_userName, j_order)
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(OrderInterface), target, optional :: j_order
    call this%jtarget%jm_insert_2(j_userName, j_order)
  end subroutine

  recursive subroutine OrderItemsEntity_jas_OrderItemsEntityInterface_jm_setStatus_3(this, j_orderId, j_groupId, j_status)
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_groupId
    character(len=*), intent(in) :: j_status
    call this%jtarget%jm_setStatus_3(j_orderId, j_groupId, j_status)
  end subroutine

  recursive function OrderItemsEntity_jas_OrderItemsEntityInterface_jm_isEv_200d04f4(this, j_orderId) result(jresult)
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    logical :: jresult
    jresult = this%jtarget%jm_isEverythingShipped_1(j_orderId)
  end function

  recursive function OrderItemsEntity_jas_OrderItemsEntityInterface_jm_getB_a75ab792(this, j_orderId) result(jresult)
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderId
    class(BasketReview), pointer :: jresult
    jresult => this%jtarget%jm_getBasketReview_1(j_orderId)
  end function

  recursive subroutine OrderItemsEntity_jas_OrderItemsEntityInterface_jm_insert_1(this, j_values)
    class(OrderItemsEntity_jas_OrderItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive function OrderItemsEntity_jnew_0() result(this)
    class(OrderItemsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderItemsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    this%f_tableName = 'orderitems'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine OrderItemsEntity_jm_insert_2(this, j_userName, j_order)
    class(OrderItemsEntity), target :: this
    character(len=*), intent(in) :: j_userName
    class(OrderInterface), target, optional :: j_order
    class(BasicArrayList), pointer :: j_vector
    class(BasketInterface), pointer :: j_basket
    class(JObject), pointer :: j_items
    character(len=:), allocatable :: j_ZERO_STRING
    character(len=:), allocatable :: j_EMPTY_STRING
    class(InventoryEntity), pointer :: j_inventoryEntity
    type(JRef), allocatable :: j_itemsArray(:)
    integer(4) :: j_itemsSize
    character(len=:), allocatable :: j_item
    class(ItemInterface), pointer :: j_itemInterface
    integer(4) :: j_i
    class(TableDataFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(InventoryEntityFactory), pointer :: jtemp3
    class(OrderItemIdGenerator), pointer :: jtemp4
    class(TableDataFactory), pointer :: jtemp5
    integer(4) :: jtemp6
    class(Money), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        continue ! try
            j_basket => j_order%jm_getBasket_0()
            j_items => j_basket%jm_getIds_0()
            jtemp1 => TableDataFactory_jm_getInstance_0()
            j_ZERO_STRING = jtemp1%f_ZERO_STRING
            jtemp2 => StringUtil_jm_getInstance_0()
            j_EMPTY_STRING = jtemp2%f_EMPTY_STRING
            jtemp3 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntity => jtemp3%jm_getInventoryEntityInstance_0()
            j_itemsArray = j_items%jm_toArray_0()
            j_itemsSize = size(j_itemsArray, 1)
            j_i = 0
            do while ((j_i < j_itemsSize))
                j_item = JR_toString(j_itemsArray((j_i) + 1)%v)
                j_itemInterface => j_inventoryEntity%jm_getItem_1(j_item)
                j_vector => BasicArrayListD_jnew_0()
                jtemp4 => OrderItemIdGenerator_jnew_0()
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp4%jm_getNext_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getId_0()))
                jtemp5 => TableDataFactory_jm_getInstance_0()
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp5%f_INTEGER_MAX_VALUE_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_userName))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_order%jm_getStoreName_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getId_0()))
                jtemp6 = j_basket%jm_getNumberOf_1(j_item)
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(JR_toString(jtemp6)))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getNewOrUsed_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getSummary_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getDistributor_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getIdUsedByDistributor_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getProducedBy_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getProductionDate_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getStartProductionDate_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getDescription_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getKeywords_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getCategory_0()))
                jdiscardBoolean = j_vector%jm_add_1(j_itemInterface%jm_getType_0())
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getSmallImage_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getMediumImage_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getLargeImage_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getWeight_0()))
                jtemp7 => j_itemInterface%jm_getPrice_0()
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp7%jm_toString_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getComment_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getCustoms_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_itemInterface%jm_getDownloads_0()))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_EMPTY_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO_STRING))
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_ZERO_STRING))
                call this%jm_insert_1(j_vector)
                j_i = j_i + 1
            end do
            associate (jstatic_N81343 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81343%jm_contains_1(jtemp8%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Command Success Added: ' // JR_intString(j_items%jm_size_0())), this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine OrderItemsEntity_jm_setStatus_3(this, j_orderId, j_groupId, j_status)
    class(OrderItemsEntity), target :: this
    character(len=*), intent(in) :: j_orderId
    character(len=*), intent(in) :: j_groupId
    character(len=*), intent(in) :: j_status
    class(HashMap), pointer :: j_whereHashMap
    class(HashMap), pointer :: j_updateHashMap
    class(StdUtil), pointer :: jtemp10
    class(StdUtil), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp10 => StdUtil_jm_getInstance_0()
            j_whereHashMap => jtemp10%jm_createHashMap_0()
            jtemp11 => StdUtil_jm_getInstance_0()
            j_updateHashMap => jtemp11%jm_createHashMap_0()
            jdiscardRef => j_whereHashMap%jm_put_2(OrderData_jstatic_ID(), j_orderId)
            jdiscardRef => j_whereHashMap%jm_put_2(ShippingMethodData_jstatic_GROUP(), j_groupId)
            jdiscardRef => j_updateHashMap%jm_put_2(OrderHistoryData_jstatic_STATUS(), j_status)
            call this%AbSqlBean%jm_updateWhere_2(j_whereHashMap, j_updateHashMap)
  end subroutine

  recursive function OrderItemsEntity_jm_isEverythingShipped_1(this, j_orderId) result(jresult)
    class(OrderItemsEntity), target :: this
    character(len=*), intent(in) :: j_orderId
    logical :: jresult
    class(BasicArrayList), pointer :: j_itemStatusVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_status
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_itemStatusVector => this%AbSqlBean%jm_getColumnWhere_3(OrderHistoryData_jstatic_STATUS(), OrderData_jstatic_ID(), j_orderId)
            j_size = j_itemStatusVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_status = JR_toString(j_itemStatusVector%jm_get_1(j_index))
                if ((JR_compareTo(j_status, OrderHistoryData_jstatic_SHIPPED()) /= 0)) then
                    jresult = .false.
                    return
                end if
                j_index = j_index + 1
            end do
            jresult = .true.
            return
  end function

  recursive function OrderItemsEntity_jm_getBasketReview_1(this, j_orderId) result(jresult)
    class(OrderItemsEntity), target :: this
    character(len=*), intent(in) :: j_orderId
    class(BasketReview), pointer :: jresult
    class(BasketReview), pointer :: j_basketReview
    class(HashMap), pointer :: j_keyValues
    class(BasicArrayList), pointer :: j_items
    class(EntryData), pointer :: j_entryData
    character(len=:), allocatable :: j_EMPTY_STRING
    type(JRef), allocatable :: j_itemsArray(:)
    integer(4) :: j_itemsSize
    class(HashMap), pointer :: j_itemHashMap
    class(Item), pointer :: j_item
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp14
    class(StringUtil), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    logical :: jsc_N83012
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_basketReview => BasketReview_jnew_0()
            jtemp14 => StdUtil_jm_getInstance_0()
            j_keyValues => jtemp14%jm_createHashMap_0()
            jdiscardRef => j_keyValues%jm_put_2(OrderData_jstatic_ID(), j_orderId)
            j_items => this%AbSqlBean%jm_getRows_1(j_keyValues)
            j_entryData => EntryData_jm_getInstance_0()
            jsc_N83012 = associated(j_items)
            if (jsc_N83012) then
                jsc_N83012 = (j_items%jm_size_0() > 0)
            end if
            if (jsc_N83012) then
                jtemp15 => StringUtil_jm_getInstance_0()
                j_EMPTY_STRING = jtemp15%f_EMPTY_STRING
                j_itemsArray = j_items%jm_toArray_0()
                j_itemsSize = size(j_itemsArray, 1)
                j_i = 0
                do while ((j_i < j_itemsSize))
                    j_itemHashMap => HashMap_jcast(j_itemsArray((j_i) + 1)%v)
                    jdiscardRef => j_itemHashMap%jm_put_2(this%f_basicItemData%f_INBASKETS, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(j_entryData%f_ENABLE, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(j_entryData%f_TIMECREATED, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(j_entryData%f_LASTMODIFIED, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(this%f_basicItemData%f_GROUPS, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(this%f_basicItemData%f_OPTIONS, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(this%f_basicItemData%f_PERMISSIONS, j_EMPTY_STRING)
                    jdiscardRef => j_itemHashMap%jm_put_2(this%f_basicItemData%f_SPECIALS, j_EMPTY_STRING)
                    j_item => Item_jnew_1(j_itemHashMap)
                    call j_basketReview%jm_addItem_1(j_item)
                    j_i = j_i + 1
                end do
                jresult => j_basketReview
                return
            else
                jresult => null()
                return
            end if
  end function

  recursive function OrderItemsEntity_jm_createTableStatement_0(this) result(jresult)
    class(OrderItemsEntity), target :: this
    character(len=:), allocatable :: jresult
    class(EntryData), pointer :: j_entryData
    class(StringMaker), pointer :: j_stringBuffer
    class(StoreFrontData), pointer :: jtemp17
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
        jdiscardRef => j_stringBuffer%jm_append_1('CREATE TABLE ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(' (')
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderData_jstatic_ID())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingMethodData_jstatic_GROUP())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(UserData_jstatic_USERNAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp17 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp17%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_NUMBER)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_NEWORUSED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_SUMMARY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DISTRIBUTOR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_IDUSEDBYDISTRIBUTOR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRODUCEDBY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRODUCTIONDATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_STARTPRODUCTIONDATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DESCRIPTION)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_KEYWORDS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_CATEGORY)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_TYPE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_SMALLIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_MEDIUMIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_LARGEIMAGE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_WEIGHT)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_PRICE)
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(20) NOT NULL,')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_COMMENT)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_CUSTOMS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_DOWNLOADS)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingMethodData_jstatic_COST())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_TAX())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_STREET())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_CITY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_STATE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_CODE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingAddressData_jstatic_COUNTRY())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingMethodData_jstatic_NAME())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_SPECIAL)
        jdiscardRef => j_stringBuffer%jm_append_1(' VARCHAR(255) ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_STATUS())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_CANCELINFO())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_CANCELTYPE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_SHIPPEDDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_ORDERDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_TRANSDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1(OrderHistoryData_jstatic_CANCELDATE())
        jdiscardRef => j_stringBuffer%jm_append_1(' BIGINT(19) UNSIGNED ,')
        jdiscardRef => j_stringBuffer%jm_append_1('PRIMARY KEY(')
        jdiscardRef => j_stringBuffer%jm_append_1(j_entryData%f_ID)
        jdiscardRef => j_stringBuffer%jm_append_1(') )')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function OrderItemsEntity_jm_createTable_0(this) result(jresult)
    class(OrderItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function OrderItemsEntity_jm_dropTable_0(this) result(jresult)
    class(OrderItemsEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function

  recursive subroutine OrderItemsEntity_jm_insert_1(this, j_values)
    class(OrderItemsEntity), target :: this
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
end module OrderItemsEntity_m

function OrderItemsEntity_jnew_0_jext() result(this)
  use OrderItemsEntity_m, only: JObject, OrderItemsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OrderItemsEntity_jnew_0()
end function

