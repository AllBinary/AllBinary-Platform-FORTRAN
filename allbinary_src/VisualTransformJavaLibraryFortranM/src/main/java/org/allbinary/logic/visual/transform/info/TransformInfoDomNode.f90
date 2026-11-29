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
! package org.allbinary.logic.visual.transform.info
module TransformInfoDomNode_m
  use JR_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use LogUtil_m
  use StringMaker_m
  use Attr_m
  use NamedNodeMap_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoInterface_m
  use TransformInfoData_m
  use TransformInfo_m
  implicit none

  type, extends(JObject) :: TransformInfoDomNode
    class(LogUtil), pointer :: f_logUtil => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
    character(len=:), allocatable :: f_mappedName
  contains
    procedure :: jm_getTransformInfoInterface_0 => TransformInfoDomNode_jm_getTransformInfoInterface_0
    procedure :: jm_getMappedName_0 => TransformInfoDomNode_jm_getMappedName_0
    procedure :: jm_getReplaceKey_0 => TransformInfoDomNode_jm_getReplaceKey_0
  end type


contains

  function TransformInfoDomNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoDomNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoDomNode)
      jresult => object
    end select
  end function

  recursive function TransformInfoDomNode_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TransformInfoDomNode), pointer :: this
    class(TransformInfoData), pointer :: j_transformInfoData
    class(NamedNodeMap), pointer :: j_attributes
    class(Attr), pointer :: j_attrNode
    character(len=:), allocatable :: j_name
    class(NodeList), pointer :: j_nodeList
    class(StringMaker), pointer :: j_stringBuffer
    class(Node), pointer :: j_objectFileNameNode
    character(len=:), allocatable :: j_objectFileName
    class(Node), pointer :: j_objectConfigFileNameNode
    character(len=:), allocatable :: j_objectConfigFileName
    class(Node), pointer :: j_templateFileNameNode
    character(len=:), allocatable :: j_templateFileName
    class(Node), pointer :: j_dataFileNameNode
    character(len=:), allocatable :: j_dataFileName
    class(Attr), pointer :: j_templateAttrNode
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(TransformInfoInterface), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoDomNode'
    this%f_mappedName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N69999 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69999%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Constructing TransformInfo From TransformInfoDomNode: ' // j_node%jm_getNodeName_0()), this, 'TransformInfoDomNode(Node node)')
        end if
        end associate
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        j_attributes => j_node%jm_getAttributes_0()
        j_attrNode => Attr_jcast(j_attributes%jm_getNamedItem_1(j_transformInfoData%f_NAME))
        j_name = j_attrNode%jm_getValue_0()
        j_nodeList => j_node%jm_getChildNodes_0()
        if ((j_nodeList%jm_getLength_0() > 1)) then
            associate (jstatic_N70761 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70761%jm_contains_1(jtemp3%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Constructing Complete TransformInfo Node For: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_name)
                jdiscardRef => j_stringBuffer%jm_append_1(' with ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_nodeList%jm_getLength_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' children')
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'TransformInfoObjectConfigComponent(Node node)')
            end if
            end associate
            j_objectFileNameNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_OBJECTFILENAME, j_nodeList)
            j_objectFileName = DomNodeHelper_jm_getTextNodeValue_1(j_objectFileNameNode)
            j_objectConfigFileNameNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_OBJECTCONFIGFILENAME, j_nodeList)
            j_objectConfigFileName = DomNodeHelper_jm_getTextNodeValue_1(j_objectConfigFileNameNode)
            j_templateFileNameNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_TEMPLATEFILENAME, j_nodeList)
            j_templateFileName = DomNodeHelper_jm_getTextNodeValue_1(j_templateFileNameNode)
            j_dataFileNameNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_DATAFILENAME, j_nodeList)
            j_dataFileName = DomNodeHelper_jm_getTextNodeValue_1(j_dataFileNameNode)
            this%f_transformInfoInterface => TransformInfoInterface_jcast(TransformInfo_jnew_5(j_name, j_objectFileName, j_objectConfigFileName, j_templateFileName, j_dataFileName))
        else
            associate (jstatic_N70398 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70398%jm_contains_1(jtemp2%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Constructing Partial TransformInfo Node For: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_name)
                jdiscardRef => j_stringBuffer%jm_append_1(' with ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_nodeList%jm_getLength_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' children')
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'TransformInfoObjectConfigComponent(Node node)')
            end if
            end associate
            this%f_transformInfoInterface => TransformInfoInterface_jcast(TransformInfo_jnew_1(j_name))
        end if
        j_templateAttrNode => Attr_jcast(j_attributes%jm_getNamedItem_1(j_transformInfoData%f_MAPPED))
        if (associated(j_templateAttrNode)) then
            this%f_mappedName = j_templateAttrNode%jm_getValue_0()
        else
            jtemp4 => this%jm_getTransformInfoInterface_0()
            this%f_mappedName = jtemp4%jm_getName_0()
        end if
  end function

  recursive function TransformInfoDomNode_jnew_1b(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoDomNode), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNode'
    this%f_mappedName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_mappedName = j_transformInfoInterface%jm_getName_0()
  end function

  recursive function TransformInfoDomNode_jnew_2(j_transformInfoInterface, j_mappedName) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_mappedName
    class(TransformInfoDomNode), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNode'
    this%f_mappedName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_mappedName = j_mappedName
  end function

  recursive function TransformInfoDomNode_jnew_2b(j_name, j_mappedName) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_mappedName
    class(TransformInfoDomNode), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNode'
    this%f_mappedName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_transformInfoInterface => TransformInfo_jnew_1(j_name)
        this%f_mappedName = j_mappedName
  end function

  recursive function TransformInfoDomNode_jm_getTransformInfoInterface_0(this) result(jresult)
    class(TransformInfoDomNode), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive function TransformInfoDomNode_jm_getMappedName_0(this) result(jresult)
    class(TransformInfoDomNode), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_mappedName
        return
  end function

  recursive function TransformInfoDomNode_jm_getReplaceKey_0(this) result(jresult)
    class(TransformInfoDomNode), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_key
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('<transform:component name=\"'))
        jdiscardRef => j_stringBuffer%jm_append_1('body')
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\"/>'))
        j_key = j_stringBuffer%jm_toString_0()
        associate (jstatic_N72515 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72515%jm_contains_1(jtemp5%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Component Key: ' // j_key), this, 'getReplaceKey()')
        end if
        end associate
        jresult = j_key
        return
  end function
end module TransformInfoDomNode_m

