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
! package org.allbinary.logic.system.security.licensing.client
module XmlRpcAbeLicenseRetrievalClient_m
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
  use AbeClientLicense_m
  use AbeLicenseInterface_m
  use CommonLabels_m
  use ABHashtable_m
  use XmlRpcClient_m
  use XmlRpcException_m
  implicit none

  type, extends(XmlRpcAbeClient) :: XmlRpcAbeLicenseRetrievalClient
  contains
    procedure :: jm_get_2 => XmlRpcAbeLicenseRetrievalClient_jm_get_2
  end type


contains

  function XmlRpcAbeLicenseRetrievalClient_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlRpcAbeLicenseRetrievalClient), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlRpcAbeLicenseRetrievalClient)
      jresult => object
    end select
  end function

  recursive function XmlRpcAbeLicenseRetrievalClient_jnew_1(j_clientInfo) result(this)
    class(AbeClientInformationInterface), target, optional :: j_clientInfo
    class(XmlRpcAbeLicenseRetrievalClient), pointer :: this
    allocate(this)
    this%jclass = 'XmlRpcAbeLicenseRetrievalClient'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function XmlRpcAbeLicenseRetrievalClient_jm_get_2(this, j_anyType, j_cryptInterface) result(jresult)
    class(XmlRpcAbeLicenseRetrievalClient), target :: this
    class(JObject), target, optional :: j_anyType
    class(CryptInterface), target, optional :: j_cryptInterface
    class(JObject), pointer :: jresult
    character(len=:), allocatable :: j_server
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_param
    class(XmlRpcClient), pointer :: j_xmlRpcClient
    class(ABHashtable), pointer :: j_hashtable
    class(JObject), pointer :: j_result
    class(ABHashtable), pointer :: j_resultHashtable
    class(AbeLicenseInterface), pointer :: j_abeLicenseInterface
    class(AbeClientInformationInterface), pointer :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(AbeClientInformationInterface), pointer :: jtemp5
    class(ExceptionUtil), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getClientInfo_0()
            j_server = jtemp1%jm_getLicenseServer_1(this%jm_getServer_0())
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_TRYING)
            jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getServer_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SEP)
            jdiscardRef => j_stringBuffer%jm_append_1(j_server)
            jtemp2 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp2%f_START_LABEL // j_stringBuffer%jm_toString_0()), this, this%f_commonStrings%f_GET)
            j_param => BasicArrayListD_jnew_0()
            j_xmlRpcClient => XmlRpcClient_jnew_1(j_server)
            call this%jm_setClient_1(j_xmlRpcClient)
            jtemp3 => StringUtil_jm_getInstance_0()
            jtemp4 => StringUtil_jm_getInstance_0()
            call j_xmlRpcClient%jm_setBasicAuthentication_2(jtemp3%f_EMPTY_STRING, jtemp4%f_EMPTY_STRING)
            jtemp5 => this%jm_getClientInfo_0()
            j_hashtable => jtemp5%jm_toHashtable_0()
            call this%f_logUtil%jm_putF_3((this%f_CLIENT_INFO // j_hashtable%jm_toString_0()), this, this%f_commonStrings%f_GET)
            jdiscardBoolean = j_param%jm_add_1(j_hashtable)
            j_result => j_xmlRpcClient%jm_executeWithCrypt_3(this%jm_getRemoteMethod_0(), j_param, j_cryptInterface)
            call this%f_logUtil%jm_putF_3((this%f_RESULT // JR_toString(j_result)), this, this%f_commonStrings%f_GET)
            j_resultHashtable => ABHashtable_jcast(j_result)
            if ((.not. AbeClientLicense_jm_hasRequiredKeys_1(j_resultHashtable))) then
                call this%f_logUtil%jm_putF_3(this%f_INVALID, this, this%f_commonStrings%f_GET)
                jresult => this%jm_tryAnother_1(j_anyType)
                return
            end if
            j_abeLicenseInterface => AbeClientLicense_jnew_1(j_resultHashtable)
            call this%f_logUtil%jm_putF_3((this%f_commonStrings%f_END // j_stringBuffer%jm_toString_0()), this, this%f_commonStrings%f_GET)
            call XmlRpcAbeClient_jsetstatic_isOnline(.true.)
            jresult => j_abeLicenseInterface
            return
  end function
end module XmlRpcAbeLicenseRetrievalClient_m

