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
module ModDomHelper_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use ClassUtil_m
  use StringUtil_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use Integer_m
  use DomData_m
  use Integer_m
  implicit none

  type, extends(JObject) :: ModDomHelper
  end type


contains

  function ModDomHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ModDomHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ModDomHelper)
      jresult => object
    end select
  end function

  recursive function ModDomHelper_jnew_0() result(this)
    class(ModDomHelper), pointer :: this
    allocate(this)
    this%jclass = 'ModDomHelper'
        continue
  end function

  recursive function ModDomHelper_jm_createTextNode_3(j_document, j_name, j_text) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_text
    class(Node), pointer :: jresult
    class(Node), pointer :: j_newValueNode
    class(Node), pointer :: j_newValueTextNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newValueNode => j_document%jm_createElement_1(j_name)
        j_newValueTextNode => j_document%jm_createTextNode_1(j_text)
        call j_newValueNode%jm_appendChild_1(j_newValueTextNode)
        jresult => j_newValueNode
        return
  end function

  recursive function ModDomHelper_jm_createValueNode_2(j_document, j_text) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_text
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createTextNode_3(j_document, DomData_jstatic_VALUE(), j_text)
        return
  end function

  recursive function ModDomHelper_jm_createNameNode_2(j_document, j_text) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_text
    class(Node), pointer :: jresult
        jresult => ModDomHelper_jm_createTextNode_3(j_document, DomData_jstatic_NAME(), j_text)
        return
  end function

  recursive function ModDomHelper_jm_createIndexNode_2(j_document, j_index) result(jresult)
    class(Document), target, optional :: j_document
    integer(4), value :: j_index
    class(Node), pointer :: jresult
    integer(4) :: jtemp1
        jtemp1 = j_index
        jresult => ModDomHelper_jm_createTextNode_3(j_document, DomData_jstatic_INDEX(), jtemp1%jm_toString_0())
        return
  end function

  recursive function ModDomHelper_jm_createNameValueNodes_4(j_document, j_elementName, j_nameText, j_valueText) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_elementName
    character(len=*), intent(in) :: j_nameText
    character(len=*), intent(in) :: j_valueText
    class(Node), pointer :: jresult
    class(Node), pointer :: j_newNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newNode => j_document%jm_createElement_1(j_elementName)
        call j_newNode%jm_appendChild_1(ModDomHelper_jm_createNameNode_2(j_document, j_nameText))
        call j_newNode%jm_appendChild_1(ModDomHelper_jm_createValueNode_2(j_document, j_valueText))
        jresult => j_newNode
        return
  end function

  recursive function ModDomHelper_jm_createNameValueNodes_3(j_document, j_elementNameAndNameText, j_valueText) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_elementNameAndNameText
    character(len=*), intent(in) :: j_valueText
    class(Node), pointer :: jresult
    class(Node), pointer :: j_newNode
        j_newNode => ModDomHelper_jm_createNameValueNodes_4(j_document, j_elementNameAndNameText, j_elementNameAndNameText, j_valueText)
        jresult => j_newNode
        return
  end function

  recursive function ModDomHelper_jm_createNameValueIndexNodes_4(j_document, j_elementNameAndNameText, j_index, j_valueText) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_elementNameAndNameText
    integer(4), value :: j_index
    character(len=*), intent(in) :: j_valueText
    class(Node), pointer :: jresult
    class(Node), pointer :: j_newNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newNode => ModDomHelper_jm_createNameValueNodes_3(j_document, j_elementNameAndNameText, j_valueText)
        call j_newNode%jm_appendChild_1(ModDomHelper_jm_createIndexNode_2(j_document, j_index))
        jresult => j_newNode
        return
  end function

  recursive function ModDomHelper_jm_createNameValueNodes_3b(j_document, j_rootNode, j_hashMap) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_rootNode
    class(HashMap), target, optional :: j_hashMap
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(j_rootNode)
        jresult => ModDomHelper_jm_createNameValueNodes_3c(j_document, j_node, j_hashMap)
        return
  end function

  recursive function ModDomHelper_jm_createNameValueNodes_3c(j_document, j_node, j_hashMap) result(jresult)
    class(Document), target, optional :: j_document
    class(Node), target, optional :: j_node
    class(HashMap), target, optional :: j_hashMap
    class(Node), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: j_keySet
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(JObject), pointer :: j_objectKey
    character(len=:), allocatable :: j_name
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(CommonSeps), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_keyArray = j_keySet%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_i = 0
        do while ((j_i < j_size))
            j_objectKey => j_keyArray((j_i) + 1)%v
            j_name = j_objectKey
            j_anyType => j_hashMap%jm_get_1(j_objectKey)
            if ((.not. associated(j_anyType))) then
                j_value = j_stringUtil%f_EMPTY_STRING
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            else if ((JR_className(j_anyType) == 'String')) then
                j_value = j_stringUtil%jm_getNonNull_1(j_anyType)
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            else if ((JR_className(j_anyType) == 'HashMap')) then
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3b(j_document, j_name, j_hashMap))
            else
                jtemp2 => CommonSeps_jm_getInstance_0()
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function

  recursive function ModDomHelper_jm_createNameValueNodes_4b(j_document, j_rootNodeName, j_duplicateNodeName, j_valueVector) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_rootNodeName
    character(len=*), intent(in) :: j_duplicateNodeName
    class(BasicArrayList), target, optional :: j_valueVector
    class(Node), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(Node), pointer :: j_node
    integer(4) :: j_size
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(j_rootNodeName)
        j_size = j_valueVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_value = j_stringUtil%jm_getNonNull_1(JR_toString(j_valueVector%jm_get_1(j_i)))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_duplicateNodeName, j_value))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function

  recursive function ModDomHelper_jm_createNameValueIndexNodes_4b(j_document, j_rootNodeName, j_duplicateNodeName, j_valueVector) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_rootNodeName
    character(len=*), intent(in) :: j_duplicateNodeName
    class(BasicArrayList), target, optional :: j_valueVector
    class(Node), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(Node), pointer :: j_node
    integer(4) :: j_size
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(j_rootNodeName)
        j_size = j_valueVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_value = j_stringUtil%jm_getNonNull_1(JR_toString(j_valueVector%jm_get_1(j_index)))
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueIndexNodes_4(j_document, j_duplicateNodeName, j_index, j_value))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function ModDomHelper_jm_createNodeWithValueNodes_3(j_document, j_rootNode, j_hashMap) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_rootNode
    class(HashMap), target, optional :: j_hashMap
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => j_document%jm_createElement_1(j_rootNode)
        jresult => ModDomHelper_jm_createNodeWithValueNodes_3b(j_document, j_node, j_hashMap)
        return
  end function

  recursive function ModDomHelper_jm_createNodeWithValueNodes_3b(j_document, j_node, j_hashMap) result(jresult)
    class(Document), target, optional :: j_document
    class(Node), target, optional :: j_node
    class(HashMap), target, optional :: j_hashMap
    class(Node), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: j_keySet
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_name
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_keyArray = j_keySet%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_i = 0
        do while ((j_i < j_size))
            j_name = JR_toString(j_keyArray((j_i) + 1)%v)
            j_anyType => j_hashMap%jm_get_1(j_name)
            j_value = j_stringUtil%jm_getNonNull_1(j_anyType)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createTextNode_3(j_document, j_name, j_value))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module ModDomHelper_m

