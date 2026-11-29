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
module TransformInfoPropertiesFactory_m
  use JR_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use LogUtil_m
  use CommonLabels_m
  use Attr_m
  use NamedNodeMap_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoData_m
  use TransformInfoProperties_m
  implicit none

  type, extends(JObject) :: TransformInfoPropertiesFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => TransformInfoPropertiesFactory_jm_getInstance_1
  end type

  class(TransformInfoPropertiesFactory), pointer, save :: TransformInfoPropertiesFactory_jcell_instance => null()
  logical, save :: TransformInfoPropertiesFactory_jset_instance = .false.

contains

  function TransformInfoPropertiesFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoPropertiesFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoPropertiesFactory)
      jresult => object
    end select
  end function

  function TransformInfoPropertiesFactory_jstatic_instance() result(jresult)
    class(TransformInfoPropertiesFactory), pointer :: jresult
    if (.not. TransformInfoPropertiesFactory_jset_instance) then
      TransformInfoPropertiesFactory_jset_instance = .true.
      TransformInfoPropertiesFactory_jcell_instance => TransformInfoPropertiesFactory_jnew_0()
    end if
    jresult => TransformInfoPropertiesFactory_jcell_instance
  end function

  subroutine TransformInfoPropertiesFactory_jsetstatic_instance(jvalue)
    class(TransformInfoPropertiesFactory), target, optional :: jvalue
    TransformInfoPropertiesFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoPropertiesFactory_jcell_instance => jvalue
    else
      TransformInfoPropertiesFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoPropertiesFactory_jnew_0() result(this)
    class(TransformInfoPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformInfoPropertiesFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoPropertiesFactory), pointer :: jresult
        jresult => TransformInfoPropertiesFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoPropertiesFactory_jm_getInstance_1(this, j_node) result(jresult)
    class(TransformInfoPropertiesFactory), target :: this
    class(Node), target, optional :: j_node
    class(TransformInfoProperties), pointer :: jresult
    class(NodeList), pointer :: j_transformInfoChildNodeList
    class(TransformInfoData), pointer :: j_transformInfoData
    class(NamedNodeMap), pointer :: j_attributes
    class(Attr), pointer :: j_attrNode
    character(len=:), allocatable :: j_name
    class(Node), pointer :: j_labelNode
    character(len=:), allocatable :: j_label
    class(Node), pointer :: j_descriptionNode
    character(len=:), allocatable :: j_description
    class(Node), pointer :: j_objectFileNode
    character(len=:), allocatable :: j_objectFileName
    class(Node), pointer :: j_objectConfigFileNode
    character(len=:), allocatable :: j_objectConfigFileName
    class(Node), pointer :: j_templateFileNode
    character(len=:), allocatable :: j_templateFileName
    class(TransformInfoProperties), pointer :: j_transformInfoProperties
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoChildNodeList => j_node%jm_getChildNodes_0()
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        j_attributes => j_node%jm_getAttributes_0()
        j_attrNode => Attr_jcast(j_attributes%jm_getNamedItem_1(j_transformInfoData%f_NAME))
        j_name = j_attrNode%jm_getValue_0()
        associate (jstatic_N69512 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69512%jm_contains_1(jtemp1%f_VIEW)) then
            jtemp2 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(((jtemp2%f_NEXT // ' View Name: ') // j_name), this, 'toTransformInfoPropertiesHashMap()')
        end if
        end associate
        j_labelNode => DomSearchHelper_jm_getNodeNoThrow_2(j_transformInfoData%f_LABEL, j_transformInfoChildNodeList)
        j_label = DomNodeHelper_jm_getTextNodesValue_1(j_labelNode)
        if (.false.) then
            j_label = j_name
        end if
        j_descriptionNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_DESCRIPTION, j_transformInfoChildNodeList)
        j_description = DomNodeHelper_jm_getTextNodesValue_1(j_descriptionNode)
        j_objectFileNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_OBJECTFILENAME, j_transformInfoChildNodeList)
        j_objectFileName = DomNodeHelper_jm_getTextNodeValue_1(j_objectFileNode)
        j_objectConfigFileNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_OBJECTCONFIGFILENAME, j_transformInfoChildNodeList)
        j_objectConfigFileName = DomNodeHelper_jm_getTextNodeValue_1(j_objectConfigFileNode)
        j_templateFileNode => DomSearchHelper_jm_getNode_2(j_transformInfoData%f_TEMPLATEFILENAME, j_transformInfoChildNodeList)
        j_templateFileName = DomNodeHelper_jm_getTextNodeValue_1(j_templateFileNode)
        j_transformInfoProperties => TransformInfoProperties_jnew_6(j_name, j_label, j_description, j_objectFileName, j_objectConfigFileName, j_templateFileName)
        jresult => j_transformInfoProperties
        return
  end function
end module TransformInfoPropertiesFactory_m

