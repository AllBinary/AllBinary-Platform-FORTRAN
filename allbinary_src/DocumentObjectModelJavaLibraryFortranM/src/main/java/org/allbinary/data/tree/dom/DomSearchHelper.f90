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
module DomSearchHelper_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Node_m
  use NodeList_m
  implicit none

  type, extends(JObject) :: DomSearchHelper
  end type


contains

  function DomSearchHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomSearchHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomSearchHelper)
      jresult => object
    end select
  end function

  recursive function DomSearchHelper_jnew_0() result(this)
    class(DomSearchHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomSearchHelper'
        continue
  end function

  recursive function DomSearchHelper_jm_getNodeNoThrow_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(Node), pointer :: jresult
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
                jresult => j_node
                return
            end if
            j_index = j_index + 1
        end do
        jresult => null()
        return
  end function

  recursive function DomSearchHelper_jm_getNode_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => DomSearchHelper_jm_getNodeNoThrow_2(j_nodeName, j_nodeList)
        if (associated(j_node)) then
            jresult => j_node
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function DomSearchHelper_jm_getChildNodeList_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(NodeList), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => DomSearchHelper_jm_getNode_2(j_nodeName, j_nodeList)
        jresult => j_node%jm_getChildNodes_0()
        return
  end function

  recursive function DomSearchHelper_jm_getAllNodes_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
        j_vector => DomSearchHelper_jm_getAllNodesNoThrow_2(j_nodeName, j_nodeList)
        if ((.not. associated(j_vector))) then
            error stop JR_toString(JR_newJObject('Exception'))
        else
            jresult => j_vector
            return
        end if
  end function

  recursive function DomSearchHelper_jm_getAllNodesNoThrow_2(j_nodeName, j_nodeList) result(jresult)
    character(len=*), intent(in) :: j_nodeName
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_nodeVector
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
        j_nodeVector => BasicArrayListD_jnew_0()
        j_numberOfNodes = j_nodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_numberOfNodes))
            j_node => j_nodeList%jm_item_1(j_index)
            jtemp2 => j_node%jm_getNodeName_0()
            if ((jtemp2%jm_compareTo_1(j_nodeName) == 0)) then
                jdiscardBoolean = j_nodeVector%jm_add_1(j_node)
            end if
            j_index = j_index + 1
        end do
        jresult => j_nodeVector
        return
  end function
end module DomSearchHelper_m

