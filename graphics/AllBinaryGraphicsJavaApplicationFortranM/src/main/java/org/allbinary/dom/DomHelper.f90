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
! package org.allbinary.dom
module DomHelper_m
  use JR_m
  use ByteArrayOutputStream_m
  use File_m
  use LogUtil_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Document_m
  use Node_m
  use NodeList_m
  implicit none

  type, extends(JObject) :: DomHelper
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_createDocument_0 => DomHelper_jm_createDocument_0
    procedure :: jm_createDocument_1 => DomHelper_jm_createDocument_1
    procedure :: jm_toString_1 => DomHelper_jm_toString_1
    procedure :: jm_save_2 => DomHelper_jm_save_2
    procedure :: jm_getChildNodeList_2 => DomHelper_jm_getChildNodeList_2
    procedure :: jm_getChildrenWithoutTextNodes_2 => DomHelper_jm_getChildrenWithoutTextNodes_2
    procedure :: jm_getWithoutTextNodes_1 => DomHelper_jm_getWithoutTextNodes_1
    procedure :: jm_searchNodeList_2 => DomHelper_jm_searchNodeList_2
    procedure :: jm_searchNodeList_2b => DomHelper_jm_searchNodeList_2b
  end type

  class(DomHelper), pointer, save :: DomHelper_jcell_instance => null()
  logical, save :: DomHelper_jset_instance = .false.

contains

  function DomHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomHelper)
      jresult => object
    end select
  end function

  function DomHelper_jstatic_instance() result(jresult)
    class(DomHelper), pointer :: jresult
    if (.not. DomHelper_jset_instance) then
      DomHelper_jset_instance = .true.
      DomHelper_jcell_instance => DomHelper_jnew_0()
    end if
    jresult => DomHelper_jcell_instance
  end function

  subroutine DomHelper_jsetstatic_instance(jvalue)
    class(DomHelper), target, optional :: jvalue
    DomHelper_jset_instance = .true.
    if (present(jvalue)) then
      DomHelper_jcell_instance => jvalue
    else
      DomHelper_jcell_instance => null()
    end if
  end subroutine

  recursive function DomHelper_jnew_0() result(this)
    class(DomHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function DomHelper_jm_getInstance_0() result(jresult)
    class(DomHelper), pointer :: jresult
        jresult => DomHelper_jstatic_instance()
        return
  end function

  recursive function DomHelper_jm_createDocument_0(this) result(jresult)
    class(DomHelper), target :: this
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

  recursive function DomHelper_jm_createDocument_1(this, j_xmlFile) result(jresult)
    class(DomHelper), target :: this
    class(File), target, optional :: j_xmlFile
    class(Document), pointer :: jresult
    class(DocumentBuilderFactory), pointer :: j_factory
    class(DocumentBuilder), pointer :: j_builder
    class(Document), pointer :: j_document
        continue ! try
            j_factory => DocumentBuilderFactory_jm_newInstance_0()
            j_builder => j_factory%jm_newDocumentBuilder_0()
            j_document => j_builder%jm_parse_1(j_xmlFile)
            jresult => j_document
            return
  end function

  recursive function DomHelper_jm_toString_1(this, j_document) result(jresult)
    class(DomHelper), target :: this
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

  recursive subroutine DomHelper_jm_save_2(this, j_file, j_document)
    class(DomHelper), target :: this
    class(File), target, optional :: j_file
    class(Document), target, optional :: j_document
    class(TransformerFactory), pointer :: j_copyTransformerFactory
    class(Transformer), pointer :: j_copyTransformer
    class(DOMSource), pointer :: j_domSource
    class(StreamResult), pointer :: j_streamResult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_copyTransformerFactory => TransformerFactory_jm_newInstance_0()
            j_copyTransformer => j_copyTransformerFactory%jm_newTransformer_0()
            j_domSource => DOMSource_jnew_1(j_document)
            call j_file%jm_createNewFile_0()
            j_streamResult => StreamResult_jnew_1(j_file)
            call j_copyTransformer%jm_transform_2(j_domSource, j_streamResult)
  end subroutine

  recursive function DomHelper_jm_getChildNodeList_2(this, j_nodeName, j_nodeList) result(jresult)
    class(DomHelper), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(NodeList), pointer :: jresult
    integer(4) :: j_numberOfNodes
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
        j_numberOfNodes = j_nodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfNodes))
            j_node => j_nodeList%jm_item_1(j_index)
            jtemp1 => j_node%jm_getNodeName_0()
            if ((jtemp1%jm_compareTo_1(j_nodeName) == 0)) then
                jresult => j_node%jm_getChildNodes_0()
                return
            end if
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function DomHelper_jm_getChildrenWithoutTextNodes_2(this, j_nodeName, j_nodeList) result(jresult)
    class(DomHelper), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(NodeList), pointer :: j_childNodeList
    integer(4) :: j_numberOfChildren
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => BasicArrayListD_jnew_0()
        j_childNodeList => this%jm_getChildNodeList_2(j_nodeName, j_nodeList)
        j_numberOfChildren = j_childNodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfChildren))
            j_node => j_childNodeList%jm_item_1(j_index)
            if ((j_node%jm_getNodeType_0() /= Node_jstatic_TEXT_NODE())) then
                jdiscardBoolean = j_list%jm_add_1(j_node)
            end if
            j_index = j_index + 1
        end do
        jresult => j_list
        return
  end function

  recursive function DomHelper_jm_getWithoutTextNodes_1(this, j_nodeList) result(jresult)
    class(DomHelper), target :: this
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_numberOfChildren
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => BasicArrayListD_jnew_0()
        j_numberOfChildren = j_nodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfChildren))
            j_node => j_nodeList%jm_item_1(j_index)
            if ((j_node%jm_getNodeType_0() /= Node_jstatic_TEXT_NODE())) then
                jdiscardBoolean = j_list%jm_add_1(j_node)
            end if
            j_index = j_index + 1
        end do
        jresult => j_list
        return
  end function

  recursive function DomHelper_jm_searchNodeList_2(this, j_nodeName, j_nodeList) result(jresult)
    class(DomHelper), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(Node), pointer :: jresult
    integer(4) :: j_numberOfNodes
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_numberOfNodes = j_nodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfNodes))
            j_node => j_nodeList%jm_item_1(j_index)
            call this%f_logUtil%jm_putF_3(('NodeName: ' // j_node%jm_getNodeName_0()), this, 'searchNodeList')
            jtemp2 => j_node%jm_getNodeName_0()
            if ((jtemp2%jm_compareTo_1(j_nodeName) == 0)) then
                jresult => j_node
                return
            end if
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function DomHelper_jm_searchNodeList_2b(this, j_nodeName, j_nodeList) result(jresult)
    class(DomHelper), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(BasicArrayList), target, optional :: j_nodeList
    class(Node), pointer :: jresult
    integer(4) :: j_numberOfNodes
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_numberOfNodes = j_nodeList%jm_size_0()
        j_index = 0
        do while ((j_index < j_numberOfNodes))
            j_node => Node_jcast(j_nodeList%jm_get_1(j_index))
            call this%f_logUtil%jm_putF_3(('NodeName: ' // j_node%jm_getNodeName_0()), this, 'searchNodeList')
            jtemp3 => j_node%jm_getNodeName_0()
            if ((jtemp3%jm_compareTo_1(j_nodeName) == 0)) then
                jresult => j_node
                return
            end if
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module DomHelper_m

