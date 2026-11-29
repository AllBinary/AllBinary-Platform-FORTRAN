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
module RequestParams_m
  use JR_m
  use HashMap_m
  use Map_m
  use Set_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use RequestData_m
  implicit none

  type, extends(JObject) :: RequestParams
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(JObject), pointer :: f_map => null()
    character(len=:), allocatable :: f_KEY
    character(len=:), allocatable :: f_VALUE
  contains
    procedure :: jm_setMap_1 => RequestParams_jm_setMap_1
    procedure :: jm_getMap_0 => RequestParams_jm_getMap_0
    procedure :: jm_toXmlNode_1 => RequestParams_jm_toXmlNode_1
    procedure :: jm_toHashMap_0 => RequestParams_jm_toHashMap_0
  end type


contains

  function RequestParams_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RequestParams), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RequestParams)
      jresult => object
    end select
  end function

  recursive function RequestParams_jnew_0() result(this)
    class(RequestParams), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RequestParams'
    this%f_KEY = ''
    this%f_VALUE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_KEY = 'Key: '
    this%f_VALUE = ' Value: '
        call this%f_logUtil%jm_putF_3('New RequestParams Size: 0', this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function RequestParams_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(RequestParams), pointer :: this
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RequestParams'
    this%f_KEY = ''
    this%f_VALUE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_KEY = 'Key: '
    this%f_VALUE = ' Value: '
        this%f_map => j_request%jm_getParameterMap_0()
        jtemp2 => this%jm_getMap_0()
        jtemp1 => jtemp2%jm_keySet_0()
        call this%f_logUtil%jm_putF_3(('RequestParams Size: ' // JR_intString(jtemp1%jm_size_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function RequestParams_jnew_1b(j_pageContext) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(RequestParams), pointer :: this
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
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
    this%jclass = 'RequestParams'
    this%f_KEY = ''
    this%f_VALUE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_KEY = 'Key: '
    this%f_VALUE = ' Value: '
        jtemp3 => j_pageContext%jm_getRequest_0()
        this%f_map => jtemp3%jm_getParameterMap_0()
        jtemp5 => this%jm_getMap_0()
        jtemp4 => jtemp5%jm_keySet_0()
        call this%f_logUtil%jm_putF_3(('Request Params Size: ' // JR_intString(jtemp4%jm_size_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive subroutine RequestParams_jm_setMap_1(this, j_map)
    class(RequestParams), target :: this
    class(JObject), target, optional :: j_map
        this%f_map => j_map
  end subroutine

  recursive function RequestParams_jm_getMap_0(this) result(jresult)
    class(RequestParams), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_map
        return
  end function

  recursive function RequestParams_jm_toXmlNode_1(this, j_document) result(jresult)
    class(RequestParams), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    type(JString), allocatable :: j_values(:)
    integer(4) :: j_i
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_node => j_document%jm_createElement_1(RequestData_jstatic_REQUEST())
            j_stringBuffer => StringMaker_jnew_0()
            j_keys => this%f_map%jm_keySet_0()
            j_keyArray = j_keys%jm_toArray_0()
            j_size = size(j_keyArray, 1)
            j_i = 0
            do while ((j_i < j_size))
                j_key = JR_toString(j_keyArray((j_i) + 1)%v)
                j_values = this%f_map%jm_get_1(JR_boxString(j_key))
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_KEY)
                jdiscardRef => j_stringBuffer%jm_append_1(j_key)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_VALUE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_values((0) + 1)%v)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'toXmlNode(document)')
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_4(j_document, RequestData_jstatic_PARAMETER(), j_key, j_values((0) + 1)%v))
                j_i = j_i + 1
            end do
            jresult => j_node
            return
  end function

  recursive function RequestParams_jm_toHashMap_0(this) result(jresult)
    class(RequestParams), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_key
    type(JString), allocatable :: j_values(:)
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        j_keys => this%f_map%jm_keySet_0()
        j_keyArray = j_keys%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_stringBuffer => StringMaker_jnew_0()
        j_i = 0
        do while ((j_i < j_size))
            j_key = JR_toString(j_keyArray((j_i) + 1)%v)
            j_values = this%f_map%jm_get_1(JR_boxString(j_key))
            jdiscardRef => j_hashMap%jm_put_2(j_key, j_values((0) + 1)%v)
            j_i = j_i + 1
        end do
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1('RequestParams: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_map%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\ntoHashMap: '))
        jdiscardRef => j_stringBuffer%jm_append_1(j_hashMap%jm_toString_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function
end module RequestParams_m

