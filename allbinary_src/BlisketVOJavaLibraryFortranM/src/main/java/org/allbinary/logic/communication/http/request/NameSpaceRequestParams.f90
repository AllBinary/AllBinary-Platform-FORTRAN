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
! package org.allbinary.logic.communication.http.request
module NameSpaceRequestParams_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use DomData_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use RequestParams_m
  use NameSpaceRequestParamData_m
  use NameSpaceRequestParam_m
  use Map_m
  use Class_m
  implicit none

  type, extends(RequestParams) :: NameSpaceRequestParams
  contains
    procedure :: jm_createPackageNode_3 => NameSpaceRequestParams_jm_createPackageNode_3
    procedure :: jm_createPackageMultiNode_4 => NameSpaceRequestParams_jm_createPackageMultiNode_4
    procedure :: jm_getRootNode_3 => NameSpaceRequestParams_jm_getRootNode_3
    procedure :: jm_addNewProperties_3 => NameSpaceRequestParams_jm_addNewProperties_3
    procedure :: jm_isElementValueTextNodeEqual_2 => NameSpaceRequestParams_jm_isElementValueTextNodeEqual_2
    procedure :: jm_isElementValueTextNodeUnique_2 => NameSpaceRequestParams_jm_isElementValueTextNodeUnique_2
    procedure :: jm_addChildren_3 => NameSpaceRequestParams_jm_addChildren_3
    procedure :: jm_addNameSpace_3 => NameSpaceRequestParams_jm_addNameSpace_3
    procedure :: jm_toHashMap_0 => NameSpaceRequestParams_jm_toHashMap_0
  end type


