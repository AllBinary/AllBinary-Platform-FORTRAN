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
! package org.allbinary.logic.visual.dhtml.style.css.property
module CssPropertyValues_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use CssPropertyValueData_m
  use CssPropertyData_m
  implicit none

  type, extends(DomNodeInterface) :: CssPropertyValues
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_propertyValueVector => null()
  contains
    procedure :: jm_toHashMap_0 => CssPropertyValues_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => CssPropertyValues_jm_toXmlNode_1
  end type


contains

  function CssPropertyValues_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssPropertyValues), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssPropertyValues)
      jresult => object
    end select
  end function

  recursive function CssPropertyValues_jnew_0() result(this)
    class(CssPropertyValues), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyValues'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_propertyValueVector => BasicArrayListD_jnew_0()
  end function

  recursive function CssPropertyValues_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CssPropertyValues), pointer :: this
    class(HashMap), pointer :: j_indexPropertyValueHashMap
    class(BasicArrayList), pointer :: j_cssPropertyNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_cssPropertyValueNode
    class(Node), pointer :: j_valueNode
    character(len=:), allocatable :: j_propertyValue
    class(Node), pointer :: j_indexNode
    character(len=:), allocatable :: j_indexValue
    integer(4) :: j_index
    integer(4) :: j_size2
    integer(4) :: j_indexInt
    class(StdUtil), pointer :: jtemp1
    class(CssPropertyValueData), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CssPropertyValues'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp1 => StdUtil_jm_getInstance_0()
        j_indexPropertyValueHashMap => jtemp1%jm_createHashMap_0()
        this%f_propertyValueVector => BasicArrayListD_jnew_0()
        jtemp2 => CssPropertyValueData_jm_getInstance_0()
        j_cssPropertyNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp2%f_NAME, j_node%jm_getChildNodes_0())
        associate (jstatic_N70494 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70494%jm_contains_1(jtemp3%f_STYLE)) then
            call this%f_logUtil%jm_putF_3(('Number Of Properties: ' // JR_intString(j_cssPropertyNodeVector%jm_size_0())), this, 'CssProperties()')
        end if
        end associate
        j_size = j_cssPropertyNodeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_cssPropertyValueNode => Node_jcast(j_cssPropertyNodeVector%jm_get_1(j_index))
            j_valueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_cssPropertyValueNode%jm_getChildNodes_0())
            j_propertyValue = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
            associate (jstatic_N70866 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70866%jm_contains_1(jtemp4%f_STYLE)) then
                call this%f_logUtil%jm_putF_3(('Property Value: ' // j_propertyValue), this, 'CssProperties()')
            end if
            end associate
            j_indexNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_INDEX(), j_cssPropertyValueNode%jm_getChildNodes_0())
            j_indexValue = DomNodeHelper_jm_getTextNodeValue_1(j_indexNode)
            jdiscardRef => j_indexPropertyValueHashMap%jm_put_2(j_indexValue, j_propertyValue)
            j_index = j_index + 1
        end do
        jtemp5 => j_indexPropertyValueHashMap%jm_keySet_0()
        j_size2 = jtemp5%jm_size_0()
        j_index = 0
        do while ((j_index < j_size2))
            j_indexInt = j_index
            j_propertyValue = JR_toString(j_indexPropertyValueHashMap%jm_get_1(JR_toString(j_indexInt)))
            jdiscardBoolean = this%f_propertyValueVector%jm_add_1(JR_boxString(j_propertyValue))
            j_index = j_index + 1
        end do
  end function

  recursive function CssPropertyValues_jm_toHashMap_0(this) result(jresult)
    class(CssPropertyValues), target :: this
    class(HashMap), pointer :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(CssPropertyValueData), pointer :: j_cssPropertyValueData
    class(HashMap), pointer :: j_hashMap
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_cssPropertyValueData => CssPropertyValueData_jm_getInstance_0()
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        j_stringBuffer => StringMaker_jnew_0()
        j_size = this%f_propertyValueVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_value = JR_toString(this%f_propertyValueVector%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_cssPropertyValueData%f_NAME)
            jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_BRACKET_OPEN)
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_index)
            jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_BRACKET_CLOSE)
            jdiscardRef => j_hashMap%jm_put_2(j_stringBuffer%jm_toString_0(), j_value)
            j_index = j_index + 1
            j_index = j_index + 1
        end do
        jresult => j_hashMap
        return
  end function

  recursive function CssPropertyValues_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssPropertyValues), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(CssPropertyData), pointer :: jtemp8
    class(CssPropertyValueData), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N72251 => LogConfigTypes_jstatic_LOGGING())
        jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72251%jm_contains_1(jtemp7%f_VIEW)) then
            j_hashMap => this%jm_toHashMap_0()
            call this%f_logUtil%jm_putF_3(('CssPropertyValues HashMap: ' // j_hashMap%jm_toString_0()), this, 'toXmlNode()')
        end if
        end associate
        jtemp8 => CssPropertyData_jm_getInstance_0()
        jtemp9 => CssPropertyValueData_jm_getInstance_0()
        jresult => ModDomHelper_jm_createNameValueIndexNodes_4(j_document, jtemp8%f_VALUES, jtemp9%f_NAME, this%f_propertyValueVector)
        return
  end function
end module CssPropertyValues_m

