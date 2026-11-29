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
module CssProperty_m
  use JR_m
  use HashMap_m
  use DomData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CssPropertyValues_m
  use CssPropertyData_m
  implicit none

  type, extends(DomNodeInterface) :: CssProperty
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_propertyName
    class(CssPropertyValues), pointer :: f_cssPropertyValues => null()
  contains
    procedure :: jm_getName_0 => CssProperty_jm_getName_0
    procedure :: jm_toHashMap_0 => CssProperty_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => CssProperty_jm_toXmlNode_1
  end type


contains

  function CssProperty_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssProperty), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssProperty)
      jresult => object
    end select
  end function

  recursive function CssProperty_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(CssProperty), pointer :: this
    allocate(this)
    this%jclass = 'CssProperty'
    this%f_propertyName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        this%f_propertyName = j_name
        this%f_cssPropertyValues => CssPropertyValues_jnew_0()
  end function

  recursive function CssProperty_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CssProperty), pointer :: this
    class(Node), pointer :: j_propertyNode
    class(Node), pointer :: j_propertyValuesNode
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(CssPropertyData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CssProperty'
    this%f_propertyName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        j_propertyNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_node%jm_getChildNodes_0())
        this%f_propertyName = DomNodeHelper_jm_getTextNodeValue_1(j_propertyNode)
        associate (jstatic_N70156 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70156%jm_contains_1(jtemp1%f_STYLE)) then
            call this%f_logUtil%jm_putF_3(('Name: ' // this%jm_getName_0()), this, 'CssProperty()')
        end if
        end associate
        jtemp2 => CssPropertyData_jm_getInstance_0()
        j_propertyValuesNode => DomSearchHelper_jm_getNode_2(jtemp2%f_VALUES, j_node%jm_getChildNodes_0())
        this%f_cssPropertyValues => CssPropertyValues_jnew_1(j_propertyValuesNode)
  end function

  recursive function CssProperty_jm_getName_0(this) result(jresult)
    class(CssProperty), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_propertyName
        return
  end function

  recursive function CssProperty_jm_toHashMap_0(this) result(jresult)
    class(CssProperty), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp3
    class(CssPropertyData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp3%jm_createHashMap_0()
        jtemp4 => CssPropertyData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp4%f_NAME, this%f_propertyName)
        jresult => j_hashMap
        return
  end function

  recursive function CssProperty_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssProperty), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(CssPropertyData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%jm_toHashMap_0()
        associate (jstatic_N70695 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70695%jm_contains_1(jtemp5%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('CssView HashMap: ' // j_hashMap%jm_toString_0()), this, 'toXmlNode()')
        end if
        end associate
        jtemp6 => CssPropertyData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp6%f_NAME, this%f_propertyName)
        call j_node%jm_appendChild_1(this%f_cssPropertyValues%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module CssProperty_m

