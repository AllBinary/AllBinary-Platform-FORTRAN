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
! package views.admin.inventory.listings
module ProductListing_m
  use JR_m
  use HashMap_m
  use HashSet_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontInterface_m
  use BasicItemData_m
  use StoreFrontsEntity_m
  use StaticPagesEntity_m
  use InventoryEntity_m
  use GLOBALS2_m
  use URLGLOBALS_m
  use StdUtil_m
  use LogUtil_m
  use SearchParams_m
  use SearchRequest_m
  use AbDataOutputStream_m
  use DataOutputStreamFactory_m
  use InputOutputTypeData_m
  use StreamUtil_m
  use AbFile_m
  use Directory_m
  use AbPath_m
  use AbPathData_m
  use SpecialCharacterUtil_m
  use StringMaker_m
  use StringUtil_m
  use Replace_m
  use UniqueTokens_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use BasicArrayList_m
  use InventoryColumnUtil_m
  use InventorySearchUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use ProductListingInterface_m
  use Integer_m
  implicit none

  type, extends(ProductListingInterface) :: ProductListing
    class(LogUtil), pointer :: f_logUtil => null()
    class(Directory), pointer :: f_directory => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(StoreFrontsEntity), pointer :: f_storeFronts => null()
    class(StaticPagesEntity), pointer :: f_staticPages => null()
    class(InventoryEntity), pointer :: f_inventory_u0 => null()
    class(SearchRequest), pointer :: f_searchRequest => null()
    character(len=:), allocatable :: f_INVENTORY_u9
  contains
    procedure :: jm_getHashSet_1 => ProductListing_jm_getHashSet_1
    procedure :: jm_savePage_2 => ProductListing_jm_savePage_2
    procedure :: jm_create_4 => ProductListing_jm_create_4
    procedure :: jm_addStaticPageInfoToDatabase_2 => ProductListing_jm_addStaticPageInfoToDatabase_2
    procedure :: jm_generateAll_0 => ProductListing_jm_generateAll_0
    procedure :: jm_generateAll_1 => ProductListing_jm_generateAll_1
  end type


