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
! package org.allbinary.data.tree.dom
module XslHelper_m
  use JR_m
  use ByteArrayOutputStream_m
  use File_m
  use OutputStream_m
  use StringBufferInputStream_m
  use XmlDocumentHelper_m
  use Document_m
  implicit none

  type, extends(JObject) :: XslHelper
  contains
    procedure :: jm_translate_3 => XslHelper_jm_translate_3
    procedure :: jm_translate_4 => XslHelper_jm_translate_4
    procedure :: jm_translateTemplate_2 => XslHelper_jm_translateTemplate_2
    procedure :: jm_translate_2 => XslHelper_jm_translate_2
    procedure :: jm_translate_2b => XslHelper_jm_translate_2b
    procedure :: jm_translate_3b => XslHelper_jm_translate_3b
    procedure :: jm_export_3 => XslHelper_jm_export_3
  end type

  class(XslHelper), pointer, save :: XslHelper_jcell_instance => null()
  logical, save :: XslHelper_jset_instance = .false.

contains

  function XslHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XslHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XslHelper)
      jresult => object
    end select
  end function

  function XslHelper_jstatic_instance() result(jresult)
    class(XslHelper), pointer :: jresult
    if (.not. XslHelper_jset_instance) then
      XslHelper_jset_instance = .true.
      XslHelper_jcell_instance => XslHelper_jnew_0()
    end if
    jresult => XslHelper_jcell_instance
  end function

  subroutine XslHelper_jsetstatic_instance(jvalue)
    class(XslHelper), target, optional :: jvalue
    XslHelper_jset_instance = .true.
    if (present(jvalue)) then
      XslHelper_jcell_instance => jvalue
    else
      XslHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function XslHelper_jnew_0() result(this)
    class(XslHelper), pointer :: this
    allocate(this)
    this%jclass = 'XslHelper'
        continue
  end function

  recursive function XslHelper_jm_getInstance_0() result(jresult)
    class(XslHelper), pointer :: jresult
        jresult => XslHelper_jstatic_instance()
        return
  end function

  recursive function XslHelper_jm_translate_3(this, j_xsltStreamSource, j_xmlStreamSource, j_streamResult) result(jresult)
    class(XslHelper), target :: this
    class(StreamSource), target, optional :: j_xsltStreamSource
    class(StreamSource), target, optional :: j_xmlStreamSource
    class(StreamResult), target, optional :: j_streamResult
    class(OutputStream), pointer :: jresult
    class(TransformerFactory), pointer :: j_transformerFactory
    class(Transformer), pointer :: j_transformer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_transformerFactory => TransformerFactory_jm_newInstance_0()
            j_transformer => j_transformerFactory%jm_newTransformer_1(j_xsltStreamSource)
            call j_transformer%jm_transform_2(j_xmlStreamSource, j_streamResult)
            jresult => j_streamResult%jm_getOutputStream_0()
            return
  end function

  recursive function XslHelper_jm_translate_4(this, j_resolver, j_xsltStreamSource, j_xmlStreamSource, j_streamResult) result(jresult)
    class(XslHelper), target :: this
    class(URIResolver), target, optional :: j_resolver
    class(StreamSource), target, optional :: j_xsltStreamSource
    class(StreamSource), target, optional :: j_xmlStreamSource
    class(StreamResult), target, optional :: j_streamResult
    class(OutputStream), pointer :: jresult
    class(TransformerFactory), pointer :: j_tFactory
    class(Transformer), pointer :: j_transformer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_tFactory => TransformerFactory_jm_newInstance_0()
            call j_tFactory%jm_setURIResolver_1(j_resolver)
            j_transformer => j_tFactory%jm_newTransformer_1(j_xsltStreamSource)
            call j_transformer%jm_transform_2(j_xmlStreamSource, j_streamResult)
            jresult => j_streamResult%jm_getOutputStream_0()
            return
  end function

  recursive function XslHelper_jm_translateTemplate_2(this, j_templates, j_xmlStreamSource) result(jresult)
    class(XslHelper), target :: this
    class(Templates), target, optional :: j_templates
    class(StreamSource), target, optional :: j_xmlStreamSource
    character(len=:), allocatable :: jresult
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(StreamResult), pointer :: j_streamResult
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            j_streamResult => StreamResult_jnew_1(j_outputStream)
            jtemp1 => j_templates%jm_newTransformer_0()
            call jtemp1%jm_transform_2(j_xmlStreamSource, j_streamResult)
            jtemp2 => j_streamResult%jm_getOutputStream_0()
            jresult = JR_toString(jtemp2)
            return
  end function

  recursive function XslHelper_jm_translate_2(this, j_xsltStreamSource, j_xmlDocument) result(jresult)
    class(XslHelper), target :: this
    class(StreamSource), target, optional :: j_xsltStreamSource
    class(Document), target, optional :: j_xmlDocument
    character(len=:), allocatable :: jresult
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(OutputStream), pointer :: jtemp3
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            jtemp3 => this%jm_translate_3(j_xsltStreamSource, StreamSource_jnew_1(StringBufferInputStream_jnew_1(XmlDocumentHelper_jm_toString_1(j_xmlDocument))), StreamResult_jnew_1(j_outputStream))
            jresult = jtemp3%jm_toString_0()
            return
  end function

  recursive function XslHelper_jm_translate_2b(this, j_xsltStreamSource, j_xmlStreamSource) result(jresult)
    class(XslHelper), target :: this
    class(StreamSource), target, optional :: j_xsltStreamSource
    class(StreamSource), target, optional :: j_xmlStreamSource
    character(len=:), allocatable :: jresult
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(OutputStream), pointer :: jtemp4
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            jtemp4 => this%jm_translate_3(j_xsltStreamSource, j_xmlStreamSource, StreamResult_jnew_1(j_outputStream))
            jresult = jtemp4%jm_toString_0()
            return
  end function

  recursive function XslHelper_jm_translate_3b(this, j_resolver, j_xsltStreamSource, j_xmlStreamSource) result(jresult)
    class(XslHelper), target :: this
    class(URIResolver), target, optional :: j_resolver
    class(StreamSource), target, optional :: j_xsltStreamSource
    class(StreamSource), target, optional :: j_xmlStreamSource
    character(len=:), allocatable :: jresult
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(OutputStream), pointer :: jtemp5
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            jtemp5 => this%jm_translate_4(j_resolver, j_xsltStreamSource, j_xmlStreamSource, StreamResult_jnew_1(j_outputStream))
            jresult = jtemp5%jm_toString_0()
            return
  end function

  recursive subroutine XslHelper_jm_export_3(this, j_outputFile, j_xsltFilePath, j_xmlDocument)
    class(XslHelper), target :: this
    class(File), target, optional :: j_outputFile
    character(len=*), intent(in) :: j_xsltFilePath
    class(Document), target, optional :: j_xmlDocument
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call j_outputFile%jm_createNewFile_0()
            jdiscardRef => this%jm_translate_3(StreamSource_jnew_1(j_xsltFilePath), StreamSource_jnew_1(StringBufferInputStream_jnew_1(XmlDocumentHelper_jm_toString_1(j_xmlDocument))), StreamResult_jnew_1(j_outputFile))
  end subroutine
end module XslHelper_m

