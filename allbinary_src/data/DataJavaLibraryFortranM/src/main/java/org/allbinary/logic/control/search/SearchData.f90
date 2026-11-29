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
module SearchData_m
  use JR_m
  implicit none

  type, extends(JObject) :: SearchData
  end type

  character(len=:), allocatable, save :: SearchData_jcell_TOTAL_NUMBER_PAGES
  logical, save :: SearchData_jset_TOTAL_NUMBER_PAGES = .false.
  character(len=:), allocatable, save :: SearchData_jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE
  logical, save :: SearchData_jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = .false.
  character(len=:), allocatable, save :: SearchData_jcell_TOTAL_NUMBER_ITEMS
  logical, save :: SearchData_jset_TOTAL_NUMBER_ITEMS = .false.
  integer(4), save :: SearchData_jcell_DEFAULT_PAGE_LENGTH
  logical, save :: SearchData_jset_DEFAULT_PAGE_LENGTH = .false.
  character(len=:), allocatable, save :: SearchData_jcell_GENERATESTATICPAGES
  logical, save :: SearchData_jset_GENERATESTATICPAGES = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SEARCHBYSUMMARY
  logical, save :: SearchData_jset_SEARCHBYSUMMARY = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SEARCHBYDESCRIPTION
  logical, save :: SearchData_jset_SEARCHBYDESCRIPTION = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SEARCHBYCATEGORY
  logical, save :: SearchData_jset_SEARCHBYCATEGORY = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SEARCHCATEGORIES
  logical, save :: SearchData_jset_SEARCHCATEGORIES = .false.
  character(len=:), allocatable, save :: SearchData_jcell_FILENAME
  logical, save :: SearchData_jset_FILENAME = .false.
  character(len=:), allocatable, save :: SearchData_jcell_COLUMNNAME
  logical, save :: SearchData_jset_COLUMNNAME = .false.
  character(len=:), allocatable, save :: SearchData_jcell_COLUMNVALUE
  logical, save :: SearchData_jset_COLUMNVALUE = .false.
  character(len=:), allocatable, save :: SearchData_jcell_PARAMS
  logical, save :: SearchData_jset_PARAMS = .false.
  character(len=:), allocatable, save :: SearchData_jcell_LENGTH
  logical, save :: SearchData_jset_LENGTH = .false.
  character(len=:), allocatable, save :: SearchData_jcell_ORDER
  logical, save :: SearchData_jset_ORDER = .false.
  character(len=:), allocatable, save :: SearchData_jcell_PAGE
  logical, save :: SearchData_jset_PAGE = .false.
  character(len=:), allocatable, save :: SearchData_jcell_FIELDS
  logical, save :: SearchData_jset_FIELDS = .false.
  character(len=:), allocatable, save :: SearchData_jcell_FIELD
  logical, save :: SearchData_jset_FIELD = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SORTBY
  logical, save :: SearchData_jset_SORTBY = .false.
  character(len=:), allocatable, save :: SearchData_jcell_TYPE
  logical, save :: SearchData_jset_TYPE = .false.
  character(len=:), allocatable, save :: SearchData_jcell_PAGE_INFO
  logical, save :: SearchData_jset_PAGE_INFO = .false.
  character(len=:), allocatable, save :: SearchData_jcell_SEARCH
  logical, save :: SearchData_jset_SEARCH = .false.
  character(len=:), allocatable, save :: SearchData_jcell_MAKEPUBLIC
  logical, save :: SearchData_jset_MAKEPUBLIC = .false.