contains

  function ProductListing_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProductListing), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProductListing)
      jresult => object
    end select
  end function

  recursive function ProductListing_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(ProductListing), pointer :: this
    allocate(this)
    this%jclass = 'ProductListing'
    this%f_INVENTORY_u9 = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    this%f_INVENTORY_u9 = '.InventoryView'
        this%f_searchRequest => j_searchRequest
        this%f_storeFronts => StoreFrontsEntity_jnew_0()
        this%f_staticPages => StaticPagesEntity_jnew_0()
        this%f_inventory_u0 => InventoryEntity_jnew_0()
  end function

  recursive function ProductListing_jm_getHashSet_1(this, j_storeFront) result(jresult)
    class(ProductListing), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFront
    class(HashSet), pointer :: jresult
    class(InventoryColumnUtil), pointer :: j_inventoryColumnUtil
    class(BasicArrayList), pointer :: j_keywords
    class(BasicArrayList), pointer :: j_subStoreVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_subStore
    class(BasicArrayList), pointer :: j_substoreKeywords
    integer(4) :: j_index
    class(UniqueTokens), pointer :: j_uniqueTokens
    class(HashSet), pointer :: j_keywordHashSet
    class(AbPathData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inventoryColumnUtil => InventoryColumnUtil_jm_getInstance_0()
        j_keywords => j_inventoryColumnUtil%jm_getColumnWhereLike_3(this%f_inventory_u0, j_storeFront%jm_getCategoryPath_0(), this%f_basicItemData%f_KEYWORDS)
        j_subStoreVector => j_storeFront%jm_getSubStores_0()
        j_size = j_subStoreVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_subStore = JR_toString(j_subStoreVector%jm_get_1(j_index))
            jtemp1 => AbPathData_jm_getInstance_0()
            j_substoreKeywords => j_inventoryColumnUtil%jm_getColumnWhereLike_3(this%f_inventory_u0, (jtemp1%f_SEPARATOR // j_subStore), this%f_basicItemData%f_CATEGORY)
            jdiscardBoolean = j_keywords%jm_addAllList_1(j_substoreKeywords)
            j_index = j_index + 1
        end do
        j_uniqueTokens => UniqueTokens_jnew_0()
        j_keywordHashSet => j_uniqueTokens%jm_getWhithoutDashesAndSkipNumberOnlyTokens_1(j_keywords)
        jresult => j_keywordHashSet
        return
  end function

  recursive subroutine ProductListing_jm_savePage_2(this, j_file, j_data)
    class(ProductListing), target :: this
    character(len=*), intent(in) :: j_file
    character(len=*), intent(in) :: j_data
    class(AbFile), pointer :: j_newFile
    class(AbDataOutputStream), pointer :: j_idOutData
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(DataOutputStreamFactory), pointer :: jtemp3
    class(StreamUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N79880 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N79880%jm_contains_1(jtemp2%f_STATICPAGEGENERATIONLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Creating File: ' // j_file), this, 'generateAll()')
        end if
        end associate
        j_newFile => AbFile_jm_createAbFile_1(j_file)
        if (j_newFile%jm_exists_0()) then
            jdiscardBoolean = j_newFile%jm_delete_0()
        end if
        jdiscardBoolean = j_newFile%jm_createNewFile_0()
        if (j_newFile%jm_exists_0()) then
            jtemp3 => DataOutputStreamFactory_jm_getInstance_0()
            j_idOutData => jtemp3%jm_getInstanceForAbFile_1(j_newFile)
            call j_idOutData%jm_writeBytes_1(j_data)
            call j_idOutData%jm_flush_0()
            jtemp4 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp4%jm_close_1(j_idOutData)
            associate (jstatic_N80336 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80336%jm_contains_1(jtemp5%f_STATICPAGEGENERATIONLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Wrote Total Bytes: ' // JR_intString(j_newFile%jm_length_0())), this, 'generateAll()')
            end if
            end associate
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive subroutine ProductListing_jm_create_4(this, j_keywordData, j_keywordFilenameHashMap, j_vector, j_staticPath)
    class(ProductListing), target :: this
    character(len=*), intent(in) :: j_keywordData
    class(HashMap), target, optional :: j_keywordFilenameHashMap
    class(BasicArrayList), target, optional :: j_vector
    class(AbPath), target, optional :: j_staticPath
    class(StringMaker), pointer :: j_stringBuffer
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_pageName
    class(SearchParams), pointer :: j_searchParams
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
    class(InventorySearchUtil), pointer :: j_inventorySearchUtil
    type(JString), allocatable :: j_productListingPages(:)
    character(len=:), allocatable :: j_indexStr
    character(len=:), allocatable :: j_file
    integer(4) :: j_index
    class(CommonSeps), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(Replace), pointer :: jtemp8
    class(CommonPhoneStrings), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(StringUtil), pointer :: jtemp11
    integer(4) :: jtemp12
    class(AbPathData), pointer :: jtemp13
    class(InputOutputTypeData), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_hashMap => SpecialCharacterUtil_jm_getHashMap_0()
        jtemp6 => CommonSeps_jm_getInstance_0()
        jtemp7 => StringUtil_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp6%f_SPACE, jtemp7%f_EMPTY_STRING)
        jtemp8 => Replace_jnew_1(j_hashMap)
        j_pageName = jtemp8%jm_all_1(j_keywordData)
        j_searchParams => this%f_searchRequest%jm_getParams_0()
        call j_searchParams%jm_add_2(this%f_basicItemData%f_KEYWORDS, j_keywordData)
        jtemp9 => CommonPhoneStrings_jm_getInstance_0()
        call j_searchParams%jm_setStartPage_1(jtemp9%f_ZERO)
        call this%f_searchRequest%jm_setParams_1(j_searchParams)
        call this%f_searchRequest%jm_setFileBaseName_1(j_pageName)
        j_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        j_inventorySearchUtil => InventorySearchUtil_jm_getInstance_0()
        j_productListingPages = j_inventorySearchUtil%jm_search_3(j_abeClientInformation, this%f_searchRequest, j_vector)
        j_index = 0
        do while ((j_index < size(j_productListingPages, 1)))
            if (.false.) then
                exit
            end if
            associate (jstatic_N81199 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N81199%jm_contains_1(jtemp10%f_STATICPAGEGENERATIONLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Saving Listing: ' // JR_intString(j_index)), this, 'generateAll()')
            end if
            end associate
            jtemp11 => StringUtil_jm_getInstance_0()
            j_indexStr = jtemp11%f_EMPTY_STRING
            if ((j_index > 0)) then
                jtemp12 = j_index
                j_indexStr = jtemp12%jm_toString_0()
            end if
            jdiscardRef => j_keywordFilenameHashMap%jm_put_2(j_keywordData, (j_pageName // j_indexStr))
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_staticPath%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_pageName)
            jdiscardRef => j_stringBuffer%jm_append_1(j_indexStr)
            jtemp13 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp13%f_EXTENSION_SEP)
            jtemp14 => InputOutputTypeData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp14%f_DEFAULT)
            j_file = j_stringBuffer%jm_toString_0()
            if ((.not. this%f_directory%jm_create_1(j_staticPath))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            call this%jm_savePage_2(j_file, j_productListingPages((j_index) + 1)%v)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine ProductListing_jm_addStaticPageInfoToDatabase_2(this, j_storeFront, j_keywordFilenameHashMap)
    class(ProductListing), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFront
    class(HashMap), target, optional :: j_keywordFilenameHashMap
    class(JObject), pointer :: j_keywordHashSet
    type(JRef), allocatable :: j_keywordArray(:)
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_insertVector
    character(len=:), allocatable :: j_keywordData
    character(len=:), allocatable :: j_fileName
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_keywordHashSet => j_keywordFilenameHashMap%jm_keySet_0()
        j_keywordArray = j_keywordHashSet%jm_toArray_0()
        j_size = size(j_keywordArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_insertVector => BasicArrayListD_jnew_0()
            j_keywordData = JR_toString(j_keywordArray((j_index) + 1)%v)
            j_fileName = JR_toString(j_keywordFilenameHashMap%jm_get_1(j_keywordData))
            jdiscardBoolean = j_insertVector%jm_add_1(JR_boxString(j_storeFront%jm_getName_0()))
            jdiscardBoolean = j_insertVector%jm_add_1(JR_boxString(j_keywordData))
            jdiscardBoolean = j_insertVector%jm_add_1(JR_boxString(j_fileName))
            call this%f_staticPages%jm_insert_1(j_insertVector)
            j_index = j_index + 1
        end do
  end subroutine

  recursive function ProductListing_jm_generateAll_0(this) result(jresult)
    class(ProductListing), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontInterface), pointer :: j_storeFront
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_staticPath
    class(HashSet), pointer :: j_keywordHashSet
    type(JRef), allocatable :: j_keywordArray(:)
    integer(4) :: j_size
    class(HashMap), pointer :: j_keywordFilenameHashMap
    class(InventorySearchUtil), pointer :: j_inventorySearchUtil
    class(BasicArrayList), pointer :: j_vector
    character(len=:), allocatable :: j_keywordData
    integer(4) :: j_index
    class(AbPathData), pointer :: jtemp15
    class(StringUtil), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(StdUtil), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_storeFront => this%f_searchRequest%jm_getStoreFront_0()
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getName_0())
            jtemp15 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp15%f_SEPARATOR)
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getStaticPath_0())
            jtemp16 => StringUtil_jm_getInstance_0()
            j_staticPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp16%f_EMPTY_STRING)
            associate (jstatic_N83031 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N83031%jm_contains_1(jtemp17%f_STATICPAGEGENERATIONLOGGING)) then
                call this%f_logUtil%jm_putF_3(('Store Static Pages Path: ' // JR_toString(j_staticPath)), this, 'generateAll()')
            end if
            end associate
            j_keywordHashSet => this%jm_getHashSet_1(j_storeFront)
            j_keywordArray = j_keywordHashSet%jm_toArray_0()
            j_size = size(j_keywordArray, 1)
            jtemp18 => StdUtil_jm_getInstance_0()
            j_keywordFilenameHashMap => jtemp18%jm_createHashMap_0()
            if ((j_size == 0)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Products For ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' Store Not Found')
                jresult = j_stringBuffer%jm_toString_0()
                return
            end if
            j_inventorySearchUtil => InventorySearchUtil_jm_getInstance_0()
            j_vector => j_inventorySearchUtil%jm_getBasicItemIdColumn_1(this%f_searchRequest)
            j_index = 0
            do while ((j_index < j_size))
                j_keywordData = JR_toString(j_keywordArray((j_index) + 1)%v)
                if ((len(j_keywordData) > 1)) then
                    call this%jm_create_4(j_keywordData, j_keywordFilenameHashMap, j_vector, j_staticPath)
                end if
                j_index = j_index + 1
            end do
            call this%jm_addStaticPageInfoToDatabase_2(j_storeFront, j_keywordFilenameHashMap)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1('Static Files Generated Successfully For ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' it used packages ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getPackageLocation_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_INVENTORY_u9)
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function ProductListing_jm_generateAll_1(this, j_storeName_jin) result(jresult)
    class(ProductListing), target :: this
    character(len=*), intent(in) :: j_storeName_jin
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_storeFrontVector
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeName = j_storeName_jin
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            if (.true.) then
                if ((JR_compareTo(j_storeName, GLOBALS2_jstatic_GENERATEALLSTORES()) /= 0)) then
                    call this%f_searchRequest%jm_setStoreFront_1(this%f_storeFronts%jm_getStoreFrontInterface_1(j_storeName))
                    jdiscardRef => j_stringBuffer%jm_append_1(this%jm_generateAll_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                else
                    j_storeFrontVector => this%f_storeFronts%jm_getStoreFrontNames_0()
                    j_size = j_storeFrontVector%jm_size_0()
                    j_index = 0
                    do while ((j_index < j_size))
                        j_storeName = JR_toString(j_storeFrontVector%jm_get_1(j_index))
                        call this%f_searchRequest%jm_setStoreFront_1(this%f_storeFronts%jm_getStoreFrontInterface_1(j_storeName))
                        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_generateAll_0())
                        jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                        j_index = j_index + 1
                    end do
                end if
            else
                jresult = 'Generation Failed No Store Specified<br/>'
                return
            end if
            jdiscardRef => j_stringBuffer%jm_append_1('All Static Pages Generated<br/>')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function
end module ProductListing_m

