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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfig_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use InputOutputTypeData_m
  use OutputTypeData_m
  use StringMaker_m
  use TransformInfoData_m
  use TransformInfoDomNode_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use XslData_m
  use CommonStrings_m
  use Attr_m
  use Document_m
  use NamedNodeMap_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigInterface_m
  use TransformInfoObjectConfigData_m
  use String_m
  implicit none

  type, extends(TransformInfoObjectConfigInterface) :: TransformInfoObjectConfig
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TransformInfoInterface), pointer :: f_ownerTransformInfoInterface => null()
    class(Document), pointer :: f_document => null()
    character(len=:), allocatable :: f_outputTypeName
  contains
    procedure :: jm_createDocument_0 => TransformInfoObjectConfig_jm_createDocument_0
    procedure :: jm_getTransformInfoInterface_0 => TransformInfoObjectConfig_jm_getTransformInfoInterface_0
    procedure :: jm_toXmlDoc_0 => TransformInfoObjectConfig_jm_toXmlDoc_0
    procedure :: jm_setDocument_1 => TransformInfoObjectConfig_jm_setDocument_1
    procedure :: jm_containsView_1 => TransformInfoObjectConfig_jm_containsView_1
    procedure :: jm_getTemplateAttributes_0 => TransformInfoObjectConfig_jm_getTemplateAttributes_0
    procedure :: jm_getName_0 => TransformInfoObjectConfig_jm_getName_0
    procedure :: jm_setName_1 => TransformInfoObjectConfig_jm_setName_1
    procedure :: jm_getNodeVector_1 => TransformInfoObjectConfig_jm_getNodeVector_1
    procedure :: jm_getTransformDomNodes_1 => TransformInfoObjectConfig_jm_getTransformDomNodes_1
    procedure :: jm_getTransforms_1 => TransformInfoObjectConfig_jm_getTransforms_1
    procedure :: jm_getTransformsGroup_1 => TransformInfoObjectConfig_jm_getTransformsGroup_1
    procedure :: jm_getTransformDomNodes_0 => TransformInfoObjectConfig_jm_getTransformDomNodes_0
    procedure :: jm_getTransforms_0 => TransformInfoObjectConfig_jm_getTransforms_0
    procedure :: jm_getGroupTransforms_0 => TransformInfoObjectConfig_jm_getGroupTransforms_0
    procedure :: jm_getParentTransforms_0 => TransformInfoObjectConfig_jm_getParentTransforms_0
    procedure :: jm_getRootNode_0 => TransformInfoObjectConfig_jm_getRootNode_0
    procedure :: jm_setOutputTypeName_1 => TransformInfoObjectConfig_jm_setOutputTypeName_1
    procedure :: jm_getOutputTypeName_0 => TransformInfoObjectConfig_jm_getOutputTypeName_0
    procedure :: jm_getInputOutputTypeName_0 => TransformInfoObjectConfig_jm_getInputOutputTypeName_0
    procedure :: jm_getInputOutputTypeFile_0 => TransformInfoObjectConfig_jm_getInputOutputTypeFile_0
    procedure :: jm_getImportUriPath_0 => TransformInfoObjectConfig_jm_getImportUriPath_0
    procedure :: jm_toString_0 => TransformInfoObjectConfig_jm_toString_0
  end type


