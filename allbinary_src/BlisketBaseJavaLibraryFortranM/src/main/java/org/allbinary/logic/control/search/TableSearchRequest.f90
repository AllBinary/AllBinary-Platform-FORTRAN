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
module TableSearchRequest_m
  use JR_m
  use ModDomHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use Document_m
  use Node_m
  use SearchParams_m
  use SearchData_m
  implicit none

  type, extends(JObject) :: TableSearchRequest
    character(len=:), allocatable :: f_xslFile
    character(len=:), allocatable :: f_pageName
    character(len=:), allocatable :: f_contentType
    character(len=:), allocatable :: f_keywords
    class(SearchParams), pointer :: f_searchParams => null()
  contains
    procedure :: jm_setKeywords_1 => TableSearchRequest_jm_setKeywords_1
    procedure :: jm_setParams_1 => TableSearchRequest_jm_setParams_1
    procedure :: jm_setXslFile_1 => TableSearchRequest_jm_setXslFile_1
    procedure :: jm_setFileBaseName_1 => TableSearchRequest_jm_setFileBaseName_1
    procedure :: jm_setContentType_1 => TableSearchRequest_jm_setContentType_1
    procedure :: jm_getKeywords_0 => TableSearchRequest_jm_getKeywords_0
    procedure :: jm_getParams_0 => TableSearchRequest_jm_getParams_0
    procedure :: jm_getXslFile_0 => TableSearchRequest_jm_getXslFile_0
    procedure :: jm_getFileBaseName_0 => TableSearchRequest_jm_getFileBaseName_0
    procedure :: jm_getContentType_0 => TableSearchRequest_jm_getContentType_0
    procedure :: jm_getFileBaseNameNode_1 => TableSearchRequest_jm_getFileBaseNameNode_1
  end type


contains

  function TableSearchRequest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TableSearchRequest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TableSearchRequest)
      jresult => object
    end select
  end function

  recursive function TableSearchRequest_jnew_4(j_keywords, j_searchParams, j_xslFile, j_contentType) result(this)
    character(len=*), intent(in) :: j_keywords
    class(SearchParams), target, optional :: j_searchParams
    character(len=*), intent(in) :: j_xslFile
    character(len=*), intent(in) :: j_contentType
    class(TableSearchRequest), pointer :: this
    allocate(this)
    this%jclass = 'TableSearchRequest'
    this%f_xslFile = ''
    this%f_pageName = ''
    this%f_contentType = ''
    this%f_keywords = ''
    
    
    
    
    
        this%f_keywords = j_keywords
        this%f_searchParams => j_searchParams
        this%f_xslFile = j_xslFile
        this%f_pageName = this%f_pageName
        this%f_contentType = j_contentType
  end function

  recursive subroutine TableSearchRequest_jm_setKeywords_1(this, j_value)
    class(TableSearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_keywords = j_value
  end subroutine

  recursive subroutine TableSearchRequest_jm_setParams_1(this, j_searchParams)
    class(TableSearchRequest), target :: this
    class(SearchParams), target, optional :: j_searchParams
        this%f_searchParams => j_searchParams
  end subroutine

  recursive subroutine TableSearchRequest_jm_setXslFile_1(this, j_value)
    class(TableSearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_xslFile = j_value
  end subroutine

  recursive subroutine TableSearchRequest_jm_setFileBaseName_1(this, j_value)
    class(TableSearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_pageName = j_value
  end subroutine

  recursive subroutine TableSearchRequest_jm_setContentType_1(this, j_value)
    class(TableSearchRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_contentType = j_value
  end subroutine

  recursive function TableSearchRequest_jm_getKeywords_0(this) result(jresult)
    class(TableSearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_keywords
        return
  end function

  recursive function TableSearchRequest_jm_getParams_0(this) result(jresult)
    class(TableSearchRequest), target :: this
    class(SearchParams), pointer :: jresult
        jresult => this%f_searchParams
        return
  end function

  recursive function TableSearchRequest_jm_getXslFile_0(this) result(jresult)
    class(TableSearchRequest), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_path
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
        jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        j_path = ((URLGLOBALS_jm_getMainPath_0() // jtemp1%f_XSLPATH) // this%f_xslFile)
        jresult = j_path
        return
  end function

  recursive function TableSearchRequest_jm_getFileBaseName_0(this) result(jresult)
    class(TableSearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_pageName
        return
  end function

  recursive function TableSearchRequest_jm_getContentType_0(this) result(jresult)
    class(TableSearchRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_contentType
        return
  end function

  recursive function TableSearchRequest_jm_getFileBaseNameNode_1(this, j_document) result(jresult)
    class(TableSearchRequest), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_FILENAME(), this%jm_getFileBaseName_0())
        return
  end function
end module TableSearchRequest_m

