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
! package org.allbinary.logic.communication.log
module XmlRpcRemoteLogClient_m
  use JR_m
  use StringUtil_m
  use IOException_m
  use XmlRpcClient_m
  use XmlRpcException_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use XmlRpcAbeClient_m
  use NoCrypt_m
  use AbeClientInformationInterface_m
  use CommonLabels_m
  use CommonSeps_m
  use ABHashtable_m
  use System_m
  implicit none

  type, extends(XmlRpcAbeClient) :: XmlRpcRemoteLogClient
    class(NoCrypt), pointer :: f_noCrypt => null()
  contains
    procedure :: jm_get_1 => XmlRpcRemoteLogClient_jm_get_1
  end type


contains

  function XmlRpcRemoteLogClient_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlRpcRemoteLogClient), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlRpcRemoteLogClient)
      jresult => object
    end select
  end function

  recursive function XmlRpcRemoteLogClient_jnew_1(j_clientInfo) result(this)
    class(AbeClientInformationInterface), target, optional :: j_clientInfo
    class(XmlRpcRemoteLogClient), pointer :: this
    allocate(this)
    this%jclass = 'XmlRpcRemoteLogClient'
    this%f_noCrypt => NoCrypt_jnew_0()
        continue ! super()
  end function

  recursive function XmlRpcRemoteLogClient_jm_get_1(this, j_anyType) result(jresult)
    class(XmlRpcRemoteLogClient), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    class(BasicArrayList), pointer :: j_param
    character(len=:), allocatable :: j_serverUrl
    integer(4) :: j_index
    class(XmlRpcClient), pointer :: j_xmlRpcClient
    class(ABHashtable), pointer :: j_hashtable
    class(JObject), pointer :: j_result
    class(AbeClientInformationInterface), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(CommonLabels), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_param => BasicArrayListD_jnew_0()
            jtemp1 => this%jm_getClientInfo_0()
            j_serverUrl = jtemp1%jm_getLicenseServer_1(this%jm_getServer_0())
            j_index = JR_lastIndexOf(j_serverUrl, '/')
            j_serverUrl = (JR_substring(j_serverUrl, 0, (j_index + 1)) // 'logservssl.php')
            j_xmlRpcClient => XmlRpcClient_jnew_1(j_serverUrl)
            call this%jm_setClient_1(j_xmlRpcClient)
            jtemp2 => StringUtil_jm_getInstance_0()
            jtemp3 => StringUtil_jm_getInstance_0()
            call j_xmlRpcClient%jm_setBasicAuthentication_2(jtemp2%f_EMPTY_STRING, jtemp3%f_EMPTY_STRING)
            j_hashtable => ABHashtable_jcast(j_anyType)
            jdiscardBoolean = j_param%jm_add_1(j_hashtable)
            j_result => j_xmlRpcClient%jm_executeWithCrypt_3(this%jm_getRemoteMethod_0(), j_param, this%f_noCrypt)
            jtemp4 => CommonLabels_jm_getInstance_0()
            jtemp5 => CommonSeps_jm_getInstance_0()
            call JR_println(((jtemp4%f_RESULT_ // jtemp5%f_NEW_LINE) // JR_toString(j_result)))
            jresult => j_result
            return
  end function
end module XmlRpcRemoteLogClient_m

