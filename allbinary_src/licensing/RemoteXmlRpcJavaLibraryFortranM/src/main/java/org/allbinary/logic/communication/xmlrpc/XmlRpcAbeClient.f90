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
! package org.allbinary.logic.communication.xmlrpc
module XmlRpcAbeClient_m
  use JR_m
  use MyRandomFactory_m
  use NullUtil_m
  use ForcedLogUtil_m
  use LogUtil_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use CommonLabels_m
  use CommonSeps_m
  use CommonStrings_m
  use NullXmlRpcHandler_m
  use XmlRpcClient_m
  use XmlRpcHandler_m
  implicit none

  type, extends(JObject) :: XmlRpcAbeClient
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_remoteMethod
    class(AbeClientInformationInterface), pointer :: f_clientInfo => null()
    class(XmlRpcHandler), pointer :: f_client => null()
    integer(4) :: f_server = 0
    integer(4) :: f_start = 0
    integer(4) :: f_maxServers = 0
    logical :: f_isDone = .false.
    character(len=:), allocatable :: f_START_SERVER
    character(len=:), allocatable :: f_TRYING
    character(len=:), allocatable :: f_SEP
    character(len=:), allocatable :: f_CLIENT_INFO
    character(len=:), allocatable :: f_RESULT
    character(len=:), allocatable :: f_INVALID
    character(len=:), allocatable :: f_EXCEPTION_IN_CLIENT
    character(len=:), allocatable :: f_SERVER_REPORTED_ERROR
    character(len=:), allocatable :: f_UNKNOWN_ERROR
    character(len=:), allocatable :: f_TRYING_OTHER_SERVERS
    character(len=:), allocatable :: f_HOST_NOT_RESOLVED_MSG
    character(len=:), allocatable :: f_HOST_NOT_RESOLVED
    class(MyRandomFactory), pointer :: f_myRandomFactory => null()
  contains
    procedure :: jm_get_1 => XmlRpcAbeClient_jm_get_1
    procedure :: jm_tryAnother_1 => XmlRpcAbeClient_jm_tryAnother_1
    procedure :: jm_getClientInfo_0 => XmlRpcAbeClient_jm_getClientInfo_0
    procedure :: jm_getClient_0 => XmlRpcAbeClient_jm_getClient_0
    procedure :: jm_setClient_1 => XmlRpcAbeClient_jm_setClient_1
    procedure :: jm_getServer_0 => XmlRpcAbeClient_jm_getServer_0
    procedure :: jm_setServer_1 => XmlRpcAbeClient_jm_setServer_1
    procedure :: jm_getStart_0 => XmlRpcAbeClient_jm_getStart_0
    procedure :: jm_setStart_1 => XmlRpcAbeClient_jm_setStart_1
    procedure :: jm_getMaxServers_0 => XmlRpcAbeClient_jm_getMaxServers_0
    procedure :: jm_setMaxServers_1 => XmlRpcAbeClient_jm_setMaxServers_1
    procedure :: jm_isIsDone_0 => XmlRpcAbeClient_jm_isIsDone_0
    procedure :: jm_setIsDone_1 => XmlRpcAbeClient_jm_setIsDone_1
    procedure :: jm_getRemoteMethod_0 => XmlRpcAbeClient_jm_getRemoteMethod_0
  end type

  logical, save :: XmlRpcAbeClient_jcell_isOnline
  logical, save :: XmlRpcAbeClient_jset_isOnline = .false.

