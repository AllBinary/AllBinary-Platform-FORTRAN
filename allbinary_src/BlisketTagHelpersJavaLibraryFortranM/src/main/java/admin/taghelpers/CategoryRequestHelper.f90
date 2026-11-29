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
module CategoryRequestHelper_m
  use JR_m
  use HashMap_m
  use Map_m
  use Set_m
  use CategoryComponent_m
  use CategoryData_m
  use CategoryInterface_m
  use StoreCategoryFactory_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use CategoryLoaderFactory_m
  use CategoryLoaderInterface_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use TransformInfoBasic_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  implicit none

  type, extends(ModifyTable) :: CategoryRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(HttpServletRequest), pointer :: f_request => null()
    class(CategoryLoaderInterface), pointer :: f_categoryLoaderInterface => null()
    class(CategoryInterface), pointer :: f_categoryInterface => null()
    class(CategoryInterface), pointer :: f_childCategoryInterface => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_getXmlData_0 => CategoryRequestHelper_jm_getXmlData_0
    procedure :: jm_setCategoryLoader_1 => CategoryRequestHelper_jm_setCategoryLoader_1
    procedure :: jm_insert_0 => CategoryRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => CategoryRequestHelper_jm_delete_0
    procedure :: jm_viewCategory_0 => CategoryRequestHelper_jm_viewCategory_0
    procedure :: jm_viewCategories_0 => CategoryRequestHelper_jm_viewCategories_0
    procedure :: jm_update_0 => CategoryRequestHelper_jm_update_0
  end type

  character(len=:), allocatable, save :: CategoryRequestHelper_jcell_categoryRequest
  logical, save :: CategoryRequestHelper_jset_categoryRequest = .false.

