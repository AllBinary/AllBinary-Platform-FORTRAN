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
module AbeHttpRequestInfo_m
  use JR_m
  use Enumeration_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StdUtil_m
  use StringMaker_m
  use StringUtil_m
  use CommonSeps_m
  use Integer_m
  use AbeHttpRequestInfoData_m
  implicit none

  type, extends(JObject) :: AbeHttpRequestInfo
    character(len=:), allocatable :: f_NAME
    class(AbeHttpRequestInfoData), pointer :: f_abeHttpRequestInfoData => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    character(len=:), allocatable :: f_httpUserAgent
    character(len=:), allocatable :: f_remoteAddress
    character(len=:), allocatable :: f_remoteHost
    character(len=:), allocatable :: f_remoteHostByAddr
    character(len=:), allocatable :: f_remotePort
    character(len=:), allocatable :: f_requestedFilePath
  contains
    procedure :: jm_toHashMap_0 => AbeHttpRequestInfo_jm_toHashMap_0
    procedure :: jm_toVector_0 => AbeHttpRequestInfo_jm_toVector_0
    procedure :: jm_toString_0 => AbeHttpRequestInfo_jm_toString_0
  end type


contains

  function AbeHttpRequestInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeHttpRequestInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeHttpRequestInfo)
      jresult => object
    end select
  end function

  recursive function AbeHttpRequestInfo_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(AbeHttpRequestInfo), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    allocate(this)
    this%jclass = 'AbeHttpRequestInfo'
    this%f_NAME = ''
    this%f_httpUserAgent = ''
    this%f_remoteAddress = ''
    this%f_remoteHost = ''
    this%f_remoteHostByAddr = ''
    this%f_remotePort = ''
    this%f_requestedFilePath = ''
    this%f_NAME = 'AbeHttpRequestInfo'
    this%f_abeHttpRequestInfoData => AbeHttpRequestInfoData_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    
    
    
    
    
    
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_httpUserAgent = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_HTTP_USER_AGENT)))
        this%f_remoteAddress = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_REMOTE_ADDRESS)))
        this%f_remoteHost = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_REMOTE_HOST)))
        this%f_remoteHostByAddr = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_REMOTE_HOST_BY_ADDRESS)))
        this%f_remotePort = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_REMOTE_PORT)))
        this%f_requestedFilePath = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(this%f_abeHttpRequestInfoData%f_REQUEST_FILE_PATH)))
  end function

  recursive function AbeHttpRequestInfo_jnew_1b(j_httpServletRequest) result(this)
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(AbeHttpRequestInfo), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    class(Enumeration), pointer :: j_enumuration
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    allocate(this)
    this%jclass = 'AbeHttpRequestInfo'
    this%f_NAME = ''
    this%f_httpUserAgent = ''
    this%f_remoteAddress = ''
    this%f_remoteHost = ''
    this%f_remoteHostByAddr = ''
    this%f_remotePort = ''
    this%f_requestedFilePath = ''
    this%f_NAME = 'AbeHttpRequestInfo'
    this%f_abeHttpRequestInfoData => AbeHttpRequestInfoData_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    
    
    
    
    
    
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_httpUserAgent = j_stringUtil%f_EMPTY_STRING
        j_enumuration => j_httpServletRequest%jm_getHeaderNames_0()
        do while (j_enumuration%jm_hasMoreElements_0())
            j_key = JR_toString(j_enumuration%jm_nextElement_0())
            j_value = j_httpServletRequest%jm_getHeader_1(j_key)
            if ((JR_indexOf(j_key, 'user') >= 0)) then
                this%f_httpUserAgent = ((('key: ' // j_key) // ' value: ') // j_value)
            end if
        end do
        this%f_remoteHostByAddr = j_stringUtil%f_EMPTY_STRING
        this%f_remoteAddress = j_httpServletRequest%jm_getRemoteAddr_0()
        this%f_remoteHost = j_httpServletRequest%jm_getRemoteHost_0()
        this%f_requestedFilePath = j_httpServletRequest%jm_getServletPath_0()
        this%f_remotePort = j_httpServletRequest%jm_getRemotePort_0()
  end function

  recursive function AbeHttpRequestInfo_jm_toHashMap_0(this) result(jresult)
    class(AbeHttpRequestInfo), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_HTTP_USER_AGENT, this%f_httpUserAgent)
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_REMOTE_ADDRESS, this%f_remoteAddress)
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_REMOTE_HOST, this%f_remoteHost)
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_REMOTE_HOST_BY_ADDRESS, this%f_remoteHostByAddr)
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_REMOTE_PORT, this%f_remotePort)
        jdiscardRef => j_hashMap%jm_put_2(this%f_abeHttpRequestInfoData%f_REQUEST_FILE_PATH, this%f_requestedFilePath)
        jresult => j_hashMap
        return
  end function

  recursive function AbeHttpRequestInfo_jm_toVector_0(this) result(jresult)
    class(AbeHttpRequestInfo), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_httpUserAgent))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_remoteAddress))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_remoteHost))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_remoteHostByAddr))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_remotePort))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_requestedFilePath))
        jresult => j_vector
        return
  end function

  recursive function AbeHttpRequestInfo_jm_toString_0(this) result(jresult)
    class(AbeHttpRequestInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
        jtemp27 => StringMaker_jnew_0()
        jtemp26 => jtemp27%jm_append_1(this%f_NAME)
        jtemp25 => jtemp26%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp24 => jtemp25%jm_append_1(this%f_abeHttpRequestInfoData%f_HTTP_USER_AGENT)
        jtemp23 => jtemp24%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp22 => jtemp23%jm_append_1(this%f_httpUserAgent)
        jtemp21 => jtemp22%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp20 => jtemp21%jm_append_1(this%f_abeHttpRequestInfoData%f_REMOTE_ADDRESS)
        jtemp19 => jtemp20%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp18 => jtemp19%jm_append_1(this%f_remoteAddress)
        jtemp17 => jtemp18%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp16 => jtemp17%jm_append_1(this%f_abeHttpRequestInfoData%f_REMOTE_HOST)
        jtemp15 => jtemp16%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp14 => jtemp15%jm_append_1(this%f_remoteHost)
        jtemp13 => jtemp14%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp12 => jtemp13%jm_append_1(this%f_abeHttpRequestInfoData%f_REMOTE_HOST_BY_ADDRESS)
        jtemp11 => jtemp12%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp10 => jtemp11%jm_append_1(this%f_remoteHostByAddr)
        jtemp9 => jtemp10%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp8 => jtemp9%jm_append_1(this%f_abeHttpRequestInfoData%f_REMOTE_PORT)
        jtemp7 => jtemp8%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp6 => jtemp7%jm_append_1(this%f_remotePort)
        jtemp5 => jtemp6%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp4 => jtemp5%jm_append_1(this%f_abeHttpRequestInfoData%f_REQUEST_FILE_PATH)
        jtemp3 => jtemp4%jm_append_1(this%f_commonSeps%f_COLON_SEP)
        jtemp2 => jtemp3%jm_append_1(this%f_requestedFilePath)
        jresult = jtemp2%jm_toString_0()
        return
  end function
end module AbeHttpRequestInfo_m

