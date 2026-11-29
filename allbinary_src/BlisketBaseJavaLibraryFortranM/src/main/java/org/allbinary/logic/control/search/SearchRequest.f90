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
module SearchRequest_m
  use JR_m
  use HashMap_m
  use AbContext_m
  use StoreFrontInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use SearchParams_m
  use SearchData_m
  implicit none

  type, extends(AbContext) :: SearchRequest
    character(len=:), allocatable :: f_xslFile
    character(len=:), allocatable :: f_pageName
    character(len=:), allocatable :: f_contentType
    class(SearchParams), pointer :: f_searchParams => null()
    class(StoreFrontInterface), pointer :: f_storeFront => null()
  contains
    procedure :: jm_setStoreFront_1 => SearchRequest_jm_setStoreFront_1
    procedure :: jm_setParams_1 => SearchRequest_jm_setParams_1
    procedure :: jm_setXslFile_1 => SearchRequest_jm_setXslFile_1
    procedure :: jm_setFileBaseName_1 => SearchRequest_jm_setFileBaseName_1
    procedure :: jm_setContentType_1 => SearchRequest_jm_setContentType_1
    procedure :: jm_getStoreFront_0 => SearchRequest_jm_getStoreFront_0
    procedure :: jm_getParams_0 => SearchRequest_jm_getParams_0
    procedure :: jm_getXslFile_0 => SearchRequest_jm_getXslFile_0
    procedure :: jm_getFileBaseName_0 => SearchRequest_jm_getFileBaseName_0
    procedure :: jm_getContentType_0 => SearchRequest_jm_getContentType_0
    procedure :: jm_getFileBaseNameNode_1 => SearchRequest_jm_getFileBaseNameNode_1
  end type


contains

  function SearchRequest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SearchRequest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SearchRequest)
      jresult => object
    end select
  end function

  recursive function SearchRequest_jnew_6(j_storeFront, j_searchParams, j_xslFile, j_contentType, j_propertiesHashMap, j_pageContext) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFront
    class(SearchParams), target, optional :: j_searchParams
    character(len=*), intent(in) :: j_xslFile
    character(len=*), intent(in) :: j_contentType
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(SearchRequest), pointer :: this
    allocate(this)
    this%jclass = 'SearchRequest'
    this%f_xslFile = ''
    this%f_pageName = ''
    this%f_contentType = ''
    
    
    
    
    
        continue ! super()
        this%f_storeFront => j_storeFront
        this%f_searchParams => j_searchParams
        this%f_xslFile = j_xslFile
        this%f_pageName = this%f_pageName
        this%f_contentType = j_contentType
  end function

  recursive subroutine SearchRequest_jm_setStoreFront_1(this, j_storeFront)
    class(SearchRequest), target :: this
    class(StoreFrontInterface), target, optional :: j_storeFront
        this%f_storeFront => j_storeFront
  end subroutine

  recursive subroutine SearchRequest_jm_setParams_1(this, j_searchParams)
    class(SearchRequest), target :: this
    class(SearchParams), target, optional :: j_searchParams
        this%f_searchParams => j_searchParams
  end subroutine

  recursive subroutine SearchRequest_jm_setXslFile_1(this, j_value)
    class(SearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_xslFile = j_value
  end subroutine

  recursive subroutine SearchRequest_jm_setFileBaseName_1(this, j_value)
    class(SearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_pageName = j_value
  end subroutine

  recursive subroutine SearchRequest_jm_setContentType_1(this, j_value)
    class(SearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_contentType = j_value
  end subroutine

  recursive function SearchRequest_jm_getStoreFront_0(this) result(jresult)
    class(SearchRequest), target :: this
    class(StoreFrontInterface), pointer :: jresult
        jresult => this%f_storeFront
        return
  end function

  recursive function SearchRequest_jm_getParams_0(this) result(jresult)
    class(SearchRequest), target :: this
    class(SearchParams), pointer :: jresult
        jresult => this%f_searchParams
        return
  end function

  recursive function SearchRequest_jm_getXslFile_0(this) result(jresult)
    class(SearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_xslFile
        return
  end function

  recursive function SearchRequest_jm_getFileBaseName_0(this) result(jresult)
    class(SearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_pageName
        return
  end function

  recursive function SearchRequest_jm_getContentType_0(this) result(jresult)
    class(SearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_contentType
        return
  end function

  recursive function SearchRequest_jm_getFileBaseNameNode_1(this, j_document) result(jresult)
    class(SearchRequest), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_FILENAME(), this%jm_getFileBaseName_0())
        return
  end function
end module SearchRequest_m