contains

  function XmlRpcAbeClient_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlRpcAbeClient), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlRpcAbeClient)
      jresult => object
    end select
  end function

  function XmlRpcAbeClient_jstatic_isOnline() result(jresult)
    logical :: jresult
    if (.not. XmlRpcAbeClient_jset_isOnline) then
      XmlRpcAbeClient_jset_isOnline = .true.
      XmlRpcAbeClient_jcell_isOnline = .true.
    end if
    jresult = XmlRpcAbeClient_jcell_isOnline
  end function

  subroutine XmlRpcAbeClient_jsetstatic_isOnline(jvalue)
    logical, value :: jvalue
    XmlRpcAbeClient_jset_isOnline = .true.
    XmlRpcAbeClient_jcell_isOnline = jvalue
  end subroutine

  recursive function XmlRpcAbeClient_jnew_2(j_clientInfo, j_remoteMethod) result(this)
    class(AbeClientInformationInterface), target, optional :: j_clientInfo
    character(len=*), intent(in) :: j_remoteMethod
    class(XmlRpcAbeClient), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonLabels), pointer :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'XmlRpcAbeClient'
    this%f_remoteMethod = ''
    this%f_START_SERVER = ''
    this%f_TRYING = ''
    this%f_SEP = ''
    this%f_CLIENT_INFO = ''
    this%f_RESULT = ''
    this%f_INVALID = ''
    this%f_EXCEPTION_IN_CLIENT = ''
    this%f_SERVER_REPORTED_ERROR = ''
    this%f_UNKNOWN_ERROR = ''
    this%f_TRYING_OTHER_SERVERS = ''
    this%f_HOST_NOT_RESOLVED_MSG = ''
    this%f_HOST_NOT_RESOLVED = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    this%f_client => NullXmlRpcHandler_jstatic_NULL_XML_RPC_HANDLER()
    
    
    
    
    this%f_START_SERVER = 'Start With Server #'
    this%f_TRYING = 'Trying Server #'
    jtemp1 => CommonLabels_jm_getInstance_0()
    this%f_SEP = jtemp1%f_COLON_SEP
    this%f_CLIENT_INFO = JR_unescape('Client Info: \n')
    jtemp2 => CommonLabels_jm_getInstance_0()
    jtemp3 => CommonSeps_jm_getInstance_0()
    this%f_RESULT = (jtemp2%f_RESULT_ // jtemp3%f_NEW_LINE)
    this%f_INVALID = 'License data is Invalid Trying Other Servers'
    this%f_EXCEPTION_IN_CLIENT = 'Exception in client'
    this%f_SERVER_REPORTED_ERROR = 'Server reported error'
    this%f_UNKNOWN_ERROR = 'Unknown License Retrieval Failure'
    this%f_TRYING_OTHER_SERVERS = 'IOException Trying Other Servers'
    this%f_HOST_NOT_RESOLVED_MSG = 'Not Trying Again Since Host Unresolved'
    this%f_HOST_NOT_RESOLVED = 'Host is unresolved'
    this%f_myRandomFactory => MyRandomFactory_jm_getInstance_0()
        this%f_remoteMethod = j_remoteMethod
        this%f_clientInfo => j_clientInfo
        if ((j_clientInfo%jm_getNumberOfLicenseServers_0() > 1)) then
            this%f_maxServers = (j_clientInfo%jm_getNumberOfLicenseServers_0() - 2)
            this%f_start = (this%f_myRandomFactory%jm_getAbsoluteNextInt_1(this%f_maxServers) + 1)
        else if ((j_clientInfo%jm_getNumberOfLicenseServers_0() == 1)) then
            this%f_maxServers = 0
            this%f_start = 0
        end if
        this%f_isDone = .false.
        this%f_server = this%f_start
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_START_SERVER)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getServer_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1(j_clientInfo%jm_getLicenseServer_1(this%jm_getServer_0()))
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function XmlRpcAbeClient_jm_get_1(this, j_anyType) result(jresult)
    class(XmlRpcAbeClient), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call ForcedLogUtil_jm_log_2(this%f_commonStrings%f_NOT_IMPLEMENTED, this)
        jtemp4 => NullUtil_jm_getInstance_0()
        jresult => jtemp4%f_NULL_OBJECT
        return
  end function

  recursive function XmlRpcAbeClient_jm_tryAnother_1(this, j_anyType) result(jresult)
    class(XmlRpcAbeClient), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    logical :: jsc_N71743
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%jm_getServer_0() < this%jm_getMaxServers_0())) then
            call this%jm_setServer_1((this%jm_getServer_0() + 1))
        else
            call this%jm_setServer_1(0)
        end if
        jsc_N71743 = (this%jm_getServer_0() /= this%jm_getStart_0())
        if (jsc_N71743) then
            jsc_N71743 = (.not. this%jm_isIsDone_0())
        end if
        if (jsc_N71743) then
            jresult => this%jm_get_1(j_anyType)
            return
        else
            call this%jm_setIsDone_1(.true.)
        end if
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function XmlRpcAbeClient_jm_getClientInfo_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    class(AbeClientInformationInterface), pointer :: jresult
        jresult => this%f_clientInfo
        return
  end function

  recursive function XmlRpcAbeClient_jm_getClient_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    class(XmlRpcHandler), pointer :: jresult
        jresult => this%f_client
        return
  end function

  recursive subroutine XmlRpcAbeClient_jm_setClient_1(this, j_client)
    class(XmlRpcAbeClient), target :: this
    class(XmlRpcClient), target, optional :: j_client
        this%f_client => j_client
  end subroutine

  recursive function XmlRpcAbeClient_jm_getServer_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    integer(4) :: jresult
        jresult = this%f_server
        return
  end function

  recursive subroutine XmlRpcAbeClient_jm_setServer_1(this, j_server)
    class(XmlRpcAbeClient), target :: this
    integer(4), value :: j_server
        this%f_server = j_server
  end subroutine

  recursive function XmlRpcAbeClient_jm_getStart_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    integer(4) :: jresult
        jresult = this%f_start
        return
  end function

  recursive subroutine XmlRpcAbeClient_jm_setStart_1(this, j_start)
    class(XmlRpcAbeClient), target :: this
    integer(4), value :: j_start
        this%f_start = j_start
  end subroutine

  recursive function XmlRpcAbeClient_jm_getMaxServers_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    integer(4) :: jresult
        jresult = this%f_maxServers
        return
  end function

  recursive subroutine XmlRpcAbeClient_jm_setMaxServers_1(this, j_maxServers)
    class(XmlRpcAbeClient), target :: this
    integer(4), value :: j_maxServers
        this%f_maxServers = j_maxServers
  end subroutine

  recursive function XmlRpcAbeClient_jm_isIsDone_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    logical :: jresult
        jresult = this%f_isDone
        return
  end function

  recursive subroutine XmlRpcAbeClient_jm_setIsDone_1(this, j_isDone)
    class(XmlRpcAbeClient), target :: this
    logical, value :: j_isDone
        this%f_isDone = j_isDone
  end subroutine

  recursive function XmlRpcAbeClient_jm_getRemoteMethod_0(this) result(jresult)
    class(XmlRpcAbeClient), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_remoteMethod
        return
  end function
end module XmlRpcAbeClient_m

