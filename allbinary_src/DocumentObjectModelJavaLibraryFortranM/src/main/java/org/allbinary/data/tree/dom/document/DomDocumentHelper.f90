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
! package org.allbinary.data.tree.dom.document
module DomDocumentHelper_m
  use JR_m
  use InputStream_m
  use StringBufferInputStream_m
  use CommonPhoneStrings_m
  use Document_m
  use System_m
  implicit none

  type, extends(JObject) :: DomDocumentHelper
  end type


contains

  function DomDocumentHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomDocumentHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomDocumentHelper)
      jresult => object
    end select
  end function

  recursive function DomDocumentHelper_jnew_0() result(this)
    class(DomDocumentHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomDocumentHelper'
        continue
  end function

  recursive subroutine DomDocumentHelper_jm_init_0()
    class(CommonPhoneStrings), pointer :: j_commonPhoneStrings
    character(len=:), allocatable :: j_LIMIT
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
        call System_jm_setProperty_2('jdk.xml.maxElementDepth', j_commonPhoneStrings%f_ZERO)
        call System_jm_setProperty_2('jdk.xml.xpathExprOpLimit', j_commonPhoneStrings%f_ZERO)
        call System_jm_setProperty_2('jdk.xml.xpathTotalOpLimit', j_commonPhoneStrings%f_ZERO)
        j_LIMIT = '500000'
        call System_jm_setProperty_2('jdk.xml.maxGeneralEntitySizeLimit', j_LIMIT)
        call System_jm_setProperty_2('jdk.xml.totalEntitySizeLimit', j_LIMIT)
  end subroutine

  recursive function DomDocumentHelper_jm_create_0() result(jresult)
    class(Document), pointer :: jresult
    class(DocumentBuilderFactory), pointer :: j_factory
    class(DocumentBuilder), pointer :: j_builder
    class(Document), pointer :: j_document
        continue ! try
            j_factory => DocumentBuilderFactory_jm_newInstance_0()
            j_builder => j_factory%jm_newDocumentBuilder_0()
            j_document => j_builder%jm_newDocument_0()
            jresult => j_document
            return
  end function

  recursive function DomDocumentHelper_jm_create_1(j_inputStream) result(jresult)
    class(InputStream), target, optional :: j_inputStream
    class(Document), pointer :: jresult
    class(DocumentBuilderFactory), pointer :: j_factory
    class(DocumentBuilder), pointer :: j_builder
    class(Document), pointer :: j_document
        continue ! try
            j_factory => DocumentBuilderFactory_jm_newInstance_0()
            j_builder => j_factory%jm_newDocumentBuilder_0()
            j_document => j_builder%jm_parse_1(j_inputStream)
            jresult => j_document
            return
  end function

  recursive function DomDocumentHelper_jm_create_1b(j_xmlString) result(jresult)
    character(len=*), intent(in) :: j_xmlString
    class(Document), pointer :: jresult
    class(DocumentBuilderFactory), pointer :: j_factory
    class(DocumentBuilder), pointer :: j_builder
    class(Document), pointer :: j_document
        continue ! try
            j_factory => DocumentBuilderFactory_jm_newInstance_0()
            j_builder => j_factory%jm_newDocumentBuilder_0()
            j_document => j_builder%jm_parse_1(StringBufferInputStream_jnew_1(j_xmlString))
            jresult => j_document
            return
  end function
end module DomDocumentHelper_m