contains

  function SearchData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SearchData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SearchData)
      jresult => object
    end select
  end function

  function SearchData_jstatic_TOTAL_NUMBER_PAGES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_TOTAL_NUMBER_PAGES) then
      SearchData_jset_TOTAL_NUMBER_PAGES = .true.
      SearchData_jcell_TOTAL_NUMBER_PAGES = 'SEARCHDATA_TOTALNUMBEROFPAGES'
    end if
    jresult = SearchData_jcell_TOTAL_NUMBER_PAGES
  end function

  subroutine SearchData_jsetstatic_TOTAL_NUMBER_PAGES(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_TOTAL_NUMBER_PAGES = .true.
    SearchData_jcell_TOTAL_NUMBER_PAGES = jvalue
  end subroutine

  function SearchData_jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) then
      SearchData_jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = .true.
      SearchData_jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = 'SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE'
    end if
    jresult = SearchData_jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE
  end function

  subroutine SearchData_jsetstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = .true.
    SearchData_jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = jvalue
  end subroutine

  function SearchData_jstatic_TOTAL_NUMBER_ITEMS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_TOTAL_NUMBER_ITEMS) then
      SearchData_jset_TOTAL_NUMBER_ITEMS = .true.
      SearchData_jcell_TOTAL_NUMBER_ITEMS = 'SEARCHDATA_TOTALNUMBEROFITEMS'
    end if
    jresult = SearchData_jcell_TOTAL_NUMBER_ITEMS
  end function

  subroutine SearchData_jsetstatic_TOTAL_NUMBER_ITEMS(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_TOTAL_NUMBER_ITEMS = .true.
    SearchData_jcell_TOTAL_NUMBER_ITEMS = jvalue
  end subroutine

  function SearchData_jstatic_DEFAULT_PAGE_LENGTH() result(jresult)
    integer(4) :: jresult
    if (.not. SearchData_jset_DEFAULT_PAGE_LENGTH) then
      SearchData_jset_DEFAULT_PAGE_LENGTH = .true.
      SearchData_jcell_DEFAULT_PAGE_LENGTH = 10
    end if
    jresult = SearchData_jcell_DEFAULT_PAGE_LENGTH
  end function

  subroutine SearchData_jsetstatic_DEFAULT_PAGE_LENGTH(jvalue)
    integer(4), value :: jvalue
    SearchData_jset_DEFAULT_PAGE_LENGTH = .true.
    SearchData_jcell_DEFAULT_PAGE_LENGTH = jvalue
  end subroutine

  function SearchData_jstatic_GENERATESTATICPAGES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_GENERATESTATICPAGES) then
      SearchData_jset_GENERATESTATICPAGES = .true.
      SearchData_jcell_GENERATESTATICPAGES = 'Generate Static Pages'
    end if
    jresult = SearchData_jcell_GENERATESTATICPAGES
  end function

  subroutine SearchData_jsetstatic_GENERATESTATICPAGES(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_GENERATESTATICPAGES = .true.
    SearchData_jcell_GENERATESTATICPAGES = jvalue
  end subroutine

  function SearchData_jstatic_SEARCHBYSUMMARY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SEARCHBYSUMMARY) then
      SearchData_jset_SEARCHBYSUMMARY = .true.
      SearchData_jcell_SEARCHBYSUMMARY = 'Search By Summary'
    end if
    jresult = SearchData_jcell_SEARCHBYSUMMARY
  end function

  subroutine SearchData_jsetstatic_SEARCHBYSUMMARY(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SEARCHBYSUMMARY = .true.
    SearchData_jcell_SEARCHBYSUMMARY = jvalue
  end subroutine

  function SearchData_jstatic_SEARCHBYDESCRIPTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SEARCHBYDESCRIPTION) then
      SearchData_jset_SEARCHBYDESCRIPTION = .true.
      SearchData_jcell_SEARCHBYDESCRIPTION = 'Search By Description'
    end if
    jresult = SearchData_jcell_SEARCHBYDESCRIPTION
  end function

  subroutine SearchData_jsetstatic_SEARCHBYDESCRIPTION(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SEARCHBYDESCRIPTION = .true.
    SearchData_jcell_SEARCHBYDESCRIPTION = jvalue
  end subroutine

  function SearchData_jstatic_SEARCHBYCATEGORY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SEARCHBYCATEGORY) then
      SearchData_jset_SEARCHBYCATEGORY = .true.
      SearchData_jcell_SEARCHBYCATEGORY = 'Search By Category'
    end if
    jresult = SearchData_jcell_SEARCHBYCATEGORY
  end function

  subroutine SearchData_jsetstatic_SEARCHBYCATEGORY(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SEARCHBYCATEGORY = .true.
    SearchData_jcell_SEARCHBYCATEGORY = jvalue
  end subroutine

  function SearchData_jstatic_SEARCHCATEGORIES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SEARCHCATEGORIES) then
      SearchData_jset_SEARCHCATEGORIES = .true.
      SearchData_jcell_SEARCHCATEGORIES = 'Search Categories'
    end if
    jresult = SearchData_jcell_SEARCHCATEGORIES
  end function

  subroutine SearchData_jsetstatic_SEARCHCATEGORIES(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SEARCHCATEGORIES = .true.
    SearchData_jcell_SEARCHCATEGORIES = jvalue
  end subroutine

  function SearchData_jstatic_FILENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_FILENAME) then
      SearchData_jset_FILENAME = .true.
      SearchData_jcell_FILENAME = 'SEARCHDATA_BASEFILENAME'
    end if
    jresult = SearchData_jcell_FILENAME
  end function

  subroutine SearchData_jsetstatic_FILENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_FILENAME = .true.
    SearchData_jcell_FILENAME = jvalue
  end subroutine

  function SearchData_jstatic_COLUMNNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_COLUMNNAME) then
      SearchData_jset_COLUMNNAME = .true.
      SearchData_jcell_COLUMNNAME = 'COLUMN_NAME'
    end if
    jresult = SearchData_jcell_COLUMNNAME
  end function

  subroutine SearchData_jsetstatic_COLUMNNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_COLUMNNAME = .true.
    SearchData_jcell_COLUMNNAME = jvalue
  end subroutine

  function SearchData_jstatic_COLUMNVALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_COLUMNVALUE) then
      SearchData_jset_COLUMNVALUE = .true.
      SearchData_jcell_COLUMNVALUE = 'COLUMN_VALUE'
    end if
    jresult = SearchData_jcell_COLUMNVALUE
  end function

  subroutine SearchData_jsetstatic_COLUMNVALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_COLUMNVALUE = .true.
    SearchData_jcell_COLUMNVALUE = jvalue
  end subroutine

  function SearchData_jstatic_PARAMS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_PARAMS) then
      SearchData_jset_PARAMS = .true.
      SearchData_jcell_PARAMS = 'SEARCHDATA_PARAMS'
    end if
    jresult = SearchData_jcell_PARAMS
  end function

  subroutine SearchData_jsetstatic_PARAMS(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_PARAMS = .true.
    SearchData_jcell_PARAMS = jvalue
  end subroutine

  function SearchData_jstatic_LENGTH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_LENGTH) then
      SearchData_jset_LENGTH = .true.
      SearchData_jcell_LENGTH = 'SEARCHDATA_LENGTH'
    end if
    jresult = SearchData_jcell_LENGTH
  end function

  subroutine SearchData_jsetstatic_LENGTH(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_LENGTH = .true.
    SearchData_jcell_LENGTH = jvalue
  end subroutine

  function SearchData_jstatic_ORDER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_ORDER) then
      SearchData_jset_ORDER = .true.
      SearchData_jcell_ORDER = 'SEARCHDATA_ORDER'
    end if
    jresult = SearchData_jcell_ORDER
  end function

  subroutine SearchData_jsetstatic_ORDER(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_ORDER = .true.
    SearchData_jcell_ORDER = jvalue
  end subroutine

  function SearchData_jstatic_PAGE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_PAGE) then
      SearchData_jset_PAGE = .true.
      SearchData_jcell_PAGE = 'SEARCHDATA_PAGE'
    end if
    jresult = SearchData_jcell_PAGE
  end function

  subroutine SearchData_jsetstatic_PAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_PAGE = .true.
    SearchData_jcell_PAGE = jvalue
  end subroutine

  function SearchData_jstatic_FIELDS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_FIELDS) then
      SearchData_jset_FIELDS = .true.
      SearchData_jcell_FIELDS = 'SEARCHDATA_FIELDS'
    end if
    jresult = SearchData_jcell_FIELDS
  end function

  subroutine SearchData_jsetstatic_FIELDS(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_FIELDS = .true.
    SearchData_jcell_FIELDS = jvalue
  end subroutine

  function SearchData_jstatic_FIELD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_FIELD) then
      SearchData_jset_FIELD = .true.
      SearchData_jcell_FIELD = 'SEARCHDATA_FIELD'
    end if
    jresult = SearchData_jcell_FIELD
  end function

  subroutine SearchData_jsetstatic_FIELD(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_FIELD = .true.
    SearchData_jcell_FIELD = jvalue
  end subroutine

  function SearchData_jstatic_SORTBY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SORTBY) then
      SearchData_jset_SORTBY = .true.
      SearchData_jcell_SORTBY = 'SEARCHDATA_SORTBY'
    end if
    jresult = SearchData_jcell_SORTBY
  end function

  subroutine SearchData_jsetstatic_SORTBY(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SORTBY = .true.
    SearchData_jcell_SORTBY = jvalue
  end subroutine

  function SearchData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_TYPE) then
      SearchData_jset_TYPE = .true.
      SearchData_jcell_TYPE = 'SEARCHDATA_TYPE'
    end if
    jresult = SearchData_jcell_TYPE
  end function

  subroutine SearchData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_TYPE = .true.
    SearchData_jcell_TYPE = jvalue
  end subroutine

  function SearchData_jstatic_PAGE_INFO() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_PAGE_INFO) then
      SearchData_jset_PAGE_INFO = .true.
      SearchData_jcell_PAGE_INFO = 'pageInfo'
    end if
    jresult = SearchData_jcell_PAGE_INFO
  end function

  subroutine SearchData_jsetstatic_PAGE_INFO(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_PAGE_INFO = .true.
    SearchData_jcell_PAGE_INFO = jvalue
  end subroutine

  function SearchData_jstatic_SEARCH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_SEARCH) then
      SearchData_jset_SEARCH = .true.
      SearchData_jcell_SEARCH = 'search'
    end if
    jresult = SearchData_jcell_SEARCH
  end function

  subroutine SearchData_jsetstatic_SEARCH(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_SEARCH = .true.
    SearchData_jcell_SEARCH = jvalue
  end subroutine

  function SearchData_jstatic_MAKEPUBLIC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SearchData_jset_MAKEPUBLIC) then
      SearchData_jset_MAKEPUBLIC = .true.
      SearchData_jcell_MAKEPUBLIC = 'Make Public'
    end if
    jresult = SearchData_jcell_MAKEPUBLIC
  end function

  subroutine SearchData_jsetstatic_MAKEPUBLIC(jvalue)
    character(len=*), intent(in) :: jvalue
    SearchData_jset_MAKEPUBLIC = .true.
    SearchData_jcell_MAKEPUBLIC = jvalue
  end subroutine

  recursive function SearchData_jnew_0() result(this)
    class(SearchData), pointer :: this
    allocate(this)
    this%jclass = 'SearchData'
        continue
  end function
end module SearchData_m

