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
! package org.allbinary.game.score.remote
module XmlRpcRemoteHighScoresClient_m
  use JR_m
  use StringUtil_m
  use IOException_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CryptInterface_m
  use LogUtil_m
  use XmlRpcAbeClient_m
  use ExceptionUtil_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ABHashtable_m
  use XmlRpcClient_m
  use XmlRpcException_m
  implicit none

  type, extends(XmlRpcAbeClient) :: XmlRpcRemoteHighScoresClient
    character(len=:), allocatable :: f_page
  contains
    procedure :: jm_get_2 => XmlRpcRemoteHighScoresClient_jm_get_2
  end type


contains

  function XmlRpcRemoteHighScoresClient_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlRpcRemoteHighScoresClient), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlRpcRemoteHighScoresClient)
      jresult => object
    end select
  end function

  recursive function XmlRpcRemoteHighScoresClient_jnew_3(j_clientInfo, j_page, j_remoteMethod) result(this)
    class(AbeClientInformationInterface), target, optional :: j_clientInfo
    character(len=*), intent(in) :: j_page
    character(len=*), intent(in) :: j_remoteMethod
    class(XmlRpcRemoteHighScoresClient), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlRpcRemoteHighScoresClient'
    this%f_page = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_page = j_page
        call this%jm_setServer_1(0)
  end function

  recursive function XmlRpcRemoteHighScoresClient_jm_get_2(this, j_anyType, j_cryptInterface) result(jresult)
    class(XmlRpcRemoteHighScoresClient), target :: this
    class(JObject), target, optional :: j_anyType
    class(CryptInterface), target, optional :: j_cryptInterface
    class(JObject), pointer :: jresult
    class(BasicArrayList), pointer :: j_param
    character(len=:), allocatable :: j_serverUrl
    integer(4) :: j_index
    class(StringMaker), pointer :: j_stringBuffer
    class(XmlRpcClient), pointer :: j_xmlRpcClient
    class(ABHashtable), pointer :: j_hashtable
    class(JObject), pointer :: j_result
    class(AbeClientInformationInterface), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(ExceptionUtil), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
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
            j_index = JR_lastIndexOf(j_serverUrl, iachar('/'))
            j_serverUrl = (JR_substring(j_serverUrl, 0, (j_index + 1)) // this%f_page)
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_TRYING)
            jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getServer_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SEP)
            jdiscardRef => j_stringBuffer%jm_append_1(j_serverUrl)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_GET)
            j_xmlRpcClient => XmlRpcClient_jnew_1(j_serverUrl)
            call this%jm_setClient_1(j_xmlRpcClient)
            jtemp2 => StringUtil_jm_getInstance_0()
            jtemp3 => StringUtil_jm_getInstance_0()
            call j_xmlRpcClient%jm_setBasicAuthentication_2(jtemp2%f_EMPTY_STRING, jtemp3%f_EMPTY_STRING)
            j_hashtable => ABHashtable_jcast(j_anyType)
            call this%f_logUtil%jm_putF_3((this%f_CLIENT_INFO // j_hashtable%jm_toString_0()), this, this%f_commonStrings%f_GET)
            jdiscardBoolean = j_param%jm_add_1(j_hashtable)
            j_result => j_xmlRpcClient%jm_executeWithCrypt_3(this%jm_getRemoteMethod_0(), j_param, j_cryptInterface)
            call this%f_logUtil%jm_putF_3((this%f_RESULT // JR_toString(j_result)), this, this%f_commonStrings%f_GET)
            call XmlRpcAbeClient_jsetstatic_isOnline(.true.)
            jresult => j_result
            return
  end function
end module XmlRpcRemoteHighScoresClient_m

