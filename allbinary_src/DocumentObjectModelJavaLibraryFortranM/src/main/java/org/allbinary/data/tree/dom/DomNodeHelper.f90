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
module DomNodeHelper_m
  use JR_m
  use StringMaker_m
  use StringUtil_m
  use Node_m
  use NodeList_m
  use DomSearchHelper_m
  implicit none

  type, extends(JObject) :: DomNodeHelper
  end type


contains

  function DomNodeHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomNodeHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomNodeHelper)
      jresult => object
    end select
  end function

  recursive function DomNodeHelper_jnew_0() result(this)
    class(DomNodeHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomNodeHelper'
        continue
  end function

  recursive function DomNodeHelper_jm_getFirstChildElement_1(j_parentNode) result(jresult)
    class(Node), target, optional :: j_parentNode
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_nodeList
    integer(4) :: j_index
    logical :: jsc_N67158
        j_node => j_parentNode%jm_getFirstChild_0()
        jsc_N67158 = associated(j_node)
        if (jsc_N67158) then
            jsc_N67158 = (j_node%jm_getNodeType_0() /= Node_jstatic_ELEMENT_NODE())
        end if
        if (jsc_N67158) then
            j_nodeList => j_parentNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_node => j_nodeList%jm_item_1(j_index)
                if ((j_node%jm_getNodeType_0() == 1)) then
                    exit
                end if
                j_index = j_index + 1
            end do
        end if
        jresult => j_node
        return
  end function

  recursive function DomNodeHelper_jm_getTextNodeValue_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_nodeTextNode
    class(StringUtil), pointer :: jtemp1
        j_nodeTextNode => j_node%jm_getFirstChild_0()
        if (associated(j_nodeTextNode)) then
            jresult = j_nodeTextNode%jm_getNodeValue_0()
            return
        else
            jtemp1 => StringUtil_jm_getInstance_0()
            jresult = jtemp1%f_EMPTY_STRING
            return
        end if
  end function

  recursive function DomNodeHelper_jm_getTextNodeValue_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_node
        j_node => DomSearchHelper_jm_getNode_2(j_nodeName, j_nodeList)
        jresult = DomNodeHelper_jm_getTextNodeValue_1(j_node)
        return
  end function

  recursive function DomNodeHelper_jm_getTextNodesValue_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_nodeTextNode
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_nodeList => j_node%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_nodeTextNode => j_nodeList%jm_item_1(j_index)
            if ((j_nodeTextNode%jm_getNodeType_0() == Node_jstatic_TEXT_NODE())) then
                if (associated(j_nodeTextNode)) then
                    jdiscardRef => j_stringBuffer%jm_append_1(j_nodeTextNode%jm_getNodeValue_0())
                end if
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module DomNodeHelper_m

