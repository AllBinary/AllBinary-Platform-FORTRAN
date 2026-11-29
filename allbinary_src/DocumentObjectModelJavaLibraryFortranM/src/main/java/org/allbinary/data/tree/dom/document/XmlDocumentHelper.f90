! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.data.tree.dom.document
module XmlDocumentHelper_m
  use JR_m
  use ByteArrayOutputStream_m
  use StringReader_m
  use StringWriter_m
  use Writer_m
  use LogUtil_m
  use BooleanFactory_m
  use CharacterSetData_m
  use Document_m
  use InputSource_m
  implicit none

  type, extends(JObject) :: XmlDocumentHelper
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_INDENT_NUMBER
    integer(4) :: f_indent = 0
    logical :: f_ignoreDeclaration = .false.
  contains
    procedure :: jm_init_2 => XmlDocumentHelper_jm_init_2
    procedure :: jm_createTransformer_2 => XmlDocumentHelper_jm_createTransformer_2
    procedure :: jm_createTransformer_0 => XmlDocumentHelper_jm_createTransformer_0
    procedure :: jm_format_1 => XmlDocumentHelper_jm_format_1
    procedure :: jm_formatWithTransformer_2 => XmlDocumentHelper_jm_formatWithTransformer_2
  end type

  class(XmlDocumentHelper), pointer, save :: XmlDocumentHelper_jcell_instance => null()
  logical, save :: XmlDocumentHelper_jset_instance = .false.

contains

  function XmlDocumentHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlDocumentHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlDocumentHelper)
      jresult => object
    end select
  end function

  function XmlDocumentHelper_jstatic_instance() result(jresult)
    class(XmlDocumentHelper), pointer :: jresult
    if (.not. XmlDocumentHelper_jset_instance) then
      XmlDocumentHelper_jset_instance = .true.
      XmlDocumentHelper_jcell_instance => XmlDocumentHelper_jnew_0()
    end if
    jresult => XmlDocumentHelper_jcell_instance
  end function

  subroutine XmlDocumentHelper_jsetstatic_instance(jvalue)
    class(XmlDocumentHelper), target, optional :: jvalue
    XmlDocumentHelper_jset_instance = .true.
    if (present(jvalue)) then
      XmlDocumentHelper_jcell_instance => jvalue
    else
      XmlDocumentHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function XmlDocumentHelper_jnew_0() result(this)
    class(XmlDocumentHelper), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlDocumentHelper'
    this%f_INDENT_NUMBER = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_INDENT_NUMBER = 'indent-number'
    
    
        call this%jm_init_2(4, .true.)
  end function

  recursive function XmlDocumentHelper_jm_getInstance_0() result(jresult)
    class(XmlDocumentHelper), pointer :: jresult
        jresult => XmlDocumentHelper_jstatic_instance()
        return
  end function

  recursive subroutine XmlDocumentHelper_jm_init_2(this, j_indent, j_ignoreDeclaration)
    class(XmlDocumentHelper), target :: this
    integer(4), value :: j_indent
    logical, value :: j_ignoreDeclaration
        this%f_indent = j_indent
        this%f_ignoreDeclaration = j_ignoreDeclaration
  end subroutine

  recursive function XmlDocumentHelper_jm_createTransformer_2(this, j_indent, j_ignoreDeclaration) result(jresult)
    class(XmlDocumentHelper), target :: this
    integer(4), value :: j_indent
    logical, value :: j_ignoreDeclaration
    class(Transformer), pointer :: jresult
    class(BooleanFactory), pointer :: j_booleanFactory
    class(TransformerFactory), pointer :: j_transformerFactory
    class(Transformer), pointer :: j_transformer
    class(CharacterSetData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_booleanFactory => BooleanFactory_jm_getInstance_0()
        j_transformerFactory => TransformerFactory_jm_newInstance_0()
        call j_transformerFactory%jm_setAttribute_2(this%f_INDENT_NUMBER, j_indent)
        j_transformer => j_transformerFactory%jm_newTransformer_0()
        jtemp1 => CharacterSetData_jm_getInstance_0()
        call j_transformer%jm_setOutputProperty_2(OutputKeys_jstatic_ENCODING(), jtemp1%f_UTF_8)
        call j_transformer%jm_setOutputProperty_2(OutputKeys_jstatic_OMIT_XML_DECLARATION(), merge(j_booleanFactory%f_YES, j_booleanFactory%f_NO, j_ignoreDeclaration))
        call j_transformer%jm_setOutputProperty_2(OutputKeys_jstatic_INDENT(), j_booleanFactory%f_YES)
        jresult => j_transformer
        return
  end function

  recursive function XmlDocumentHelper_jm_createTransformer_0(this) result(jresult)
    class(XmlDocumentHelper), target :: this
    class(Transformer), pointer :: jresult
    integer(4) :: j_currentIndent
    logical :: j_currentIgnoreDeclaration
        continue
        continue
        continue ! synchronized
            j_currentIndent = this%f_indent
            j_currentIgnoreDeclaration = this%f_ignoreDeclaration
        jresult => this%jm_createTransformer_2(j_currentIndent, j_currentIgnoreDeclaration)
        return
  end function

  recursive function XmlDocumentHelper_jm_format_1(this, j_xmlString) result(jresult)
    class(XmlDocumentHelper), target :: this
    character(len=*), intent(in) :: j_xmlString
    character(len=:), allocatable :: jresult
        jresult = this%jm_formatWithTransformer_2(j_xmlString, this%jm_createTransformer_0())
        return
  end function

  recursive function XmlDocumentHelper_jm_formatWithTransformer_2(this, j_xmlString, j_transformer) result(jresult)
    class(XmlDocumentHelper), target :: this
    character(len=*), intent(in) :: j_xmlString
    class(Transformer), target, optional :: j_transformer
    character(len=:), allocatable :: jresult
    class(InputSource), pointer :: j_src
    class(Document), pointer :: j_document
    class(Writer), pointer :: j_out
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_src => InputSource_jnew_1(StringReader_jnew_1(j_xmlString))
        jtemp3 => DocumentBuilderFactory_jm_newInstance_0()
        jtemp2 => jtemp3%jm_newDocumentBuilder_0()
        j_document => jtemp2%jm_parse_1(j_src)
        j_out => StringWriter_jnew_0()
        call j_transformer%jm_transform_2(DOMSource_jnew_1(j_document), StreamResult_jnew_1(j_out))
        jresult = j_out%jm_toString_0()
        return
  end function

  recursive function XmlDocumentHelper_jm_toString_1(j_document) result(jresult)
    class(Document), target, optional :: j_document
    character(len=:), allocatable :: jresult
    class(DOMSource), pointer :: j_domSource
    class(ByteArrayOutputStream), pointer :: j_byteArrayOutputStream
    class(StreamResult), pointer :: j_streamResult
    class(TransformerFactory), pointer :: j_copyTransformerFactory
    class(Transformer), pointer :: j_copyTransformer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_domSource => DOMSource_jnew_1(j_document)
            j_byteArrayOutputStream => ByteArrayOutputStream_jnew_0()
            j_streamResult => StreamResult_jnew_1(j_byteArrayOutputStream)
            j_copyTransformerFactory => TransformerFactory_jm_newInstance_0()
            j_copyTransformer => j_copyTransformerFactory%jm_newTransformer_0()
            call j_copyTransformer%jm_transform_2(j_domSource, j_streamResult)
            jresult = j_byteArrayOutputStream%jm_toString_0()
            return
  end function
end module XmlDocumentHelper_m

