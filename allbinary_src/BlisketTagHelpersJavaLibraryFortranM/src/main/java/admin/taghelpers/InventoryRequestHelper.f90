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
! package admin.taghelpers
module InventoryRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use AbTagData_m
  use BasicItemData_m
  use ItemInterface_m
  use TableMappingInterface_m
  use InventoryEntityFactory_m
  use LogUtil_m
  use StringMaker_m
  use HelperTag_m
  use InventoryItemView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  use InventoryItemViewParentTagHelper_m
  use InventoryEntity_m
  implicit none

  type, extends(ModifyTable) :: InventoryRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(ItemInterface), pointer :: f_itemInterface => null()
  contains
    procedure :: jm_insert_0 => InventoryRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => InventoryRequestHelper_jm_delete_0
    procedure :: jm_update_0 => InventoryRequestHelper_jm_update_0
    procedure :: jm_getItemInterface_0 => InventoryRequestHelper_jm_getItemInterface_0
  end type


contains

  function InventoryRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryRequestHelper)
      jresult => object
    end select
  end function

  recursive function InventoryRequestHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(InventoryRequestHelper), pointer :: this
    class(HelperTag), pointer :: j_inventoryTag
    class(InventoryItemView), pointer :: j_itemView
    class(InventoryItemViewParentTagHelper), pointer :: jtemp1
    allocate(this)
    this%jclass = 'InventoryRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
        j_inventoryTag => HelperTag_jcast(j_propertiesHashMap%jm_get_1(AbTagData_jstatic_PARENT()))
        jtemp1 => InventoryItemViewParentTagHelper_jm_getInstance_0()
        j_itemView => jtemp1%jm_getInventoryItemView_1(j_inventoryTag)
        this%f_itemInterface => j_itemView%jm_getItemInterface_0()
  end function

  recursive function InventoryRequestHelper_jm_insert_0(this) result(jresult)
    class(InventoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(TableMappingInterface), pointer :: j_dataMappingInterface
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(InventoryEntity), pointer :: jtemp2
    class(InventoryEntityFactory), pointer :: jtemp3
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
            j_dataMappingInterface => TableMappingInterface_jcast(this%jm_getItemInterface_0())
            j_values => j_dataMappingInterface%jm_toVector_0()
            jtemp3 => InventoryEntityFactory_jm_getInstance_0()
            jtemp2 => jtemp3%jm_getInventoryEntityInstance_0()
            call jtemp2%jm_insert_1(j_values)
            j_success = 'Successfully Added Product'
            associate (jstatic_N72153 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72153%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function InventoryRequestHelper_jm_delete_0(this) result(jresult)
    class(InventoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(TableMappingInterface), pointer :: j_dataMappingInterface
    character(len=:), allocatable :: j_id
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(InventoryEntity), pointer :: jtemp6
    class(InventoryEntityFactory), pointer :: jtemp7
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
        continue ! try
            j_dataMappingInterface => TableMappingInterface_jcast(this%jm_getItemInterface_0())
            j_id = JR_toString(j_dataMappingInterface%jm_getKey_0())
            jtemp7 => InventoryEntityFactory_jm_getInstance_0()
            jtemp6 => jtemp7%jm_getInventoryEntityInstance_0()
            call jtemp6%jm_deleteWhere_2(this%f_basicItemData%f_ID, j_id)
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Successfully Removed the item with ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicItemData%f_ID)
            jdiscardRef => j_stringBuffer%jm_append_1('=')
            jdiscardRef => j_stringBuffer%jm_append_1(j_id)
            jdiscardRef => j_stringBuffer%jm_append_1(' from to the Inventory table')
            j_success = j_stringBuffer%jm_toString_0()
            associate (jstatic_N72917 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72917%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function InventoryRequestHelper_jm_update_0(this) result(jresult)
    class(InventoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardString = this%jm_delete_0()
            jdiscardString = this%jm_insert_0()
            j_success = 'Item Successfully Updated'
            associate (jstatic_N73362 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73362%jm_contains_1(jtemp10%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function InventoryRequestHelper_jm_getItemInterface_0(this) result(jresult)
    class(InventoryRequestHelper), target :: this
    class(ItemInterface), pointer :: jresult
        jresult => this%f_itemInterface
        return
  end function
end module InventoryRequestHelper_m

