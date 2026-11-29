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
module DownloadItemsRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use AbTagData_m
  use DownloadableItem_m
  use DownloadItemsEntityFactory_m
  use LogUtil_m
  use CommonSeps_m
  use HelperTag_m
  use DownloadableInventoryItemView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  use InventoryItemViewParentTagHelper_m
  use DownloadItemsEntity_m
  implicit none

  type, extends(ModifyTable) :: DownloadItemsRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(DownloadableItem), pointer :: f_downloadableItem => null()
  contains
    procedure :: jm_insert_0 => DownloadItemsRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => DownloadItemsRequestHelper_jm_delete_0
    procedure :: jm_update_0 => DownloadItemsRequestHelper_jm_update_0
  end type


contains

  function DownloadItemsRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsRequestHelper)
      jresult => object
    end select
  end function

  recursive function DownloadItemsRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(DownloadItemsRequestHelper), pointer :: this
    class(HelperTag), pointer :: j_inventoryTag
    class(InventoryItemViewParentTagHelper), pointer :: j_inventoryItemViewParentTagHelper
    class(DownloadableInventoryItemView), pointer :: j_downloadableInventoryItemView
    allocate(this)
    this%jclass = 'DownloadItemsRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        j_inventoryTag => HelperTag_jcast(j_hashMap%jm_get_1(AbTagData_jstatic_PARENT()))
        j_inventoryItemViewParentTagHelper => InventoryItemViewParentTagHelper_jm_getInstance_0()
        j_downloadableInventoryItemView => j_inventoryItemViewParentTagHelper%jm_getDownloadableInventoryItemView_1(j_inventoryTag)
        this%f_downloadableItem => j_downloadableInventoryItemView%jm_getDownloadableItem_0()
  end function

  recursive function DownloadItemsRequestHelper_jm_insert_0(this) result(jresult)
    class(DownloadItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(BasicArrayList), pointer :: j_vector
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(DownloadItemsEntity), pointer :: jtemp1
    class(DownloadItemsEntityFactory), pointer :: jtemp2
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
            j_vector => this%f_downloadableItem%jm_toVector_0()
            jtemp2 => DownloadItemsEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getDownloadItemsEntityInstance_0()
            call jtemp1%jm_insert_1(j_vector)
            j_success = (('Successfully inserted ' // this%f_downloadableItem%jm_getId_0()) // ' into downloaditems table')
            associate (jstatic_N72030 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72030%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function DownloadItemsRequestHelper_jm_delete_0(this) result(jresult)
    class(DownloadItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(DownloadItemsEntity), pointer :: jtemp5
    class(DownloadItemsEntityFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp6 => DownloadItemsEntityFactory_jm_getInstance_0()
            jtemp5 => jtemp6%jm_getDownloadItemsEntityInstance_0()
            call jtemp5%jm_delete_1(this%f_downloadableItem%jm_getId_0())
            j_success = 'Successfully deleted'
            associate (jstatic_N72504 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72504%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function DownloadItemsRequestHelper_jm_update_0(this) result(jresult)
    class(DownloadItemsRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(DownloadItemsEntity), pointer :: jtemp9
    class(DownloadItemsEntityFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(CommonSeps), pointer :: jtemp12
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
            j_success = 'Update Successful'
            j_values => this%f_downloadableItem%jm_toHashMap_0()
            jtemp10 => DownloadItemsEntityFactory_jm_getInstance_0()
            jtemp9 => jtemp10%jm_getDownloadItemsEntityInstance_0()
            call jtemp9%jm_update_1(j_values)
            associate (jstatic_N72980 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72980%jm_contains_1(jtemp11%f_SQLTAGS)) then
                jtemp12 => CommonSeps_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3(((this%f_downloadableItem%jm_getId_0() // jtemp12%f_SPACE) // j_success), this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module DownloadItemsRequestHelper_m

