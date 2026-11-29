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
! package org.allbinary.logic.visual.dhtml.style.css
module CssElementView_m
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
  use StringUtil_m
  use CssPropertiesValidationFactory_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CssElementData_m
  use CssElementsValidationFactory_m
  implicit none

  type, extends(DomNodeInterface) :: CssElementView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_TITLE_u5
    character(len=:), allocatable :: f_DESCRIPTION_u11
    character(len=:), allocatable :: f_value
    character(len=:), allocatable :: f_title_u0
    character(len=:), allocatable :: f_description_u0
    class(BasicArrayList), pointer :: f_cssElementVector => null()
    class(BasicArrayList), pointer :: f_cssPropertyVector => null()
  contains
    procedure :: jm_getValue_0 => CssElementView_jm_getValue_0
    procedure :: jm_toHashMap_0 => CssElementView_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => CssElementView_jm_toXmlNode_1
  end type


contains

  function CssElementView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssElementView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssElementView)
      jresult => object
    end select
  end function

  recursive function CssElementView_jnew_0() result(this)
    class(CssElementView), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    allocate(this)
    this%jclass = 'CssElementView'
    this%f_TITLE_u5 = ''
    this%f_DESCRIPTION_u11 = ''
    this%f_value = ''
    this%f_title_u0 = ''
    this%f_description_u0 = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_TITLE_u5 = 'title'
    this%f_DESCRIPTION_u11 = 'description'
    
    
    
    
    
        this%f_cssPropertyVector => BasicArrayListD_jnew_0()
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_title_u0 = j_stringUtil%f_EMPTY_STRING
        this%f_description_u0 = j_stringUtil%f_EMPTY_STRING
        this%f_value = j_stringUtil%f_EMPTY_STRING
  end function

  recursive function CssElementView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CssElementView), pointer :: this
    class(Node), pointer :: j_valueNode
    class(Node), pointer :: j_titleValueNode
    class(StringUtil), pointer :: j_stringUtil
    class(Node), pointer :: j_descriptionValueNode
    class(BasicArrayList), pointer :: j_cssElementStyleNodeVector
    class(NodeList), pointer :: j_nodeList
    class(StringUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(CssElementData), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CssElementView'
    this%f_TITLE_u5 = ''
    this%f_DESCRIPTION_u11 = ''
    this%f_value = ''
    this%f_title_u0 = ''
    this%f_description_u0 = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_TITLE_u5 = 'title'
    this%f_DESCRIPTION_u11 = 'description'
    
    
    
    
    
        continue ! try
            j_valueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_node%jm_getChildNodes_0())
            this%f_value = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
            j_titleValueNode => DomSearchHelper_jm_getNodeNoThrow_2(this%f_TITLE_u5, j_node%jm_getChildNodes_0())
            if (associated(j_titleValueNode)) then
                this%f_title_u0 = DomNodeHelper_jm_getTextNodeValue_1(j_titleValueNode)
            else
                j_stringUtil => StringUtil_jm_getInstance_0()
                this%f_title_u0 = j_stringUtil%f_EMPTY_STRING
            end if
            j_descriptionValueNode => DomSearchHelper_jm_getNodeNoThrow_2(this%f_DESCRIPTION_u11, j_node%jm_getChildNodes_0())
            if (associated(j_descriptionValueNode)) then
                this%f_description_u0 = DomNodeHelper_jm_getTextNodeValue_1(j_descriptionValueNode)
            else
                jtemp1 => StringUtil_jm_getInstance_0()
                this%f_description_u0 = jtemp1%f_EMPTY_STRING
            end if
            associate (jstatic_N71698 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71698%jm_contains_1(jtemp2%f_VIEW)) then
                jtemp9 => StringMaker_jnew_0()
                jtemp8 => jtemp9%jm_append_1('Value: ')
                jtemp7 => jtemp8%jm_append_1(this%f_value)
                jtemp6 => jtemp7%jm_append_1(JR_unescape('\nTitle: '))
                jtemp5 => jtemp6%jm_append_1(this%f_title_u0)
                jtemp4 => jtemp5%jm_append_1(JR_unescape('\nDescription: '))
                jtemp3 => jtemp4%jm_append_1(this%f_description_u0)
                call this%f_logUtil%jm_putF_3(jtemp3%jm_toString_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
            end if
            end associate
            jtemp10 => CssElementData_jm_getInstance_0()
            j_cssElementStyleNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp10%f_NAME, j_node%jm_getChildNodes_0())
            associate (jstatic_N72029 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72029%jm_contains_1(jtemp11%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Child Css Elements: ' // JR_intString(j_cssElementStyleNodeVector%jm_size_0())), this, 'CssElementView()')
            end if
            end associate
            this%f_cssElementVector => CssElementsValidationFactory_jm_getInstance_1(j_cssElementStyleNodeVector)
            j_nodeList => j_node%jm_getChildNodes_0()
            this%f_cssPropertyVector => CssPropertiesValidationFactory_jm_getInstance_1(j_nodeList)
  end function

  recursive function CssElementView_jm_getValue_0(this) result(jresult)
    class(CssElementView), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_value
        return
  end function

  recursive function CssElementView_jm_toHashMap_0(this) result(jresult)
    class(CssElementView), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp20 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp20%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(DomData_jstatic_VALUE(), this%f_value)
        jdiscardRef => j_hashMap%jm_put_2(this%f_TITLE_u5, this%f_title_u0)
        jdiscardRef => j_hashMap%jm_put_2(this%f_DESCRIPTION_u11, this%f_description_u0)
        jresult => j_hashMap
        return
  end function

  recursive function CssElementView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssElementView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_cssPropertyDomNodeInterface
    integer(4) :: j_index
    integer(4) :: j_size2
    class(DomNodeInterface), pointer :: j_cssElementDomNodeInterface
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(CssElementData), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%jm_toHashMap_0()
        associate (jstatic_N72972 => LogConfigTypes_jstatic_LOGGING())
        jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72972%jm_contains_1(jtemp21%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('CssView HashMap: ' // j_hashMap%jm_toString_0()), this, 'toXmlNode')
        end if
        end associate
        jtemp22 => CssElementData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, jtemp22%f_NAME, j_hashMap)
        j_size = this%f_cssPropertyVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_cssPropertyDomNodeInterface => DomNodeInterface_jcast(this%f_cssPropertyVector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_cssPropertyDomNodeInterface%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        j_size2 = this%f_cssElementVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size2))
            j_cssElementDomNodeInterface => DomNodeInterface_jcast(this%f_cssElementVector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_cssElementDomNodeInterface%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function
end module CssElementView_m

