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
! package org.allbinary.logic.control.search
module SearchParams_m
  use JR_m
  use HashMap_m
  use Set_m
  use ModDomHelper_m
  use ToDomHelper_m
  use StdUtil_m
  use Document_m
  use Node_m
  use Integer_m
  use SearchData_m
  use Integer_m
  implicit none

  type, extends(JObject) :: SearchParams
    class(HashMap), pointer :: f_columnsAndSearchValues => null()
    character(len=:), allocatable :: f_order
    character(len=:), allocatable :: f_sortBy
    character(len=:), allocatable :: f_listLength
    character(len=:), allocatable :: f_startPage
    character(len=:), allocatable :: f_endPage
  contains
    procedure :: jm_add_2 => SearchParams_jm_add_2
    procedure :: jm_setOrder_1 => SearchParams_jm_setOrder_1
    procedure :: jm_setSortBy_1 => SearchParams_jm_setSortBy_1
    procedure :: jm_setLength_1 => SearchParams_jm_setLength_1
    procedure :: jm_setStartPage_1 => SearchParams_jm_setStartPage_1
    procedure :: jm_setEndPage_1 => SearchParams_jm_setEndPage_1
    procedure :: jm_get_0 => SearchParams_jm_get_0
    procedure :: jm_getOrder_0 => SearchParams_jm_getOrder_0
    procedure :: jm_getSortBy_0 => SearchParams_jm_getSortBy_0
    procedure :: jm_getLength_0 => SearchParams_jm_getLength_0
    procedure :: jm_getLengthInt_0 => SearchParams_jm_getLengthInt_0
    procedure :: jm_getStartPage_0 => SearchParams_jm_getStartPage_0
    procedure :: jm_getEndPage_0 => SearchParams_jm_getEndPage_0
    procedure :: jm_getStartPageInt_0 => SearchParams_jm_getStartPageInt_0
    procedure :: jm_getEndPageInt_0 => SearchParams_jm_getEndPageInt_0
    procedure :: jm_getParamsNode_1 => SearchParams_jm_getParamsNode_1
    procedure :: jm_getFieldsNode_1 => SearchParams_jm_getFieldsNode_1
    procedure :: jm_getOrderNode_1 => SearchParams_jm_getOrderNode_1
    procedure :: jm_getSortByNode_1 => SearchParams_jm_getSortByNode_1
    procedure :: jm_getLengthNode_1 => SearchParams_jm_getLengthNode_1
  end type