contains

  function NameSpaceRequestParams_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NameSpaceRequestParams), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NameSpaceRequestParams)
      jresult => object
    end select
  end function

  recursive function NameSpaceRequestParams_jnew_0() result(this)
    class(NameSpaceRequestParams), pointer :: this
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
    this%jclass = 'NameSpaceRequestParams'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71011 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71011%jm_contains_1(jtemp1%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3('Constructing empty', this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function NameSpaceRequestParams_jnew_1(j_httpServletRequest) result(this)
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(NameSpaceRequestParams), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NameSpaceRequestParams'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71163 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71163%jm_contains_1(jtemp2%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3('Constructing from HttpServletRequest', this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function NameSpaceRequestParams_jnew_1b(j_pageContext) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(NameSpaceRequestParams), pointer :: this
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
    this%jclass = 'NameSpaceRequestParams'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71335 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71335%jm_contains_1(jtemp3%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3('Constructing from PageContext', this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function NameSpaceRequestParams_jm_createPackageNode_3(this, j_document, j_packageName, j_packagePropertiesHashMap) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_packageName
    class(HashMap), target, optional :: j_packagePropertiesHashMap
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: j_propertyKeySet
    type(JRef), allocatable :: j_propertyKeySetArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_propertyName
    character(len=:), allocatable :: j_propertyValue
    class(Node), pointer :: j_propertyNode
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(j_packageName)
        j_propertyKeySet => j_packagePropertiesHashMap%jm_keySet_0()
        j_propertyKeySetArray = j_propertyKeySet%jm_toArray_0()
        j_size = size(j_propertyKeySetArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_propertyName = JR_toString(j_propertyKeySetArray((j_index) + 1)%v)
            j_propertyValue = JR_toString(j_packagePropertiesHashMap%jm_get_1(j_propertyName))
            j_propertyNode => ModDomHelper_jm_createTextNode_3(j_document, j_propertyName, j_propertyValue)
            call j_node%jm_appendChild_1(j_propertyNode)
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function NameSpaceRequestParams_jm_createPackageMultiNode_4(this, j_document, j_nameSpaceRequestParam, j_packageName, j_packagePropertiesHashMap) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(Document), target, optional :: j_document
    class(NameSpaceRequestParam), target, optional :: j_nameSpaceRequestParam
    character(len=*), intent(in) :: j_packageName
    class(HashMap), target, optional :: j_packagePropertiesHashMap
    class(Node), pointer :: jresult
    integer(4) :: j_beginIndex
    character(len=:), allocatable :: j_indexValue
    character(len=:), allocatable :: j_multiElementPackage
    character(len=:), allocatable :: j_selectedValue
    character(len=:), allocatable :: j_propertyValue
    class(Node), pointer :: j_nextNode
    class(Node), pointer :: j_indexNode
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_beginIndex = JR_indexOf(j_packageName, iachar('['))
        j_indexValue = JR_substring(j_packageName, (j_beginIndex + 1), (len(j_packageName) - 1))
        j_multiElementPackage = JR_substring(j_packageName, 0, j_beginIndex)
        j_selectedValue = j_nameSpaceRequestParam%jm_getValue_0()
        j_propertyValue = JR_toString(j_packagePropertiesHashMap%jm_get_1(DomData_jstatic_VALUE()))
        if ((JR_compareTo(j_propertyValue, NameSpaceRequestParamData_jstatic_VALUE()) /= 0)) then
            j_selectedValue = j_propertyValue
        end if
        associate (jstatic_N72507 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72507%jm_contains_1(jtemp4%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3((((((JR_unescape('\nAppending Multinode Element: ') // j_multiElementPackage) // '[') // j_indexValue) // '] ') // j_selectedValue), this, 'createPackageMultiNode')
        end if
        end associate
        j_nextNode => ModDomHelper_jm_createNameValueNodes_3(j_document, j_multiElementPackage, j_selectedValue)
        j_indexNode => ModDomHelper_jm_createTextNode_3(j_document, DomData_jstatic_INDEX(), j_indexValue)
        call j_nextNode%jm_appendChild_1(j_indexNode)
        jresult => j_nextNode
        return
  end function

  recursive function NameSpaceRequestParams_jm_getRootNode_3(this, j_rootElementPackage, j_packagePropertiesHashMap, j_document) result(jresult)
    class(NameSpaceRequestParams), target :: this
    character(len=*), intent(in) :: j_rootElementPackage
    class(HashMap), target, optional :: j_packagePropertiesHashMap
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_rootNode
    class(Node), pointer :: j_node
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rootNode => DomSearchHelper_jm_getNodeNoThrow_2(j_rootElementPackage, j_document%jm_getChildNodes_0())
        if ((.not. associated(j_rootNode))) then
            associate (jstatic_N73182 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73182%jm_contains_1(jtemp6%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3(((((JR_unescape('\nAppending Document Root: ') // JR_unescape('\nElementName: ')) // j_rootElementPackage) // JR_unescape('\nProperties: ')) // j_packagePropertiesHashMap%jm_toString_0()), this, 'getRootNode')
            end if
            end associate
            j_node => this%jm_createPackageNode_3(j_document, j_rootElementPackage, j_packagePropertiesHashMap)
            call j_document%jm_appendChild_1(j_node)
            associate (jstatic_N73437 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73437%jm_contains_1(jtemp7%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3((JR_unescape('\nAppended Document Created: ') // XmlDocumentHelper_jm_toString_1(j_document)), this, 'getRootNode')
            end if
            end associate
            jresult => j_node
            return
        else
            associate (jstatic_N73064 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73064%jm_contains_1(jtemp5%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3(JR_unescape('\nUsing Existing Root Node'), this, 'getRootNode')
            end if
            end associate
            jresult => j_rootNode
            return
        end if
  end function

  recursive function NameSpaceRequestParams_jm_addNewProperties_3(this, j_document, j_node, j_nextPackagePropertiesHashMap) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), target, optional :: j_node
    class(HashMap), target, optional :: j_nextPackagePropertiesHashMap
    class(Node), pointer :: jresult
    class(JObject), pointer :: j_propertyNameSet
    type(JRef), allocatable :: j_propertyNameSetArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextPropertyName
    character(len=:), allocatable :: j_propertyValue
    class(Node), pointer :: j_valueNode
    class(Node), pointer :: j_newPropertyNode
    character(len=:), allocatable :: j_existingElementNodeTextNodeValue
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringUtil), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73678 => LogConfigTypes_jstatic_LOGGING())
        jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73678%jm_contains_1(jtemp8%f_HTTPREQUEST)) then
            jtemp13 => StringMaker_jnew_0()
            jtemp12 => jtemp13%jm_append_1(JR_unescape('\nAdding Any New Properties: '))
            jtemp11 => jtemp12%jm_append_1(j_nextPackagePropertiesHashMap%jm_toString_0())
            jtemp10 => jtemp11%jm_append_1(JR_unescape('\nto node: '))
            jtemp9 => jtemp10%jm_append_1(j_node%jm_getNodeName_0())
            call this%f_logUtil%jm_putF_3(jtemp9%jm_toString_0(), this, 'addNewProperties')
        end if
        end associate
        j_propertyNameSet => j_nextPackagePropertiesHashMap%jm_keySet_0()
        j_propertyNameSetArray = j_propertyNameSet%jm_toArray_0()
        j_size = size(j_propertyNameSetArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_nextPropertyName = JR_toString(j_propertyNameSetArray((j_index) + 1)%v)
            jtemp14 => StringUtil_jm_getInstance_0()
            j_propertyValue = jtemp14%jm_getNonNull_1(JR_toString(j_nextPackagePropertiesHashMap%jm_get_1(j_nextPropertyName)))
            j_valueNode => DomSearchHelper_jm_getNodeNoThrow_2(j_nextPropertyName, j_node%jm_getChildNodes_0())
            if (associated(j_valueNode)) then
                j_existingElementNodeTextNodeValue = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
                associate (jstatic_N74586 => LogConfigTypes_jstatic_LOGGING())
                jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74586%jm_contains_1(jtemp16%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3(((((((((JR_unescape('\nIf property: \"') // j_nextPropertyName) // JR_unescape(' is the same as:\n')) // 'Node: ') // j_node%jm_getNodeName_0()) // ' then: ') // j_propertyValue) // '==') // j_existingElementNodeTextNodeValue), this, 'addNewProperties')
                end if
                end associate
                if ((JR_compareTo(j_propertyValue, j_existingElementNodeTextNodeValue) /= 0)) then
                    associate (jstatic_N74825 => LogConfigTypes_jstatic_LOGGING())
                    jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N74825%jm_contains_1(jtemp17%f_HTTPREQUEST)) then
                        call this%f_logUtil%jm_putF_3('At least one Property from NameSpaceRequest Package was different from Node', this, 'addNewProperties')
                    end if
                    end associate
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            else
                associate (jstatic_N74286 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74286%jm_contains_1(jtemp15%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3(((('Adding a new Property: ' // j_nextPropertyName) // '=') // j_propertyValue), this, 'addNewProperties')
                end if
                end associate
                j_newPropertyNode => ModDomHelper_jm_createTextNode_3(j_document, j_nextPropertyName, j_propertyValue)
                call j_node%jm_appendChild_1(j_newPropertyNode)
            end if
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function NameSpaceRequestParams_jm_isElementValueTextNodeEqual_2(this, j_nextPackagePropertiesHashMap, j_node) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(HashMap), target, optional :: j_nextPackagePropertiesHashMap
    class(Node), target, optional :: j_node
    logical :: jresult
    character(len=:), allocatable :: j_propertyValue
    class(Node), pointer :: j_valueNode
    character(len=:), allocatable :: j_existingElementNodeTextNodeValue
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N75134 => LogConfigTypes_jstatic_LOGGING())
        jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75134%jm_contains_1(jtemp18%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3((((JR_unescape('\nComparing the value property in: ') // j_nextPackagePropertiesHashMap%jm_toString_0()) // JR_unescape('\nto node child leaves of node: ')) // j_node%jm_getNodeName_0()), this, 'isElementValueTextNodeEqual')
        end if
        end associate
        j_propertyValue = JR_toString(j_nextPackagePropertiesHashMap%jm_get_1(DomData_jstatic_VALUE()))
        j_valueNode => DomSearchHelper_jm_getNodeNoThrow_2(DomData_jstatic_VALUE(), j_node%jm_getChildNodes_0())
        if (associated(j_valueNode)) then
            j_existingElementNodeTextNodeValue = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
            if ((JR_compareTo(j_propertyValue, j_existingElementNodeTextNodeValue) == 0)) then
                associate (jstatic_N75577 => LogConfigTypes_jstatic_LOGGING())
                jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75577%jm_contains_1(jtemp19%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3('Value Node is the same', this, 'isElementValueTextNodeEqual')
                end if
                end associate
                jresult = .true.
                return
            end if
        else
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function NameSpaceRequestParams_jm_isElementValueTextNodeUnique_2(this, j_nextPackagePropertiesHashMap, j_elementNodeVector) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(HashMap), target, optional :: j_nextPackagePropertiesHashMap
    class(BasicArrayList), target, optional :: j_elementNodeVector
    integer(4) :: jresult
    integer(4) :: j_size
    class(Node), pointer :: j_existingElementNode
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N75776 => LogConfigTypes_jstatic_LOGGING())
        jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75776%jm_contains_1(jtemp20%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3(((JR_unescape('\nComparing Properties of: ') // JR_intString(j_elementNodeVector%jm_size_0())) // ' Nodes'), this, 'isElementValueTextNodeUnique')
        end if
        end associate
        j_size = j_elementNodeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_existingElementNode => Node_jcast(j_elementNodeVector%jm_get_1(j_index))
            if (this%jm_isElementValueTextNodeEqual_2(j_nextPackagePropertiesHashMap, j_existingElementNode)) then
                jresult = j_index
                return
            end if
            j_index = j_index + 1
        end do
        jresult = (-1)
        return
  end function

  recursive function NameSpaceRequestParams_jm_addChildren_3(this, j_document, j_rootNode, j_nameSpaceRequestParam) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), target, optional :: j_rootNode
    class(NameSpaceRequestParam), target, optional :: j_nameSpaceRequestParam
    class(Document), pointer :: jresult
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_packageVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextPackageName
    class(HashMap), pointer :: j_nextPackagePropertiesHashMap
    class(BasicArrayList), pointer :: j_elementNodeVector
    integer(4) :: j_isElementValueTextNodeUniqueIndex
    class(Node), pointer :: j_nodeNameDuplicateNode
    class(Node), pointer :: j_nextNode
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(CommonSeps), pointer :: jtemp28
    class(CommonSeps), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(LogConfigTypeFactory), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    logical :: jsc_N76946
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_rootNode
        j_packageVector => j_nameSpaceRequestParam%jm_getPackages_0()
        j_size = j_packageVector%jm_size_0()
        j_index = 1
        do while ((j_index < j_size))
            j_nextPackageName = JR_toString(j_packageVector%jm_get_1(j_index))
            associate (jstatic_N76448 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76448%jm_contains_1(jtemp21%f_HTTPREQUEST)) then
                jtemp26 => StringMaker_jnew_0()
                jtemp25 => jtemp26%jm_append_1(JR_unescape('\nTrying to Add Child to Node: '))
                jtemp24 => jtemp25%jm_append_1(j_node%jm_getNodeName_0())
                jtemp23 => jtemp24%jm_append_1(JR_unescape('\nwith new PackageName: '))
                jtemp22 => jtemp23%jm_append_1(j_nextPackageName)
                call this%f_logUtil%jm_putF_3(jtemp22%jm_toString_0(), this, 'addChildren')
            end if
            end associate
            j_nextPackagePropertiesHashMap => j_nameSpaceRequestParam%jm_getPackageProperties_1(j_index)
            j_elementNodeVector => DomSearchHelper_jm_getAllNodesNoThrow_2(j_nextPackageName, j_node%jm_getChildNodes_0())
            associate (jstatic_N76763 => LogConfigTypes_jstatic_LOGGING())
            jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76763%jm_contains_1(jtemp27%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3(((JR_unescape('\nDocument Contains ') // JR_intString(j_elementNodeVector%jm_size_0())) // ' Node(s) With Same Name'), this, 'addChildren')
            end if
            end associate
            j_isElementValueTextNodeUniqueIndex = this%jm_isElementValueTextNodeUnique_2(j_nextPackagePropertiesHashMap, j_elementNodeVector)
            jsc_N76946 = (((j_elementNodeVector%jm_size_0() == 0) .or. (j_isElementValueTextNodeUniqueIndex == (-1))))
            if (jsc_N76946) then
                jtemp28 => CommonSeps_jm_getInstance_0()
                jsc_N76946 = (.not. JR_endsWith(j_nextPackageName, jtemp28%f_BRACKET_CLOSE))
            end if
            if (jsc_N76946) then
                j_nextNode => this%jm_createPackageNode_3(j_document, j_nextPackageName, j_nextPackagePropertiesHashMap)
                call j_node%jm_appendChild_1(j_nextNode)
                j_node => j_nextNode
                associate (jstatic_N77938 => LogConfigTypes_jstatic_LOGGING())
                jtemp34 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77938%jm_contains_1(jtemp34%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3((JR_unescape('\nAppended Package: ') // j_node%jm_getNodeName_0()), this, 'addChildren')
                    call this%f_logUtil%jm_putF_3((JR_unescape('\nAppended Document Created: ') // XmlDocumentHelper_jm_toString_1(j_document)), this, 'addChildren')
                end if
                end associate
            else
                jtemp29 => CommonSeps_jm_getInstance_0()
            if (JR_endsWith(j_nextPackageName, jtemp29%f_BRACKET_CLOSE)) then
                associate (jstatic_N77446 => LogConfigTypes_jstatic_LOGGING())
                jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77446%jm_contains_1(jtemp32%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3('Package is MultiNode: just append', this, 'addChildren')
                end if
                end associate
                j_nextNode => this%jm_createPackageMultiNode_4(j_document, j_nameSpaceRequestParam, j_nextPackageName, j_nextPackagePropertiesHashMap)
                call j_node%jm_appendChild_1(j_nextNode)
                j_node => j_nextNode
                associate (jstatic_N77674 => LogConfigTypes_jstatic_LOGGING())
                jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77674%jm_contains_1(jtemp33%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3((JR_unescape('\nAppended Multinode Element: ') // XmlDocumentHelper_jm_toString_1(j_document)), this, 'addChildren')
                end if
                end associate
            else
                associate (jstatic_N77116 => LogConfigTypes_jstatic_LOGGING())
                jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77116%jm_contains_1(jtemp30%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3('Value Node already exists: Now compare (properties to leaf nodes)', this, 'addChildren')
                end if
                end associate
                j_nodeNameDuplicateNode => Node_jcast(j_elementNodeVector%jm_get_1(j_isElementValueTextNodeUniqueIndex))
                j_node => this%jm_addNewProperties_3(j_document, j_nodeNameDuplicateNode, j_nextPackagePropertiesHashMap)
                associate (jstatic_N77336 => LogConfigTypes_jstatic_LOGGING())
                jtemp31 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77336%jm_contains_1(jtemp31%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3(JR_unescape('\nDuplicate Node Found: Moving to next child ^'), this, 'addChildre')
                end if
                end associate
            end if
            end if
            j_index = j_index + 1
        end do
        jresult => j_document
        return
  end function

  recursive function NameSpaceRequestParams_jm_addNameSpace_3(this, j_key, j_value, j_document) result(jresult)
    class(NameSpaceRequestParams), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(Document), target, optional :: j_document
    class(Document), pointer :: jresult
    class(NameSpaceRequestParam), pointer :: j_nameSpaceRequestParam
    class(BasicArrayList), pointer :: j_packageVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_packageName
    class(HashMap), pointer :: j_packagePropertiesHashMap
    class(Node), pointer :: j_rootNode
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N78307 => LogConfigTypes_jstatic_LOGGING())
        jtemp35 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N78307%jm_contains_1(jtemp35%f_HTTPREQUEST)) then
            jtemp40 => StringMaker_jnew_0()
            jtemp39 => jtemp40%jm_append_1('NameSpace key: ')
            jtemp38 => jtemp39%jm_append_1(j_key)
            jtemp37 => jtemp38%jm_append_1(' Value: ')
            jtemp36 => jtemp37%jm_append_1(j_value)
            call this%f_logUtil%jm_putF_3(jtemp36%jm_toString_0(), this, 'addNameSpace')
        end if
        end associate
        j_nameSpaceRequestParam => NameSpaceRequestParam_jnew_2(j_key, j_value)
        j_packageVector => j_nameSpaceRequestParam%jm_getPackages_0()
        j_size = j_packageVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_packageName = JR_toString(j_packageVector%jm_get_1(j_index))
            j_packagePropertiesHashMap => j_nameSpaceRequestParam%jm_getPackageProperties_1(j_packageVector%jm_indexOf_1(JR_boxString(j_packageName)))
            j_rootNode => this%jm_getRootNode_3(j_packageName, j_packagePropertiesHashMap, j_document)
            if ((j_index < (j_size - 1))) then
                jresult => this%jm_addChildren_3(j_document, Node_jcast(j_rootNode), j_nameSpaceRequestParam)
                return
            end if
            j_index = j_index + 1
        end do
        jresult => j_document
        return
  end function

  recursive function NameSpaceRequestParams_jm_toHashMap_0(this) result(jresult)
    class(NameSpaceRequestParams), target :: this
    class(HashMap), pointer :: jresult
    class(Document), pointer :: j_document
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_keySize
    character(len=:), allocatable :: j_key
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_className
    type(JString), allocatable :: j_values(:)
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(LogConfigTypeFactory), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    character(len=:), allocatable :: jtemp45
    class(LogConfigTypeFactory), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(LogConfigTypeFactory), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(LogConfigTypeFactory), pointer :: jtemp52
    class(LogConfigTypeFactory), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_0()
        jtemp41 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp41%jm_createHashMap_0()
        jtemp42 => this%jm_getMap_0()
        j_keys => jtemp42%jm_keySet_0()
        j_keyArray = j_keys%jm_toArray_0()
        j_keySize = size(j_keyArray, 1)
        associate (jstatic_N79394 => LogConfigTypes_jstatic_LOGGING())
        jtemp43 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N79394%jm_contains_1(jtemp43%f_HTTPREQUEST)) then
            call this%f_logUtil%jm_putF_3(('NameSpace Request Size: ' // JR_intString(j_keys%jm_size_0())), this, 'toHashMap')
        end if
        end associate
        j_i = 0
        do while ((j_i < j_keySize))
            j_key = JR_toString(j_keyArray((j_i) + 1)%v)
            jtemp44 => this%jm_getMap_0()
            j_anyType => jtemp44%jm_get_1(JR_boxString(j_key))
            jtemp45 = JR_className(j_anyType)
            j_className = jtemp45
            associate (jstatic_N79701 => LogConfigTypes_jstatic_LOGGING())
            jtemp46 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79701%jm_contains_1(jtemp46%f_HTTPREQUEST)) then
                call this%f_logUtil%jm_putF_3(('Request Param Class: ' // j_className), this, 'toHashMap')
            end if
            end associate
            jtemp47 => this%jm_getMap_0()
            if ((JR_className(jtemp47%jm_get_1(JR_boxString(j_key))) == 'String')) then
                jtemp51 => this%jm_getMap_0()
                j_value = JR_toString(jtemp51%jm_get_1(JR_boxString(j_key)))
                if ((JR_indexOf(j_key, NameSpaceRequestParamData_jstatic_NAME()) < 0)) then
                    associate (jstatic_N80587 => LogConfigTypes_jstatic_LOGGING())
                    jtemp52 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80587%jm_contains_1(jtemp52%f_HTTPREQUEST)) then
                        call this%f_logUtil%jm_putF_3(((('Not NameSpace key: ' // j_key) // ' Value: ') // j_value), this, 'toHashMap()')
                    end if
                    end associate
                    jdiscardRef => j_hashMap%jm_put_2(j_key, j_value)
                else
                    j_document => this%jm_addNameSpace_3(j_key, j_value, j_document)
                end if
            else
                jtemp48 => this%jm_getMap_0()
            if ((JR_className(jtemp48%jm_get_1(JR_boxString(j_key))) == '')) then
                jtemp49 => this%jm_getMap_0()
                j_values = jtemp49%jm_get_1(JR_boxString(j_key))
                if ((JR_indexOf(j_key, NameSpaceRequestParamData_jstatic_NAME()) < 0)) then
                    associate (jstatic_N80144 => LogConfigTypes_jstatic_LOGGING())
                    jtemp50 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80144%jm_contains_1(jtemp50%f_HTTPREQUEST)) then
                        call this%f_logUtil%jm_putF_3(((('Not NameSpace key: ' // j_key) // ' Value: ') // j_values((0) + 1)%v), this, 'toHashMap()')
                    end if
                    end associate
                    jdiscardRef => j_hashMap%jm_put_2(j_key, j_values((0) + 1)%v)
                else
                    j_document => this%jm_addNameSpace_3(j_key, j_values((0) + 1)%v, j_document)
                end if
            end if
            end if
            j_i = j_i + 1
        end do
        associate (jstatic_N80862 => LogConfigTypes_jstatic_LOGGING())
        jtemp53 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N80862%jm_contains_1(jtemp53%f_HTTPREQUEST)) then
            jtemp54 => this%jm_getMap_0()
            call this%f_logUtil%jm_putF_3(((((('NameSpaceRequestParams: ' // jtemp54%jm_toString_0()) // JR_unescape('\ntoHashMap(): ')) // j_hashMap%jm_toString_0()) // JR_unescape('\nDocument Created: ')) // XmlDocumentHelper_jm_toString_1(j_document)), this, 'toHashMap()')
        end if
        end associate
        jdiscardRef => j_hashMap%jm_put_2(NameSpaceRequestParamData_jstatic_DOCUMENT(), j_document)
        jresult => j_hashMap
        return
  end function
end module NameSpaceRequestParams_m

function NameSpaceRequestParams_jnew_0_jext() result(this)
  use NameSpaceRequestParams_m, only: JObject, NameSpaceRequestParams_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NameSpaceRequestParams_jnew_0()
end function