contains

  function TransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function TransformInfoObjectConfig_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfig), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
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
    this%jclass = 'TransformInfoObjectConfig'
    this%f_outputTypeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_ownerTransformInfoInterface => j_transformInfoInterface
        call this%jm_createDocument_0()
        associate (jstatic_N70960 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70960%jm_contains_1(jtemp1%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('TransformInfo: ')
            if (associated(this%f_ownerTransformInfoInterface)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_ownerTransformInfoInterface%jm_getName_0())
            else
                jdiscardRef => j_stringBuffer%jm_append_1('No Owner!?#@')
            end if
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nConstructed with document: '))
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'Constructor(TransformInfoInterface)')
        end if
        end associate
  end function

  recursive function TransformInfoObjectConfig_jnew_2(j_transformInfoInterface, j_document) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(TransformInfoObjectConfig), pointer :: this
    class(Node), pointer :: j_node
    class(StringMaker), pointer :: j_stringBuffer
    class(OutputTypeData), pointer :: jtemp2
    class(Node), pointer :: jtemp3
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
    this%jclass = 'TransformInfoObjectConfig'
    this%f_outputTypeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_ownerTransformInfoInterface => j_transformInfoInterface
        this%f_document => j_document
        jtemp2 => OutputTypeData_jm_getInstance_0()
        jtemp3 => this%jm_getRootNode_0()
        j_node => DomSearchHelper_jm_getNodeNoThrow_2(jtemp2%f_NAME, jtemp3%jm_getChildNodes_0())
        if (associated(j_node)) then
            call this%jm_setOutputTypeName_1(DomNodeHelper_jm_getTextNodeValue_1(j_node))
        end if
        associate (jstatic_N71578 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71578%jm_contains_1(jtemp4%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('TransformInfo: ')
            if (associated(this%f_ownerTransformInfoInterface)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_ownerTransformInfoInterface%jm_getName_0())
            else
                jdiscardRef => j_stringBuffer%jm_append_1('No Owner!?#@')
            end if
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nConstructed with document: '))
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'Constructor(TransformInfoInterface, Document)')
        end if
        end associate
  end function

  recursive function TransformInfoObjectConfig_jnew_3(j_transformInfoInterface, j_name, j_type) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(TransformInfoObjectConfig), pointer :: this
    class(Attr), pointer :: j_configNameAttr
    class(Node), pointer :: j_objectConfigNode
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoObjectConfigData), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(TransformInfoObjectConfigData), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoObjectConfig'
    this%f_outputTypeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_ownerTransformInfoInterface => j_transformInfoInterface
        call this%jm_createDocument_0()
        jtemp5 => TransformInfoObjectConfigData_jm_getInstance_0()
        j_configNameAttr => this%f_document%jm_createAttribute_1(jtemp5%f_NAME)
        call j_configNameAttr%jm_setValue_1(j_name)
        jtemp7 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp6 => this%f_document%jm_getElementsByTagName_1(jtemp7%f_NAME)
        j_objectConfigNode => jtemp6%jm_item_1(0)
        call j_objectConfigNode%jm_appendChild_1(j_configNameAttr)
        associate (jstatic_N72258 => LogConfigTypes_jstatic_LOGGING())
        jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72258%jm_contains_1(jtemp8%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('TransformInfo: ')
            if (associated(this%f_ownerTransformInfoInterface)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_ownerTransformInfoInterface%jm_getName_0())
            else
                jdiscardRef => j_stringBuffer%jm_append_1('No Owner!?#@')
            end if
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nConstructed with document: '))
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'Constructor(TransformInfoInterface, name, type)')
        end if
        end associate
  end function

  recursive subroutine TransformInfoObjectConfig_jm_createDocument_0(this)
    class(TransformInfoObjectConfig), target :: this
    class(Node), pointer :: j_objectConfigNode
    class(TransformInfoObjectConfigData), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_document => DomDocumentHelper_jm_create_0()
        jtemp9 => TransformInfoObjectConfigData_jm_getInstance_0()
        j_objectConfigNode => this%f_document%jm_createElement_1(jtemp9%f_NAME)
        call this%f_document%jm_appendChild_1(j_objectConfigNode)
  end subroutine

  recursive function TransformInfoObjectConfig_jm_getTransformInfoInterface_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_ownerTransformInfoInterface
        return
  end function

  recursive function TransformInfoObjectConfig_jm_toXmlDoc_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_document
        return
  end function

  recursive subroutine TransformInfoObjectConfig_jm_setDocument_1(this, j_document)
    class(TransformInfoObjectConfig), target :: this
    class(Document), target, optional :: j_document
        this%f_document => j_document
  end subroutine

  recursive function TransformInfoObjectConfig_jm_containsView_1(this, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    logical :: jresult
    class(Node), pointer :: j_objectConfigNode
    class(NodeList), pointer :: j_viewNodeList
    integer(4) :: j_numberOfViews
    class(Node), pointer :: j_viewNode
    class(NamedNodeMap), pointer :: j_viewAttributes
    class(Attr), pointer :: j_attrNode
    integer(4) :: j_index
    class(JObject), pointer :: jtemp10
    class(TransformInfoObjectConfigData), pointer :: jtemp11
    class(TransformInfoData), pointer :: jtemp12
    character(len=:), allocatable :: jtemp13
        jtemp11 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp10 => this%f_document%jm_getElementsByTagName_1(jtemp11%f_NAME)
        j_objectConfigNode => jtemp10%jm_item_1(0)
        j_viewNodeList => j_objectConfigNode%jm_getChildNodes_0()
        j_numberOfViews = j_viewNodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfViews))
            j_viewNode => j_viewNodeList%jm_item_1(j_index)
            j_viewAttributes => j_viewNode%jm_getAttributes_0()
            jtemp12 => TransformInfoData_jm_getInstance_0()
            j_attrNode => Attr_jcast(j_viewAttributes%jm_getNamedItem_1(jtemp12%f_NAME))
            jtemp13 = j_transformInfoInterface%jm_getName_0()
            if ((JR_compareTo(jtemp13, j_attrNode%jm_getValue_0()) == 0)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTemplateAttributes_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(NamedNodeMap), pointer :: jresult
    class(Node), pointer :: j_componentNode
    class(JObject), pointer :: jtemp14
    class(TransformInfoObjectConfigData), pointer :: jtemp15
        jtemp15 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp14 => this%f_document%jm_getElementsByTagName_1(jtemp15%f_NAME)
        j_componentNode => jtemp14%jm_item_1(0)
        jresult => j_componentNode%jm_getAttributes_0()
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getName_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    class(Attr), pointer :: j_attrNode
    class(NamedNodeMap), pointer :: jtemp16
    class(TransformInfoObjectConfigData), pointer :: jtemp17
        jtemp17 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp16 => this%jm_getTemplateAttributes_0()
        j_attrNode => Attr_jcast(jtemp16%jm_getNamedItem_1(jtemp17%f_NAME))
        jresult = j_attrNode%jm_getValue_0()
        return
  end function

  recursive subroutine TransformInfoObjectConfig_jm_setName_1(this, j_name)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_name
    class(Attr), pointer :: j_attrNode
    class(NamedNodeMap), pointer :: jtemp18
    class(TransformInfoObjectConfigData), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp19 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp18 => this%jm_getTemplateAttributes_0()
        j_attrNode => Attr_jcast(jtemp18%jm_getNamedItem_1(jtemp19%f_NAME))
        call j_attrNode%jm_setValue_1(j_name)
  end subroutine

  recursive function TransformInfoObjectConfig_jm_getNodeVector_1(this, j_nodeName) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(BasicArrayList), pointer :: jresult
    class(NodeList), pointer :: j_componentsNodeList
    class(BasicArrayList), pointer :: j_viewNodeVector
    integer(4) :: j_numberOfViews
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoData), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    logical :: jsc_N74100
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_componentsNodeList => this%f_document%jm_getElementsByTagName_1(j_nodeName)
        jsc_N74100 = associated(j_componentsNodeList)
        if (jsc_N74100) then
            jsc_N74100 = (j_componentsNodeList%jm_getLength_0() > 0)
        end if
        if (jsc_N74100) then
            jtemp20 => TransformInfoData_jm_getInstance_0()
            jtemp21 => j_componentsNodeList%jm_item_1(0)
            j_viewNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp20%f_NAME, jtemp21%jm_getChildNodes_0())
            j_numberOfViews = j_viewNodeVector%jm_size_0()
            associate (jstatic_N74301 => LogConfigTypes_jstatic_LOGGING())
            jtemp22 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74301%jm_contains_1(jtemp22%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Number Of ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_nodeName)
                jdiscardRef => j_stringBuffer%jm_append_1(' Nodes: ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_numberOfViews)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getNodeVector(nodename)')
            end if
            end associate
            jresult => j_viewNodeVector
            return
        end if
        jresult => BasicArrayListD_jnew_0()
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTransformDomNodes_1(this, j_nodeName) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_viewVector
    class(BasicArrayList), pointer :: j_viewNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_viewNode
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_viewVector => BasicArrayListD_jnew_0()
        j_viewNodeVector => this%jm_getNodeVector_1(j_nodeName)
        j_size = j_viewNodeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_viewNode => Node_jcast(j_viewNodeVector%jm_get_1(j_index))
            jdiscardBoolean = j_viewVector%jm_add_1(TransformInfoDomNode_jnew_1(j_viewNode))
            j_index = j_index + 1
        end do
        jresult => j_viewVector
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTransforms_1(this, j_nodeName) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_nodeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_viewVector
    class(BasicArrayList), pointer :: j_viewNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_viewNode
    integer(4) :: j_index
    class(TransformInfoDomNode), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_viewVector => BasicArrayListD_jnew_0()
        j_viewNodeVector => this%jm_getNodeVector_1(j_nodeName)
        j_size = j_viewNodeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_viewNode => Node_jcast(j_viewNodeVector%jm_get_1(j_index))
            jtemp23 => TransformInfoDomNode_jnew_1(j_viewNode)
            jdiscardBoolean = j_viewVector%jm_add_1(jtemp23%jm_getTransformInfoInterface_0())
            j_index = j_index + 1
        end do
        jresult => j_viewVector
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTransformsGroup_1(this, j_group) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_group
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_viewVector
    character(len=:), allocatable :: j_GROUP
    class(NodeList), pointer :: j_componentsNodeList
    class(Node), pointer :: j_componentsNode
    integer(4) :: j_length
    class(Node), pointer :: j_node
    class(NamedNodeMap), pointer :: j_attributes
    class(Attr), pointer :: j_attrNode
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(BasicArrayList), pointer :: j_viewNodeVector
    integer(4) :: j_numberOfViews
    integer(4) :: j_size
    class(Node), pointer :: j_viewNode
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(TransformInfosData), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(TransformInfoData), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    logical :: jsc_N75716
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N75457 => LogConfigTypes_jstatic_LOGGING())
        jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75457%jm_contains_1(jtemp24%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Started: ' // j_group), this, 'getTransformsGroup()')
        end if
        end associate
        j_viewVector => BasicArrayListD_jnew_0()
        jtemp25 => TransformInfosData_jm_getInstance_0()
        j_GROUP = jtemp25%f_GROUP
        j_componentsNodeList => this%f_document%jm_getElementsByTagName_1(j_GROUP)
        jsc_N75716 = associated(j_componentsNodeList)
        if (jsc_N75716) then
            jsc_N75716 = (j_componentsNodeList%jm_getLength_0() > 0)
        end if
        if (jsc_N75716) then
            j_componentsNode => j_componentsNodeList%jm_item_1(0)
            j_length = j_componentsNodeList%jm_getLength_0()
            j_index = 0
            do while ((j_index < j_length))
                j_node => j_componentsNodeList%jm_item_1(j_index)
                j_attributes => j_node%jm_getAttributes_0()
                j_attrNode => Attr_jcast(j_attributes%jm_getNamedItem_1(j_GROUP))
                j_value = j_attrNode%jm_getValue_0()
                if ((JR_compareTo(j_value, j_group) == 0)) then
                    j_componentsNode => j_node
                    exit
                end if
                j_index = j_index + 1
            end do
            jtemp27 => TransformInfoData_jm_getInstance_0()
            j_viewNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp27%f_NAME, j_componentsNode%jm_getChildNodes_0())
            j_numberOfViews = j_viewNodeVector%jm_size_0()
            associate (jstatic_N76523 => LogConfigTypes_jstatic_LOGGING())
            jtemp28 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76523%jm_contains_1(jtemp28%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Number Of Nodes: ' // JR_intString(j_numberOfViews)), this, 'getTransformsGroup()')
            end if
            end associate
            j_size = j_viewNodeVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_viewNode => Node_jcast(j_viewNodeVector%jm_get_1(j_index))
                jdiscardBoolean = j_viewVector%jm_add_1(TransformInfoDomNode_jnew_1(j_viewNode))
                j_index = j_index + 1
            end do
        else
            associate (jstatic_N75777 => LogConfigTypes_jstatic_LOGGING())
            jtemp26 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75777%jm_contains_1(jtemp26%f_VIEW)) then
                if ((.not. associated(j_componentsNodeList))) then
                    call this%f_logUtil%jm_putF_3('Number Of Nodes: NULL', this, 'getTransformsGroup()')
                else
                    call this%f_logUtil%jm_putF_3('Number Of Nodes: 0', this, 'getTransformsGroup()')
                end if
            end if
            end associate
        end if
        jresult => j_viewVector
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTransformDomNodes_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(BasicArrayList), pointer :: jresult
    class(TransformInfosData), pointer :: jtemp29
        jtemp29 => TransformInfosData_jm_getInstance_0()
        jresult => this%jm_getTransformDomNodes_1(jtemp29%f_GROUP)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(BasicArrayList), pointer :: jresult
    class(TransformInfosData), pointer :: jtemp30
        jtemp30 => TransformInfosData_jm_getInstance_0()
        jresult => this%jm_getTransforms_1(jtemp30%f_NAME)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getGroupTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(BasicArrayList), pointer :: jresult
    class(TransformInfosData), pointer :: jtemp31
        jtemp31 => TransformInfosData_jm_getInstance_0()
        jresult => this%jm_getTransforms_1(jtemp31%f_GROUP)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getParentTransforms_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(BasicArrayList), pointer :: jresult
    class(TransformInfoData), pointer :: jtemp32
        jtemp32 => TransformInfoData_jm_getInstance_0()
        jresult => this%jm_getTransforms_1(jtemp32%f_PARENT)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getRootNode_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    class(Node), pointer :: jresult
    class(JObject), pointer :: jtemp33
    class(TransformInfoObjectConfigData), pointer :: jtemp34
        jtemp34 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp33 => this%f_document%jm_getElementsByTagName_1(jtemp34%f_NAME)
        jresult => jtemp33%jm_item_1(0)
        return
  end function

  recursive subroutine TransformInfoObjectConfig_jm_setOutputTypeName_1(this, j_value)
    class(TransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_value
        this%f_outputTypeName = j_value
  end subroutine

  recursive function TransformInfoObjectConfig_jm_getOutputTypeName_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_outputTypeName
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getInputOutputTypeName_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_node
    class(InputOutputTypeData), pointer :: jtemp35
    class(Node), pointer :: jtemp36
        jtemp35 => InputOutputTypeData_jm_getInstance_0()
        jtemp36 => this%jm_getRootNode_0()
        j_node => DomSearchHelper_jm_getNode_2(jtemp35%f_NAME, jtemp36%jm_getChildNodes_0())
        jresult = DomNodeHelper_jm_getTextNodeValue_1(j_node)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getInputOutputTypeFile_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_node
    class(InputOutputTypeData), pointer :: jtemp37
    class(Node), pointer :: jtemp38
        jtemp37 => InputOutputTypeData_jm_getInstance_0()
        jtemp38 => this%jm_getRootNode_0()
        j_node => DomSearchHelper_jm_getNode_2(jtemp37%f_FILE, jtemp38%jm_getChildNodes_0())
        jresult = DomNodeHelper_jm_getTextNodeValue_1(j_node)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_getImportUriPath_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_node
    class(XslData), pointer :: jtemp39
    class(Node), pointer :: jtemp40
        jtemp39 => XslData_jm_getInstance_0()
        jtemp40 => this%jm_getRootNode_0()
        j_node => DomSearchHelper_jm_getNode_2(jtemp39%f_ROOT_IMPORT_URI, jtemp40%jm_getChildNodes_0())
        jresult = DomNodeHelper_jm_getTextNodeValue_1(j_node)
        return
  end function

  recursive function TransformInfoObjectConfig_jm_toString_0(this) result(jresult)
    class(TransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp41
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%f_document)) then
                jresult = XmlDocumentHelper_jm_toString_1(this%f_document)
                return
            else
                jresult = null()
                return
            end if
  end function
end module TransformInfoObjectConfig_m

