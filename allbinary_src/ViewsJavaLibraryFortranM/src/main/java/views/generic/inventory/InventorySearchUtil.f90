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
! package views.generic.inventory
module InventorySearchUtil_m
  use JR_m
  use HashMap_m
  use BasicArrayListD_m
  use StoreFrontInterface_m
  use InventoryData_m
  use BasketData_m
  use BasicItemData_m
  use BasicItemView_m
  use ItemInterface_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use ModDomHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use SearchData_m
  use SearchParams_m
  use SearchRequest_m
  use StringMaker_m
  use StringValidationUtil_m
  use Replace_m
  use AbeClientInformationInterface_m
  use StoreTransformer_m
  use TransformDocumentInterface_m
  use TransformStoreDocumentFactory_m
  use TransformInfoHttpSearch_m
  use TransformInfoInterface_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use BasicArrayList_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use InventoryColumnUtil_m
  use Integer_m
  implicit none

  type, extends(JObject) :: InventorySearchUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonPhoneStrings), pointer :: f_commonPhoneStrings => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_getBasicItemIdColumn_1 => InventorySearchUtil_jm_getBasicItemIdColumn_1
    procedure :: jm_getNoResults_2 => InventorySearchUtil_jm_getNoResults_2
    procedure :: jm_search_3 => InventorySearchUtil_jm_search_3
  end type

  class(InventorySearchUtil), pointer, save :: InventorySearchUtil_jcell_instance => null()
  logical, save :: InventorySearchUtil_jset_instance = .false.

