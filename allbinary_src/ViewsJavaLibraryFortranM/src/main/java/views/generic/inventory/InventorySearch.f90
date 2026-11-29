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
module InventorySearch_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use BasicItemData_m
  use StaticPagesEntity_m
  use LogUtil_m
  use SearchParams_m
  use SearchRequest_m
  use InputOutputTypeData_m
  use AbPathData_m
  use StringMaker_m
  use StringValidationUtil_m
  use Replace_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use CommonSeps_m
  use CommonStrings_m
  use InventoryViewSearchInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventorySearchUtil_m
  use InventorySearchProductUtil_m
  use Integer_m
  implicit none

  type, extends(InventoryViewSearchInterface) :: InventorySearch
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(SearchRequest), pointer :: f_searchRequest => null()
  contains
    procedure :: jm_searchSingleStaticPage_0 => InventorySearch_jm_searchSingleStaticPage_0
    procedure :: jm_searchSingleDynamicPage_0 => InventorySearch_jm_searchSingleDynamicPage_0
    procedure :: jm_search_0 => InventorySearch_jm_search_0
    procedure :: jm_getProduct_1 => InventorySearch_jm_getProduct_1
  end type


contains

  function InventorySearch_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventorySearch), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventorySearch)
      jresult => object
    end select
  end function

  recursive function InventorySearch_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(InventorySearch), pointer :: this
    allocate(this)
    this%jclass = 'InventorySearch'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
        continue ! super()
        this%f_searchRequest => j_searchRequest
  end function

  recursive function InventorySearch_jm_searchSingleStaticPage_0(this) result(jresult)
    class(InventorySearch), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontInterface), pointer :: j_storeFront
    class(SearchParams), pointer :: j_searchParams
    class(HashMap), pointer :: j_columnValueHashMap
    character(len=:), allocatable :: j_file
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_filePath
    class(StaticPagesEntity), pointer :: jtemp1
    class(Replace), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(StringValidationUtil), pointer :: jtemp4
    class(SearchParams), pointer :: jtemp5
    class(AbPathData), pointer :: jtemp6
    class(InputOutputTypeData), pointer :: jtemp7
    class(Replace), pointer :: jtemp8
    class(CommonSeps), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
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
            j_searchParams => this%f_searchRequest%jm_getParams_0()
            j_columnValueHashMap => j_searchParams%jm_get_0()
            jtemp3 => CommonSeps_jm_getInstance_0()
            jtemp2 => Replace_jnew_2('-', jtemp3%f_SPACE)
            jtemp1 => StaticPagesEntity_jnew_0()
            j_file = jtemp1%jm_getFile_2(j_storeFront%jm_getName_0(), jtemp2%jm_all_1(JR_toString(j_columnValueHashMap%jm_get_1(this%f_basicItemData%f_KEYWORDS))))
            jtemp4 => StringValidationUtil_jm_getInstance_0()
            if (jtemp4%jm_isEmpty_1(j_file)) then
                jresult = null()
                return
            else
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getCurrentHostName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getCurrentHostNamePath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFront%jm_getStaticPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_file)
                jtemp5 => this%f_searchRequest%jm_getParams_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%jm_getEndPage_0())
                jtemp6 => AbPathData_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_EXTENSION_SEP)
                jtemp7 => InputOutputTypeData_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_DEFAULT)
                jtemp9 => CommonSeps_jm_getInstance_0()
                jtemp8 => Replace_jnew_2(jtemp9%f_SPACE, '%20')
                j_filePath = jtemp8%jm_all_1(j_stringBuffer%jm_toString_0())
                jresult = j_filePath
                return
            end if
  end function

  recursive function InventorySearch_jm_searchSingleDynamicPage_0(this) result(jresult)
    class(InventorySearch), target :: this
    character(len=:), allocatable :: jresult
    type(JString), allocatable :: j_str(:)
    integer(4) :: jtemp11
    class(SearchParams), pointer :: jtemp12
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
            j_str = this%jm_search_0()
            jtemp12 => this%f_searchRequest%jm_getParams_0()
            jtemp11 = jtemp12%jm_getStartPageInt_0()
            jresult = j_str((int(jtemp11, 4)) + 1)%v
            return
  end function

  recursive function InventorySearch_jm_search_0(this) result(jresult)
    class(InventorySearch), target :: this
    type(JString), allocatable :: jresult(:)
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
    class(InventorySearchUtil), pointer :: j_inventorySearchUtil
    class(BasicArrayList), pointer :: j_vector
        j_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        j_inventorySearchUtil => InventorySearchUtil_jm_getInstance_0()
        j_vector => j_inventorySearchUtil%jm_getBasicItemIdColumn_1(this%f_searchRequest)
        jresult = j_inventorySearchUtil%jm_search_3(j_abeClientInformation, this%f_searchRequest, j_vector)
        return
  end function

  recursive function InventorySearch_jm_getProduct_1(this, j_product) result(jresult)
    class(InventorySearch), target :: this
    character(len=*), intent(in) :: j_product
    character(len=:), allocatable :: jresult
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
    class(InventorySearchProductUtil), pointer :: jtemp14
        j_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        jtemp14 => InventorySearchProductUtil_jm_getInstance_0()
        jresult = jtemp14%jm_getProduct_3(j_abeClientInformation, this%f_searchRequest, j_product)
        return
  end function
end module InventorySearch_m

