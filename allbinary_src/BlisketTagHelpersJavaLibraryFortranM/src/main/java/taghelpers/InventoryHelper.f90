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
! package taghelpers
module InventoryHelper_m
  use JR_m
  use HashMap_m
  use TagHelper_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use StreetAddress_m
  use BasicItemData_m
  use AcceptableResponseGenerator_m
  use WeblisketSession_m
  use LogUtil_m
  use SearchParams_m
  use SearchRequest_m
  use StringUtil_m
  use TransformInfoData_m
  use InventoryViewFactory_m
  use InventoryViewSearchInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TagHelper) :: InventoryHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(HttpServletResponse), pointer :: f_response => null()
    class(HttpServletRequest), pointer :: f_request => null()
    class(StreetAddress), pointer :: f_streetAddress => null()
    character(len=:), allocatable :: f_id
    class(SearchRequest), pointer :: f_searchRequest => null()
  contains
    procedure :: jm_getFormData_0 => InventoryHelper_jm_getFormData_0
    procedure :: jm_viewSummary_0 => InventoryHelper_jm_viewSummary_0
    procedure :: jm_search_0 => InventoryHelper_jm_search_0
  end type


contains

  function InventoryHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryHelper)
      jresult => object
    end select
  end function

  recursive function InventoryHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(InventoryHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: j_xslFile
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_contentType
    class(SearchParams), pointer :: j_searchParams
    class(StoreFrontData), pointer :: jtemp1
    class(TransformInfoData), pointer :: jtemp2
    class(AcceptableResponseGenerator), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InventoryHelper'
    this%f_id = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_response => HttpServletResponse_jcast(j_pageContext%jm_getResponse_0())
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_NAME))
        jtemp2 => TransformInfoData_jm_getInstance_0()
        j_xslFile = JR_toString(j_propertiesHashMap%jm_get_1(jtemp2%f_TEMPLATEFILENAME))
        if (.true.) then
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
            jtemp3 => AcceptableResponseGenerator_jm_getInstance_0()
            j_contentType = jtemp3%jm_get_1(this%f_request)
            j_searchParams => SearchParams_jnew_1(this%f_request)
            this%f_searchRequest => SearchRequest_jnew_6(j_storeFrontInterface, j_searchParams, j_xslFile, j_contentType, j_propertiesHashMap, j_pageContext)
        end if
        call this%jm_getFormData_0()
  end function

  recursive subroutine InventoryHelper_jm_getFormData_0(this)
    class(InventoryHelper), target :: this
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
  end subroutine

  recursive function InventoryHelper_jm_viewSummary_0(this) result(jresult)
    class(InventoryHelper), target :: this
    character(len=:), allocatable :: jresult
    class(InventoryViewSearchInterface), pointer :: j_inventoryViewSearchInterface
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_inventoryViewSearchInterface => InventoryViewFactory_jm_getInstance_1(this%f_searchRequest)
            j_result = j_inventoryViewSearchInterface%jm_getProduct_1(this%f_id)
            associate (jstatic_N73216 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73216%jm_contains_1(jtemp4%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successfull Inventory View Summary', this, 'viewSummary()')
            end if
            end associate
            jresult = j_result
            return
  end function

  recursive function InventoryHelper_jm_search_0(this) result(jresult)
    class(InventoryHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_keywords
    class(InventoryViewSearchInterface), pointer :: j_inventoryViewSearchInterface
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(HashMap), pointer :: jtemp6
    class(SearchParams), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    logical :: jsc_N73740
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringUtil => StringUtil_jm_getInstance_0()
            jtemp7 => this%f_searchRequest%jm_getParams_0()
            jtemp6 => jtemp7%jm_get_0()
            j_keywords = JR_toString(jtemp6%jm_get_1(this%f_basicItemData%f_KEYWORDS))
            jsc_N73740 = .false.
            if (.not. jsc_N73740) then
                jsc_N73740 = (JR_compareTo(j_keywords, j_stringUtil%f_EMPTY_STRING) == 0)
            end if
            if (jsc_N73740) then
                jresult = 'Please enter a keyword in the search field above the Search button.'
                return
            end if
            j_inventoryViewSearchInterface => InventoryViewFactory_jm_getInstance_1(this%f_searchRequest)
            j_result = j_inventoryViewSearchInterface%jm_searchSingleDynamicPage_0()
            associate (jstatic_N73935 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73935%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successful Inventory Dynamic Search', this, 'searchSingleDynamicPage()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module InventoryHelper_m