contains

  function InventorySearchUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventorySearchUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventorySearchUtil)
      jresult => object
    end select
  end function

  function InventorySearchUtil_jstatic_instance() result(jresult)
    class(InventorySearchUtil), pointer :: jresult
    if (.not. InventorySearchUtil_jset_instance) then
      InventorySearchUtil_jset_instance = .true.
      InventorySearchUtil_jcell_instance => InventorySearchUtil_jnew_0()
    end if
    jresult => InventorySearchUtil_jcell_instance
  end function

  subroutine InventorySearchUtil_jsetstatic_instance(jvalue)
    class(InventorySearchUtil), target, optional :: jvalue
    InventorySearchUtil_jset_instance = .true.
    if (present(jvalue)) then
      InventorySearchUtil_jcell_instance => jvalue
    else
      InventorySearchUtil_jcell_instance => null()
    end if
  end subroutine

  function InventorySearchUtil_jnew_0() result(this)
    class(InventorySearchUtil), pointer :: this
    allocate(this)
    this%jclass = 'InventorySearchUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
  end function

  recursive function InventorySearchUtil_jm_getInstance_0() result(jresult)
    class(InventorySearchUtil), pointer :: jresult
        jresult => InventorySearchUtil_jstatic_instance()
        return
  end function

  recursive function InventorySearchUtil_jm_getBasicItemIdColumn_1(this, j_searchRequest) result(jresult)
    class(InventorySearchUtil), target :: this
    class(SearchRequest), target, optional :: j_searchRequest
    class(BasicArrayList), pointer :: jresult
    class(InventoryEntity), pointer :: j_inventoryEntityInterface
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(InventoryColumnUtil), pointer :: j_inventorySearchUtil
    class(BasicArrayList), pointer :: j_column
    class(BasicArrayList), pointer :: j_subStoreVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_subStore
    class(BasicArrayList), pointer :: j_substoreIdColumn
    integer(4) :: j_index
    class(InventoryEntityFactory), pointer :: jtemp1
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
        jtemp1 => InventoryEntityFactory_jm_getInstance_0()
        j_inventoryEntityInterface => jtemp1%jm_getInventoryEntityInstance_0()
        j_storeFrontInterface => j_searchRequest%jm_getStoreFront_0()
        j_inventorySearchUtil => InventoryColumnUtil_jm_getInstance_0()
        j_column => j_inventorySearchUtil%jm_getColumnWhereLike_3(j_inventoryEntityInterface, j_storeFrontInterface%jm_getCategoryPath_0(), this%f_basicItemData%f_ID)
        associate (jstatic_N77879 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77879%jm_contains_1(jtemp2%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Number Of Items Found: ' // JR_intString(j_column%jm_size_0())), this, 'search')
        end if
        end associate
        j_subStoreVector => j_storeFrontInterface%jm_getSubStores_0()
        j_size = j_subStoreVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_subStore = JR_toString(j_subStoreVector%jm_get_1(j_index))
            j_substoreIdColumn => j_inventorySearchUtil%jm_getColumnWhereLike_3(j_inventoryEntityInterface, j_subStore, this%f_basicItemData%f_ID)
            jdiscardBoolean = j_column%jm_addAllList_1(j_substoreIdColumn)
            j_index = j_index + 1
        end do
        associate (jstatic_N78330 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N78330%jm_contains_1(jtemp3%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Number Of Items Found Including SubStores: ' // JR_intString(j_column%jm_size_0())), this, 'search')
        end if
        end associate
        jresult => j_column
        return
  end function

  recursive function InventorySearchUtil_jm_getNoResults_2(this, j_viewDocumentInterface, j_inventoryNode) result(jresult)
    class(InventorySearchUtil), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    class(Node), target, optional :: j_inventoryNode
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_TOTAL_NUMBER_PAGES(), this%f_commonPhoneStrings%f_ZERO))
        call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_TOTAL_NUMBER_ITEMS(), this%f_commonPhoneStrings%f_ZERO))
        j_success = XmlDocumentHelper_jm_toString_1(j_viewDocumentInterface%jm_getDoc_0())
        associate (jstatic_N78775 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N78775%jm_contains_1(jtemp4%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(('No Results Xml: ' // j_success), this, 'search')
        end if
        end associate
        jresult = j_success
        return
  end function

  recursive function InventorySearchUtil_jm_search_3(this, j_abeClientInformation, j_searchRequest, j_column) result(jresult)
    class(InventorySearchUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SearchRequest), target, optional :: j_searchRequest
    class(BasicArrayList), target, optional :: j_column
    type(JString), allocatable :: jresult(:)
    class(InventoryEntity), pointer :: j_inventoryEntityInterface
    class(SearchParams), pointer :: j_searchParams
    integer(4) :: j_startPage
    integer(4) :: j_endPage
    integer(4) :: j_pageLength
    integer(4) :: j_savedPagesInRange
    class(HashMap), pointer :: j_columnValueHashMap
    character(len=:), allocatable :: j_keyword
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_MAXPAGES
    type(JString), allocatable :: j_productListingPages(:)
    type(JRef), allocatable :: j_documents(:)
    type(JRef), allocatable :: j_inventoryNodes(:)
    integer(4) :: j_lastPage
    integer(4) :: j_numberOfResultsOnCurrentPage
    integer(4) :: j_numberOfResults
    class(TransformDocumentInterface), pointer :: j_viewDocumentInterface
    class(Node), pointer :: j_inventoryNode
    integer(4) :: j_currentPage
    integer(4) :: j_size
    character(len=:), allocatable :: j_product
    class(ItemInterface), pointer :: j_itemInterface
    character(len=:), allocatable :: j_keywords
    class(Node), pointer :: j_itemNode
    integer(4) :: j_index
    class(Document), pointer :: j_tempDocument
    integer(4) :: j_pageIndex
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(InventoryEntityFactory), pointer :: jtemp5
    integer(4) :: jtemp6
    integer(4) :: jtemp7
    integer(4) :: jtemp8
    class(Replace), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(StringValidationUtil), pointer :: jtemp11
    class(Document), pointer :: jtemp12
    class(Node), pointer :: jtemp13
    integer(4) :: jtemp14
    class(BasicItemView), pointer :: jtemp15
    integer(4) :: jtemp16
    class(Document), pointer :: jtemp17
    class(Node), pointer :: jtemp18
    integer(4) :: jtemp19
    integer(4) :: jtemp20
    integer(4) :: jtemp21
    integer(4) :: jtemp22
    class(StoreTransformer), pointer :: jtemp23
    class(StoreTransformer), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntityInterface => jtemp5%jm_getInventoryEntityInstance_0()
            j_searchParams => j_searchRequest%jm_getParams_0()
            jtemp6 = j_searchParams%jm_getStartPageInt_0()
            j_startPage = int(jtemp6, 4)
            jtemp7 = j_searchParams%jm_getEndPageInt_0()
            j_endPage = int(jtemp7, 4)
            jtemp8 = j_searchParams%jm_getLengthInt_0()
            j_pageLength = int(jtemp8, 4)
            j_savedPagesInRange = 0
            j_columnValueHashMap => j_searchParams%jm_get_0()
            jtemp10 => CommonSeps_jm_getInstance_0()
            jtemp9 => Replace_jnew_2('-', jtemp10%f_SPACE)
            j_keyword = jtemp9%jm_all_1(JR_toString(j_columnValueHashMap%jm_get_1(this%f_basicItemData%f_KEYWORDS)))
            jtemp11 => StringValidationUtil_jm_getInstance_0()
            if (jtemp11%jm_isEmpty_1(j_keyword)) then
                jresult = null()
                return
            end if
            j_stringBuffer => StringMaker_jnew_0()
            if ((j_startPage >= 0)) then
                if ((j_pageLength == 0)) then
                    j_pageLength = SearchData_jstatic_DEFAULT_PAGE_LENGTH()
                end if
                j_MAXPAGES = 100
                j_productListingPages = JR_newStringArray(j_MAXPAGES)
                j_documents = JR_newRefArray(j_MAXPAGES)
                j_inventoryNodes = JR_newRefArray(j_MAXPAGES)
                j_keyword = JR_toUpperCase(j_keyword)
                j_lastPage = (-1)
                j_numberOfResultsOnCurrentPage = 0
                j_numberOfResults = 0
                j_viewDocumentInterface => TransformStoreDocumentFactory_jm_getInstance_1(j_searchRequest)
                jtemp12 => j_viewDocumentInterface%jm_getDoc_0()
                j_inventoryNode => jtemp12%jm_createElement_1(InventoryData_jstatic_INVENTORY())
                jtemp13 => j_viewDocumentInterface%jm_getBaseNode_0()
                jdiscardRef => jtemp13%jm_appendChild_1(j_inventoryNode)
                jtemp14 = j_startPage
                call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_PAGE(), jtemp14%jm_toString_0()))
                if (.true.) then
                    call j_inventoryNode%jm_appendChild_1(j_searchRequest%jm_getFileBaseNameNode_1(j_viewDocumentInterface%jm_getDoc_0()))
                end if
                j_currentPage = (-1)
                j_size = j_column%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_product = JR_toString(j_column%jm_get_1(j_index))
                    j_itemInterface => j_inventoryEntityInterface%jm_getItem_1(j_product)
                    j_keywords = j_itemInterface%jm_getKeywords_0()
                    j_keywords = JR_toUpperCase(j_keywords)
                    if ((JR_indexOf(j_keywords, j_keyword) /= (-1))) then
                        if ((((j_currentPage + 1) >= j_startPage) .and. ((j_currentPage + 1) <= j_endPage))) then
                            jtemp15 => BasicItemView_jnew_2(j_itemInterface, BasicArrayListD_jnew_0())
                            j_itemNode => jtemp15%jm_toXmlNode_1(j_viewDocumentInterface%jm_getDoc_0())
                            call j_itemNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), BasketData_jstatic_ITEMTOTALINBASKET(), this%f_commonPhoneStrings%f_ONE))
                            call j_inventoryNode%jm_appendChild_1(j_itemNode%jm_cloneNode_1(.true.))
                        end if
                        j_currentPage = (((((j_numberOfResults + 1)) / j_pageLength)) - 1)
                        j_numberOfResultsOnCurrentPage = j_numberOfResultsOnCurrentPage + 1
                        if ((j_lastPage < j_currentPage)) then
                            if (((j_currentPage >= j_startPage) .and. (j_currentPage <= j_endPage))) then
                                jtemp16 = j_numberOfResultsOnCurrentPage
                                call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), jtemp16%jm_toString_0()))
                                j_documents((j_currentPage) + 1)%v => j_viewDocumentInterface%jm_getDoc_0()
                                j_inventoryNodes((j_currentPage) + 1)%v => j_inventoryNode
                                j_savedPagesInRange = j_savedPagesInRange + 1
                                j_viewDocumentInterface => TransformStoreDocumentFactory_jm_getInstance_1(j_searchRequest)
                                jtemp17 => j_viewDocumentInterface%jm_getDoc_0()
                                j_inventoryNode => jtemp17%jm_createElement_1(InventoryData_jstatic_INVENTORY())
                                jtemp18 => j_viewDocumentInterface%jm_getBaseNode_0()
                                jdiscardRef => jtemp18%jm_appendChild_1(j_inventoryNode)
                                jtemp19 = (j_currentPage + 1)
                                call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_PAGE(), jtemp19%jm_toString_0()))
                                if (.true.) then
                                    call j_inventoryNode%jm_appendChild_1(j_searchRequest%jm_getFileBaseNameNode_1(j_viewDocumentInterface%jm_getDoc_0()))
                                end if
                            end if
                            j_lastPage = j_currentPage
                            j_numberOfResultsOnCurrentPage = 0
                        end if
                        j_numberOfResults = j_numberOfResults + 1
                        if ((j_lastPage >= (j_MAXPAGES - 1))) then
                            exit
                        end if
                    end if
                    j_index = j_index + 1
                end do
                if (((j_numberOfResultsOnCurrentPage > 0) .and. ((((j_currentPage + 1) >= j_startPage) .and. ((j_currentPage + 1) <= j_endPage))))) then
                    jtemp20 = (j_numberOfResultsOnCurrentPage - 1)
                    call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_viewDocumentInterface%jm_getDoc_0(), SearchData_jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), jtemp20%jm_toString_0()))
                    j_documents(((j_lastPage + 1)) + 1)%v => j_viewDocumentInterface%jm_getDoc_0()
                    j_inventoryNodes(((j_lastPage + 1)) + 1)%v => j_inventoryNode
                    j_savedPagesInRange = j_savedPagesInRange + 1
                end if
                if ((j_numberOfResultsOnCurrentPage > 0)) then
                    j_lastPage = j_lastPage + 1
                end if
                if ((j_endPage > (j_MAXPAGES - 1))) then
                    j_endPage = (j_MAXPAGES - 1)
                end if
                j_index = j_startPage
                do while ((j_index <= j_endPage))
                    if ((j_index <= j_lastPage)) then
                        j_tempDocument => Document_jcast(j_documents((j_index) + 1)%v)
                        jtemp21 = (j_lastPage + 1)
                        associate (jstaticref1 => Node_jcast(j_inventoryNodes((j_index) + 1)%v))
                        call jstaticref1%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_tempDocument, SearchData_jstatic_TOTAL_NUMBER_PAGES(), jtemp21%jm_toString_0()))
                        end associate
                        jtemp22 = j_numberOfResults
                        associate (jstaticref2 => Node_jcast(j_inventoryNodes((j_index) + 1)%v))
                        call jstaticref2%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_tempDocument, SearchData_jstatic_TOTAL_NUMBER_ITEMS(), jtemp22%jm_toString_0()))
                        end associate
                        j_pageIndex = 0
                        do while ((j_pageIndex <= j_lastPage))
                            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                            jdiscardRef => j_stringBuffer%jm_append_1(j_searchRequest%jm_getFileBaseName_0())
                            if ((j_stringBuffer%jm_length_0() > 0)) then
                                if ((j_pageIndex /= 0)) then
                                    jdiscardRef => j_stringBuffer%jm_append_1(JR_intString(j_pageIndex))
                                end if
                                associate (jstaticref3 => Node_jcast(j_inventoryNodes((j_index) + 1)%v))
                                call jstaticref3%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_4(j_tempDocument, SearchData_jstatic_PAGE_INFO(), JR_intString(j_pageIndex), j_stringBuffer%jm_toString_0()))
                                end associate
                            else
                                associate (jstaticref4 => Node_jcast(j_inventoryNodes((j_index) + 1)%v))
                                call jstaticref4%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_4(j_tempDocument, SearchData_jstatic_PAGE_INFO(), JR_intString(j_pageIndex), SearchData_jstatic_SEARCH()))
                                end associate
                            end if
                            j_pageIndex = j_pageIndex + 1
                        end do
                        j_success = XmlDocumentHelper_jm_toString_1(j_tempDocument)
                        jtemp23 => StoreTransformer_jnew_2(j_abeClientInformation, TransformInfoInterface_jcast(TransformInfoHttpSearch_jnew_1(j_searchRequest)))
                        j_productListingPages((j_index) + 1)%v = jtemp23%jm_translate_1(j_success)
                    end if
                    j_index = j_index + 1
                end do
                if ((j_savedPagesInRange == 0)) then
                    j_result = this%jm_getNoResults_2(j_viewDocumentInterface, j_inventoryNode)
                    jtemp24 => StoreTransformer_jnew_2(j_abeClientInformation, TransformInfoHttpSearch_jnew_1(j_searchRequest))
                    j_productListingPages((0) + 1)%v = jtemp24%jm_translate_1(j_result)
                end if
                jresult = j_productListingPages
                return
            else
                jresult = null()
                return
            end if
  end function
end module InventorySearchUtil_m

