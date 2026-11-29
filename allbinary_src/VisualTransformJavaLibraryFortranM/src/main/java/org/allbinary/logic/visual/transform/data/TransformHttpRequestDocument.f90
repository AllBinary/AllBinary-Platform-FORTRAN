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
! package org.allbinary.logic.visual.transform.data
module TransformHttpRequestDocument_m
  use JR_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use AcceptableResponseGenerator_m
  use WeblisketSession_m
  use LogUtil_m
  use SearchRequest_m
  use StringMaker_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformDocumentInterface_m
  implicit none

  type, extends(TransformDocumentInterface) :: TransformHttpRequestDocument
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Node), pointer :: f_baseNode => null()
    class(Document), pointer :: f_document => null()
  contains
    procedure :: jm_getBaseNode_0 => TransformHttpRequestDocument_jm_getBaseNode_0
    procedure :: jm_getDoc_0 => TransformHttpRequestDocument_jm_getDoc_0
    procedure :: jm_log_0 => TransformHttpRequestDocument_jm_log_0
  end type

  character(len=:), allocatable, save :: TransformHttpRequestDocument_jcell_language
  logical, save :: TransformHttpRequestDocument_jset_language = .false.
  character(len=:), allocatable, save :: TransformHttpRequestDocument_jcell_local
  logical, save :: TransformHttpRequestDocument_jset_local = .false.

contains

  function TransformHttpRequestDocument_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformHttpRequestDocument), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformHttpRequestDocument)
      jresult => object
    end select
  end function

  function TransformHttpRequestDocument_jstatic_language() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformHttpRequestDocument_jset_language) then
      TransformHttpRequestDocument_jset_language = .true.
      TransformHttpRequestDocument_jcell_language = 'en'
    end if
    jresult = TransformHttpRequestDocument_jcell_language
  end function

  subroutine TransformHttpRequestDocument_jsetstatic_language(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformHttpRequestDocument_jset_language = .true.
    TransformHttpRequestDocument_jcell_language = jvalue
  end subroutine

  function TransformHttpRequestDocument_jstatic_local() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformHttpRequestDocument_jset_local) then
      TransformHttpRequestDocument_jset_local = .true.
      TransformHttpRequestDocument_jcell_local = 'US'
    end if
    jresult = TransformHttpRequestDocument_jcell_local
  end function

  subroutine TransformHttpRequestDocument_jsetstatic_local(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformHttpRequestDocument_jset_local = .true.
    TransformHttpRequestDocument_jcell_local = jvalue
  end subroutine

  recursive function TransformHttpRequestDocument_jnew_2(j_pageContext, j_weblisketSession) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(WeblisketSession), target, optional :: j_weblisketSession
    class(TransformHttpRequestDocument), pointer :: this
    character(len=:), allocatable :: j_contentType
    class(Node), pointer :: j_contentTypeNode
    class(Node), pointer :: j_languageTypeNode
    class(Node), pointer :: j_localTypeNode
    class(AcceptableResponseGenerator), pointer :: jtemp1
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
    allocate(this)
    this%jclass = 'TransformHttpRequestDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! try
            jtemp1 => AcceptableResponseGenerator_jm_getInstance_0()
            j_contentType = jtemp1%jm_get_1(HttpServletRequest_jcast(j_pageContext%jm_getRequest_0()))
            this%f_document => DomDocumentHelper_jm_create_0()
            j_contentTypeNode => this%f_document%jm_createElement_1(j_contentType)
            j_languageTypeNode => this%f_document%jm_createElement_1(TransformHttpRequestDocument_jstatic_language())
            j_localTypeNode => this%f_document%jm_createElement_1(TransformHttpRequestDocument_jstatic_local())
            this%f_baseNode => j_localTypeNode
            call j_languageTypeNode%jm_appendChild_1(j_localTypeNode)
            call j_contentTypeNode%jm_appendChild_1(j_languageTypeNode)
            call this%f_document%jm_appendChild_1(j_contentTypeNode)
            associate (jstatic_N71337 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71337%jm_contains_1(jtemp2%f_SQLTAGSERROR)) then
                call this%f_logUtil%jm_putF_3(this%jm_log_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
            end if
            end associate
  end function

  recursive function TransformHttpRequestDocument_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(TransformHttpRequestDocument), pointer :: this
    character(len=:), allocatable :: j_contentType
    class(Node), pointer :: j_contentTypeNode
    class(Node), pointer :: j_languageTypeNode
    class(Node), pointer :: j_localTypeNode
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformHttpRequestDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! try
            j_contentType = j_searchRequest%jm_getContentType_0()
            this%f_document => DomDocumentHelper_jm_create_0()
            j_contentTypeNode => this%f_document%jm_createElement_1(j_contentType)
            j_languageTypeNode => this%f_document%jm_createElement_1(TransformHttpRequestDocument_jstatic_language())
            j_localTypeNode => this%f_document%jm_createElement_1(TransformHttpRequestDocument_jstatic_local())
            this%f_baseNode => j_localTypeNode
            call j_languageTypeNode%jm_appendChild_1(j_localTypeNode)
            call j_contentTypeNode%jm_appendChild_1(j_languageTypeNode)
            call this%f_document%jm_appendChild_1(j_contentTypeNode)
  end function

  recursive function TransformHttpRequestDocument_jm_getBaseNode_0(this) result(jresult)
    class(TransformHttpRequestDocument), target :: this
    class(Node), pointer :: jresult
        jresult => this%f_baseNode
        return
  end function

  recursive function TransformHttpRequestDocument_jm_getDoc_0(this) result(jresult)
    class(TransformHttpRequestDocument), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_document
        return
  end function

  recursive function TransformHttpRequestDocument_jm_log_0(this) result(jresult)
    class(TransformHttpRequestDocument), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        if (associated(this%f_baseNode)) then
            jdiscardRef => j_stringBuffer%jm_append_1('BaseNode: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_baseNode%jm_getNodeName_0())
        else
            jdiscardRef => j_stringBuffer%jm_append_1('Log-Error: BaseNode is Null')
        end if
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nDocument: '))
        jdiscardRef => j_stringBuffer%jm_append_1(XmlDocumentHelper_jm_toString_1(this%f_document))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module TransformHttpRequestDocument_m

