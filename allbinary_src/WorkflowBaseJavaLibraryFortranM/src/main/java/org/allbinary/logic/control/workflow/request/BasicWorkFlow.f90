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
! package org.allbinary.logic.control.workflow.request
module BasicWorkFlow_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use ModDomHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use StdUtil_m
  use RequestParams_m
  use WeblisketSession_m
  use LogUtil_m
  use WorkFlowData_m
  use StringMaker_m
  use StringUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use Long_m
  implicit none

  type, extends(JObject) :: BasicWorkFlow
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Document), pointer :: f_workFlowDoc => null()
    character(len=:), allocatable :: f_workFlowName
    character(len=:), allocatable :: f_storeName
  contains
    procedure :: jm_getName_0 => BasicWorkFlow_jm_getName_0
    procedure :: jm_getStoreName_0 => BasicWorkFlow_jm_getStoreName_0
    procedure :: jm_getKey_0 => BasicWorkFlow_jm_getKey_0
    procedure :: jm_toVector_0 => BasicWorkFlow_jm_toVector_0
    procedure :: jm_toHashMap_0 => BasicWorkFlow_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => BasicWorkFlow_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => BasicWorkFlow_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => BasicWorkFlow_jm_isValid_0
    procedure :: jm_validationInfo_0 => BasicWorkFlow_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => BasicWorkFlow_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => BasicWorkFlow_jm_toValidationInfoNode_1
  end type


contains

  function BasicWorkFlow_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicWorkFlow), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicWorkFlow)
      jresult => object
    end select
  end function

  recursive function BasicWorkFlow_jnew_0() result(this)
    class(BasicWorkFlow), pointer :: this
    class(Node), pointer :: j_workFlowNode
    class(StringUtil), pointer :: jtemp1
    class(WorkFlowData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicWorkFlow'
    this%f_workFlowName = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        jtemp1 => StringUtil_jm_getInstance_0()
        this%f_workFlowName = jtemp1%f_EMPTY_STRING
        this%f_workFlowDoc => DomDocumentHelper_jm_create_0()
        jtemp2 => WorkFlowData_jm_getInstance_0()
        j_workFlowNode => this%f_workFlowDoc%jm_createElement_1(jtemp2%f_WORKFLOW)
        call this%f_workFlowDoc%jm_appendChild_1(j_workFlowNode)
  end function

  recursive function BasicWorkFlow_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicWorkFlow), pointer :: this
    class(WeblisketSession), pointer :: j_weblisketSession
    class(HashMap), pointer :: j_requestHashMap
    class(RequestParams), pointer :: jtemp3
    class(WorkFlowData), pointer :: jtemp4
    class(WorkFlowData), pointer :: jtemp5
    allocate(this)
    this%jclass = 'BasicWorkFlow'
    this%f_workFlowName = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        j_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_storeName = j_weblisketSession%jm_getStoreName_0()
        jtemp3 => RequestParams_jnew_1(j_pageContext)
        j_requestHashMap => jtemp3%jm_toHashMap_0()
        jtemp4 => WorkFlowData_jm_getInstance_0()
        this%f_workFlowName = JR_toString(j_requestHashMap%jm_get_1(jtemp4%f_NAME))
        jtemp5 => WorkFlowData_jm_getInstance_0()
        this%f_workFlowDoc => DomDocumentHelper_jm_create_1(JR_toString(j_requestHashMap%jm_get_1(jtemp5%f_DATA)))
  end function

  recursive function BasicWorkFlow_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(BasicWorkFlow), pointer :: this
    class(WorkFlowData), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(WorkFlowData), pointer :: jtemp8
    allocate(this)
    this%jclass = 'BasicWorkFlow'
    this%f_workFlowName = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        jtemp6 => WorkFlowData_jm_getInstance_0()
        this%f_workFlowName = JR_toString(j_hashMap%jm_get_1(jtemp6%f_NAME))
        jtemp7 => StoreFrontData_jm_getInstance_0()
        this%f_storeName = JR_toString(j_hashMap%jm_get_1(jtemp7%f_NAME))
        jtemp8 => WorkFlowData_jm_getInstance_0()
        this%f_workFlowDoc => DomDocumentHelper_jm_create_1(JR_toString(j_hashMap%jm_get_1(jtemp8%f_DATA)))
  end function

  recursive function BasicWorkFlow_jm_getName_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_workFlowName
        return
  end function

  recursive function BasicWorkFlow_jm_getStoreName_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive function BasicWorkFlow_jm_getKey_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getName_0()
        return
  end function

  recursive function BasicWorkFlow_jm_toVector_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    integer(8) :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_values => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_workFlowName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_storeName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(XmlDocumentHelper_jm_toString_1(this%f_workFlowDoc)))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp9 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp9%jm_toString_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jresult => j_values
        return
  end function

  recursive function BasicWorkFlow_jm_toHashMap_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp10
    class(WorkFlowData), pointer :: jtemp11
    class(StoreFrontData), pointer :: jtemp12
    class(WorkFlowData), pointer :: jtemp13
    integer(8) :: jtemp14
    class(EntryData), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp10%jm_createHashMap_0()
        jtemp11 => WorkFlowData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp11%f_NAME, this%f_workFlowName)
        jtemp12 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp12%f_NAME, this%f_storeName)
        jtemp13 => WorkFlowData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp13%f_DATA, XmlDocumentHelper_jm_toString_1(this%f_workFlowDoc))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp14 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp14%jm_toString_0()
        jtemp15 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp15%f_LASTMODIFIED, j_time)
        jresult => j_hashMap
        return
  end function

  recursive function BasicWorkFlow_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicWorkFlow), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keySet
    class(Node), pointer :: j_node
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(WorkFlowData), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_hashMap => this%jm_toHashMap_0()
            j_keySet => j_hashMap%jm_keySet_0()
            jtemp16 => WorkFlowData_jm_getInstance_0()
            j_node => j_document%jm_createElement_1(jtemp16%f_WORKFLOW)
            j_nameArray = j_keySet%jm_toArray_0()
            j_size = size(j_nameArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_name = JR_toString(j_nameArray((j_index) + 1)%v)
                j_value = JR_toString(j_hashMap%jm_get_1(j_name))
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
                j_index = j_index + 1
            end do
            jresult => j_node
            return
  end function

  recursive function BasicWorkFlow_jm_toXmlDoc_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(Document), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => this%f_workFlowDoc
            return
  end function

  recursive function BasicWorkFlow_jm_isValid_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    logical :: jresult
    logical :: j_returnBoolean
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_returnBoolean = .true.
            if (.false.) then
                j_returnBoolean = .false.
            end if
            jresult = j_returnBoolean
            return
  end function

  recursive function BasicWorkFlow_jm_validationInfo_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            if (.false.) then
                jdiscardRef => j_stringBuffer%jm_append_1('No WorkFlow name specified.')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function BasicWorkFlow_jm_toValidationInfoDoc_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function BasicWorkFlow_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(BasicWorkFlow), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module BasicWorkFlow_m