contains

  function CategoryRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryRequestHelper)
      jresult => object
    end select
  end function

  function CategoryRequestHelper_jstatic_categoryRequest() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(CategoryData), pointer :: jtemp6
    if (.not. CategoryRequestHelper_jset_categoryRequest) then
      CategoryRequestHelper_jset_categoryRequest = .true.
      jtemp6 => CategoryData_jm_getInstance_0()
    jtemp5 => StringMaker_jnew_0()
    jtemp4 => jtemp5%jm_append_1('<')
    jtemp3 => jtemp4%jm_append_1(jtemp6%f_REQUEST)
    jtemp2 => jtemp3%jm_append_1('>')
    CategoryRequestHelper_jcell_categoryRequest = jtemp2%jm_toString_0()
    end if
    jresult = CategoryRequestHelper_jcell_categoryRequest
  end function

  subroutine CategoryRequestHelper_jsetstatic_categoryRequest(jvalue)
    character(len=*), intent(in) :: jvalue
    CategoryRequestHelper_jset_categoryRequest = .true.
    CategoryRequestHelper_jcell_categoryRequest = jvalue
  end subroutine

  recursive function CategoryRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(CategoryRequestHelper), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
        continue ! try
            this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
            this%f_pageContext => j_pageContext
            this%f_hashMap => j_hashMap
            call this%jm_getXmlData_0()
  end function

  recursive subroutine CategoryRequestHelper_jm_getXmlData_0(this)
    class(CategoryRequestHelper), target :: this
    class(JObject), pointer :: j_map
    class(CategoryData), pointer :: j_categoryData
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_xmlRequest
    integer(4) :: j_index
    class(Document), pointer :: j_document
    class(Node), pointer :: j_requestNode
    class(Node), pointer :: j_parentCategoryNode
    class(Node), pointer :: j_categoryNode
    class(Node), pointer :: j_childCategoryNode
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(StoreCategoryFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(StoreCategoryFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    logical :: jsc_N74285
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_map => this%f_request%jm_getParameterMap_0()
            j_categoryData => CategoryData_jm_getInstance_0()
            j_keys => j_map%jm_keySet_0()
            j_keyArray = j_keys%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            if ((j_size > 0)) then
                j_xmlRequest = JR_toString(j_keyArray((0) + 1)%v)
                j_index = 1
                do
                    jsc_N74285 = (j_index < j_size)
                    if (jsc_N74285) then
                        jsc_N74285 = (.not. JR_startsWith(j_xmlRequest, CategoryRequestHelper_jstatic_categoryRequest()))
                    end if
                    if (.not. (jsc_N74285)) exit
                    j_xmlRequest = JR_toString(j_keyArray((j_index) + 1)%v)
                    if (JR_startsWith(j_xmlRequest, CategoryRequestHelper_jstatic_categoryRequest())) then
                        exit
                    end if
                end do
                associate (jstatic_N74362 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74362%jm_contains_1(jtemp7%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3(j_xmlRequest, this, 'getXmlData()')
                end if
                end associate
                j_document => DomDocumentHelper_jm_create_1(j_xmlRequest)
                j_requestNode => DomSearchHelper_jm_getNode_2(j_categoryData%f_REQUEST, j_document%jm_getChildNodes_0())
                associate (jstatic_N74597 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74597%jm_contains_1(jtemp8%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3(XmlDocumentHelper_jm_toString_1(j_document), this, 'getXmlData()')
                end if
                end associate
                call this%jm_setCategoryLoader_1(j_requestNode)
                j_parentCategoryNode => DomSearchHelper_jm_getNode_2(j_categoryData%f_PARENT, j_requestNode%jm_getChildNodes_0())
                j_categoryNode => DomSearchHelper_jm_getNode_2(j_categoryData%f_NAME, j_parentCategoryNode%jm_getChildNodes_0())
                jtemp9 => StoreCategoryFactory_jnew_1(this%f_transformInfoInterface)
                this%f_categoryInterface => CategoryInterface_jcast(jtemp9%jm_getRootInstanceFromNode_1(j_categoryNode))
                this%f_categoryInterface => this%f_categoryLoaderInterface%jm_get_1(this%f_categoryInterface)
                associate (jstatic_N75039 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75039%jm_contains_1(jtemp10%f_TAGHELPER)) then
                    call this%f_categoryInterface%jm_log_0()
                    call this%f_logUtil%jm_putF_3('Loaded Parent Category', this, 'getXmlData()')
                end if
                end associate
                j_childCategoryNode => DomSearchHelper_jm_getNodeNoThrow_2(j_categoryData%f_NAME, j_requestNode%jm_getChildNodes_0())
                if (associated(j_childCategoryNode)) then
                    associate (jstatic_N75301 => LogConfigTypes_jstatic_LOGGING())
                    jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N75301%jm_contains_1(jtemp11%f_TAGHELPER)) then
                        call this%f_logUtil%jm_putF_3('Loading Child Category', this, 'getXmlData()')
                    end if
                    end associate
                    jtemp12 => StoreCategoryFactory_jnew_1(this%f_transformInfoInterface)
                    this%f_childCategoryInterface => CategoryInterface_jcast(jtemp12%jm_getInstance_1(j_childCategoryNode))
                    associate (jstatic_N75477 => LogConfigTypes_jstatic_LOGGING())
                    jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N75477%jm_contains_1(jtemp13%f_TAGHELPER)) then
                        call this%f_childCategoryInterface%jm_log_0()
                        call this%f_logUtil%jm_putF_3('Loaded Child Category', this, 'getXmlData()')
                    end if
                    end associate
                else
                    this%f_childCategoryInterface => this%f_categoryInterface
                end if
            end if
  end subroutine

  recursive subroutine CategoryRequestHelper_jm_setCategoryLoader_1(this, j_requestNode)
    class(CategoryRequestHelper), target :: this
    class(Node), target, optional :: j_requestNode
    class(Node), pointer :: j_storeNameNode
    character(len=:), allocatable :: j_storeName
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(StoreCategoryFactory), pointer :: j_storeCategoryFactory
    class(StoreFrontData), pointer :: jtemp15
        jtemp15 => StoreFrontData_jm_getInstance_0()
        j_storeNameNode => DomSearchHelper_jm_getNode_2(jtemp15%f_NAME, j_requestNode%jm_getChildNodes_0())
        if (associated(j_storeNameNode)) then
            j_storeName = DomNodeHelper_jm_getTextNodeValue_1(j_storeNameNode)
            if (.true.) then
                j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
                this%f_transformInfoInterface => TransformInfoInterface_jcast(TransformInfoBasic_jnew_3(j_storeFrontInterface, this%f_hashMap, this%f_pageContext))
                if ((.not. associated(this%f_transformInfoInterface))) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                j_storeCategoryFactory => StoreCategoryFactory_jnew_1(this%f_transformInfoInterface)
                this%f_categoryLoaderInterface => CategoryLoaderFactory_jm_getInstance_1(j_storeCategoryFactory)
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
  end subroutine

  recursive function CategoryRequestHelper_jm_insert_0(this) result(jresult)
    class(CategoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Successfully Added the following to the Category table'
            associate (jstatic_N76407 => LogConfigTypes_jstatic_LOGGING())
            jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76407%jm_contains_1(jtemp16%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('inserting', this, 'insert()')
            end if
            end associate
            call this%f_categoryLoaderInterface%jm_insert_2(this%f_categoryInterface, this%f_childCategoryInterface)
            associate (jstatic_N76554 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76554%jm_contains_1(jtemp17%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function CategoryRequestHelper_jm_delete_0(this) result(jresult)
    class(CategoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(CategoryData), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp19 => CategoryData_jm_getInstance_0()
            j_success = ((('Successfully Removed ' // jtemp19%f_NAME) // '=') // this%f_childCategoryInterface%jm_getPath_0())
            associate (jstatic_N77003 => LogConfigTypes_jstatic_LOGGING())
            jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77003%jm_contains_1(jtemp20%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Deleting', this, 'delete()')
            end if
            end associate
            call this%f_categoryLoaderInterface%jm_delete_2(this%f_categoryInterface, this%f_childCategoryInterface)
            associate (jstatic_N77150 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77150%jm_contains_1(jtemp21%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function CategoryRequestHelper_jm_viewCategory_0(this) result(jresult)
    class(CategoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Document), pointer :: j_document
    character(len=:), allocatable :: j_xmlString
    character(len=:), allocatable :: j_error
    class(CategoryComponent), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp24 => CategoryComponent_jnew_1(this%f_childCategoryInterface)
            j_document => jtemp24%jm_toXmlDoc_0()
            j_xmlString = XmlDocumentHelper_jm_toString_1(j_document)
            associate (jstatic_N77848 => LogConfigTypes_jstatic_LOGGING())
            jtemp25 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77848%jm_contains_1(jtemp25%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_xmlString, this, 'viewCategory()')
            end if
            end associate
            jresult = j_xmlString
            return
  end function

  recursive function CategoryRequestHelper_jm_viewCategories_0(this) result(jresult)
    class(CategoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(StringUtil), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp27 => StringUtil_jm_getInstance_0()
            j_success = jtemp27%f_EMPTY_STRING
            associate (jstatic_N78251 => LogConfigTypes_jstatic_LOGGING())
            jtemp28 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78251%jm_contains_1(jtemp28%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'viewCategories()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function CategoryRequestHelper_jm_update_0(this) result(jresult)
    class(CategoryRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(LogConfigTypeFactory), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'New Item Successfully added'
            associate (jstatic_N78642 => LogConfigTypes_jstatic_LOGGING())
            jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78642%jm_contains_1(jtemp30%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module CategoryRequestHelper_m