contains

  function SearchParams_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SearchParams), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SearchParams)
      jresult => object
    end select
  end function

  recursive function SearchParams_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(SearchParams), pointer :: this
    character(len=:), allocatable :: j_page
    integer(4) :: j_index
    character(len=:), allocatable :: j_columnName
    character(len=:), allocatable :: j_columnValue
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SearchParams'
    this%f_order = ''
    this%f_sortBy = ''
    this%f_listLength = ''
    this%f_startPage = ''
    this%f_endPage = ''
    
    
    
    
    
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_columnsAndSearchValues => jtemp1%jm_createHashMap_0()
        call this%jm_setLength_1(j_request%jm_getParameter_1(SearchData_jstatic_LENGTH()))
        call this%jm_setOrder_1(j_request%jm_getParameter_1(SearchData_jstatic_ORDER()))
        j_page = j_request%jm_getParameter_1(SearchData_jstatic_PAGE())
        call this%jm_setStartPage_1(j_page)
        call this%jm_setEndPage_1(j_page)
        call this%jm_setSortBy_1(j_request%jm_getParameter_1(SearchData_jstatic_SORTBY()))
        j_index = 0
        j_columnName = j_request%jm_getParameter_1((SearchData_jstatic_COLUMNNAME() // '[0]'))
        j_columnValue = j_request%jm_getParameter_1((SearchData_jstatic_COLUMNVALUE() // '[0]'))
        do while (.true.)
            call this%jm_add_2(j_columnName, j_columnValue)
            j_index = j_index + 1
            j_columnName = j_request%jm_getParameter_1((((SearchData_jstatic_COLUMNNAME() // '[') // JR_intString(j_index)) // ']'))
            j_columnValue = j_request%jm_getParameter_1((((SearchData_jstatic_COLUMNVALUE() // '[') // JR_intString(j_index)) // ']'))
        end do
  end function

  recursive subroutine SearchParams_jm_add_2(this, j_column, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_column
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_columnsAndSearchValues%jm_put_2(j_column, j_value)
  end subroutine

  recursive subroutine SearchParams_jm_setOrder_1(this, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_value
        this%f_order = j_value
  end subroutine

  recursive subroutine SearchParams_jm_setSortBy_1(this, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_value
        this%f_sortBy = j_value
  end subroutine

  recursive subroutine SearchParams_jm_setLength_1(this, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_value
        this%f_listLength = j_value
  end subroutine

  recursive subroutine SearchParams_jm_setStartPage_1(this, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_value
        this%f_startPage = j_value
  end subroutine

  recursive subroutine SearchParams_jm_setEndPage_1(this, j_value)
    class(SearchParams), target :: this
    character(len=*), intent(in) :: j_value
        this%f_endPage = j_value
  end subroutine

  recursive function SearchParams_jm_get_0(this) result(jresult)
    class(SearchParams), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_columnsAndSearchValues
        return
  end function

  recursive function SearchParams_jm_getOrder_0(this) result(jresult)
    class(SearchParams), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_order
        return
  end function

  recursive function SearchParams_jm_getSortBy_0(this) result(jresult)
    class(SearchParams), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_sortBy
        return
  end function

  recursive function SearchParams_jm_getLength_0(this) result(jresult)
    class(SearchParams), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_listLength
        return
  end function

  recursive function SearchParams_jm_getLengthInt_0(this) result(jresult)
    class(SearchParams), target :: this
    integer(4) :: jresult
        if (.true.) then
            jresult = this%f_listLength
            return
        else
            jresult = 0
        return
        end if
  end function

  recursive function SearchParams_jm_getStartPage_0(this) result(jresult)
    class(SearchParams), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_startPage
        return
  end function

  recursive function SearchParams_jm_getEndPage_0(this) result(jresult)
    class(SearchParams), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_endPage
        return
  end function

  recursive function SearchParams_jm_getStartPageInt_0(this) result(jresult)
    class(SearchParams), target :: this
    integer(4) :: jresult
        if (.true.) then
            jresult = this%f_startPage
            return
        else
            jresult = 0
        return
        end if
  end function

  recursive function SearchParams_jm_getEndPageInt_0(this) result(jresult)
    class(SearchParams), target :: this
    integer(4) :: jresult
        if (.true.) then
            jresult = this%f_endPage
            return
        else
            jresult = 0
        return
        end if
  end function

  recursive function SearchParams_jm_getParamsNode_1(this, j_document) result(jresult)
    class(SearchParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_paramsNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_paramsNode => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_PARAMS(), SearchData_jstatic_PARAMS())
        call j_paramsNode%jm_appendChild_1(this%jm_getFieldsNode_1(j_document))
        call j_paramsNode%jm_appendChild_1(this%jm_getOrderNode_1(j_document))
        call j_paramsNode%jm_appendChild_1(this%jm_getSortByNode_1(j_document))
        call j_paramsNode%jm_appendChild_1(this%jm_getLengthNode_1(j_document))
        jresult => j_paramsNode
        return
  end function

  recursive function SearchParams_jm_getFieldsNode_1(this, j_document) result(jresult)
    class(SearchParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_fieldsNode
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_searchValueArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_searchValue
    integer(4) :: j_index
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 = this%f_columnsAndSearchValues%jm_size_0()
        j_fieldsNode => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_FIELDS(), jtemp2%jm_toString_0())
        j_set => this%f_columnsAndSearchValues%jm_keySet_0()
        j_searchValueArray = j_set%jm_toArray_0()
        j_size = size(j_searchValueArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_key = JR_toString(j_searchValueArray((j_index) + 1)%v)
            j_searchValue = JR_toString(this%f_columnsAndSearchValues%jm_get_1(j_key))
            call j_fieldsNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_4(j_document, SearchData_jstatic_FIELD(), j_key, ToDomHelper_jm_convertNull_1(j_searchValue)))
            j_index = j_index + 1
        end do
        jresult => j_fieldsNode
        return
  end function

  recursive function SearchParams_jm_getOrderNode_1(this, j_document) result(jresult)
    class(SearchParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_ORDER(), ToDomHelper_jm_convertNull_1(this%jm_getOrder_0()))
        return
  end function

  recursive function SearchParams_jm_getSortByNode_1(this, j_document) result(jresult)
    class(SearchParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_SORTBY(), ToDomHelper_jm_convertNull_1(this%jm_getSortBy_0()))
        return
  end function

  recursive function SearchParams_jm_getLengthNode_1(this, j_document) result(jresult)
    class(SearchParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_LENGTH(), ToDomHelper_jm_convertNull_1(this%jm_getLength_0()))
        return
  end function
end module SearchParams_m

