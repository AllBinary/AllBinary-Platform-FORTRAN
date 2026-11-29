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
! package org.allbinary.business.user.commerce.money.payment.gateway
module PaymentGateway_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use UserData_m
  use PaymentData_m
  use StdUtil_m
  use SuperCrypt_m
  use StringUtil_m
  use PaymentGatewayInterface_m
  use PaymentGatewayData_m
  use PaymentGatewayPrimaryKey_m
  implicit none

  type, extends(PaymentGatewayInterface) :: PaymentGateway
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_enable
    character(len=:), allocatable :: f_paymentMethod
    character(len=:), allocatable :: f_mode
    character(len=:), allocatable :: f_testProtocol
    character(len=:), allocatable :: f_testServer
    character(len=:), allocatable :: f_testPort
    character(len=:), allocatable :: f_testPath
    character(len=:), allocatable :: f_serverProtocol
    character(len=:), allocatable :: f_server
    character(len=:), allocatable :: f_serverPort
    character(len=:), allocatable :: f_serverPath
    character(len=:), allocatable :: f_timeout
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_proxyProtocol
    character(len=:), allocatable :: f_proxyServer
    character(len=:), allocatable :: f_proxyPort
    character(len=:), allocatable :: f_proxyPath
    character(len=:), allocatable :: f_proxyUserName
    character(len=:), allocatable :: f_proxyPassword
    character(len=:), allocatable :: f_proxyTimeout
    character(len=:), allocatable :: f_special1
    character(len=:), allocatable :: f_special2
    character(len=:), allocatable :: f_special3
    character(len=:), allocatable :: f_special4
    character(len=:), allocatable :: f_special5
    character(len=:), allocatable :: f_special6
    character(len=:), allocatable :: f_special7
    character(len=:), allocatable :: f_special8
    character(len=:), allocatable :: f_special9
    character(len=:), allocatable :: f_lastModified
    character(len=:), allocatable :: f_timeEntered
  contains
    procedure :: jm_getFormData_1 => PaymentGateway_jm_getFormData_1
    procedure :: jm_getStoreName_0 => PaymentGateway_jm_getStoreName_0
    procedure :: jm_getName_0 => PaymentGateway_jm_getName_0
    procedure :: jm_getEnable_0 => PaymentGateway_jm_getEnable_0
    procedure :: jm_getPaymentMethod_0 => PaymentGateway_jm_getPaymentMethod_0
    procedure :: jm_getMode_0 => PaymentGateway_jm_getMode_0
    procedure :: jm_getTestProtocol_0 => PaymentGateway_jm_getTestProtocol_0
    procedure :: jm_getTestServer_0 => PaymentGateway_jm_getTestServer_0
    procedure :: jm_getTestPort_0 => PaymentGateway_jm_getTestPort_0
    procedure :: jm_getTestPath_0 => PaymentGateway_jm_getTestPath_0
    procedure :: jm_getServerProtocol_0 => PaymentGateway_jm_getServerProtocol_0
    procedure :: jm_getServer_0 => PaymentGateway_jm_getServer_0
    procedure :: jm_getServerPort_0 => PaymentGateway_jm_getServerPort_0
    procedure :: jm_getServerPath_0 => PaymentGateway_jm_getServerPath_0
    procedure :: jm_getUserName_0 => PaymentGateway_jm_getUserName_0
    procedure :: jm_getPassword_0 => PaymentGateway_jm_getPassword_0
    procedure :: jm_getProxyProtocol_0 => PaymentGateway_jm_getProxyProtocol_0
    procedure :: jm_getProxyServer_0 => PaymentGateway_jm_getProxyServer_0
    procedure :: jm_getProxyPath_0 => PaymentGateway_jm_getProxyPath_0
    procedure :: jm_getProxyPort_0 => PaymentGateway_jm_getProxyPort_0
    procedure :: jm_getProxyUserName_0 => PaymentGateway_jm_getProxyUserName_0
    procedure :: jm_getProxyPassword_0 => PaymentGateway_jm_getProxyPassword_0
    procedure :: jm_getTimeout_0 => PaymentGateway_jm_getTimeout_0
    procedure :: jm_getProxyTimeout_0 => PaymentGateway_jm_getProxyTimeout_0
    procedure :: jm_getSpecial1_0 => PaymentGateway_jm_getSpecial1_0
    procedure :: jm_getSpecial2_0 => PaymentGateway_jm_getSpecial2_0
    procedure :: jm_getSpecial3_0 => PaymentGateway_jm_getSpecial3_0
    procedure :: jm_getSpecial4_0 => PaymentGateway_jm_getSpecial4_0
    procedure :: jm_getSpecial5_0 => PaymentGateway_jm_getSpecial5_0
    procedure :: jm_getSpecial6_0 => PaymentGateway_jm_getSpecial6_0
    procedure :: jm_getSpecial7_0 => PaymentGateway_jm_getSpecial7_0
    procedure :: jm_getSpecial8_0 => PaymentGateway_jm_getSpecial8_0
    procedure :: jm_getSpecial9_0 => PaymentGateway_jm_getSpecial9_0
    procedure :: jm_getLastModified_0 => PaymentGateway_jm_getLastModified_0
    procedure :: jm_getTimeEntered_0 => PaymentGateway_jm_getTimeEntered_0
    procedure :: jm_setEnable_1 => PaymentGateway_jm_setEnable_1
    procedure :: jm_setStoreName_1 => PaymentGateway_jm_setStoreName_1
    procedure :: jm_setName_1 => PaymentGateway_jm_setName_1
    procedure :: jm_setPaymentMethod_1 => PaymentGateway_jm_setPaymentMethod_1
    procedure :: jm_setMode_1 => PaymentGateway_jm_setMode_1
    procedure :: jm_setTestProtocol_1 => PaymentGateway_jm_setTestProtocol_1
    procedure :: jm_setTestServer_1 => PaymentGateway_jm_setTestServer_1
    procedure :: jm_setTestPort_1 => PaymentGateway_jm_setTestPort_1
    procedure :: jm_setTestPath_1 => PaymentGateway_jm_setTestPath_1
    procedure :: jm_setServerProtocol_1 => PaymentGateway_jm_setServerProtocol_1
    procedure :: jm_setServer_1 => PaymentGateway_jm_setServer_1
    procedure :: jm_setServerPort_1 => PaymentGateway_jm_setServerPort_1
    procedure :: jm_setServerPath_1 => PaymentGateway_jm_setServerPath_1
    procedure :: jm_setTimeout_1 => PaymentGateway_jm_setTimeout_1
    procedure :: jm_setUserName_1 => PaymentGateway_jm_setUserName_1
    procedure :: jm_setPassword_1 => PaymentGateway_jm_setPassword_1
    procedure :: jm_setProxyProtocol_1 => PaymentGateway_jm_setProxyProtocol_1
    procedure :: jm_setProxyServer_1 => PaymentGateway_jm_setProxyServer_1
    procedure :: jm_setProxyPort_1 => PaymentGateway_jm_setProxyPort_1
    procedure :: jm_setProxyPath_1 => PaymentGateway_jm_setProxyPath_1
    procedure :: jm_setProxyUserName_1 => PaymentGateway_jm_setProxyUserName_1
    procedure :: jm_setProxyPassword_1 => PaymentGateway_jm_setProxyPassword_1
    procedure :: jm_setProxyTimeout_1 => PaymentGateway_jm_setProxyTimeout_1
    procedure :: jm_setSpecial1_1 => PaymentGateway_jm_setSpecial1_1
    procedure :: jm_setSpecial2_1 => PaymentGateway_jm_setSpecial2_1
    procedure :: jm_setSpecial3_1 => PaymentGateway_jm_setSpecial3_1
    procedure :: jm_setSpecial4_1 => PaymentGateway_jm_setSpecial4_1
    procedure :: jm_setSpecial5_1 => PaymentGateway_jm_setSpecial5_1
    procedure :: jm_setSpecial6_1 => PaymentGateway_jm_setSpecial6_1
    procedure :: jm_setSpecial7_1 => PaymentGateway_jm_setSpecial7_1
    procedure :: jm_setSpecial8_1 => PaymentGateway_jm_setSpecial8_1
    procedure :: jm_setSpecial9_1 => PaymentGateway_jm_setSpecial9_1
    procedure :: jm_setLastModified_1 => PaymentGateway_jm_setLastModified_1
    procedure :: jm_setTimeEntered_1 => PaymentGateway_jm_setTimeEntered_1
    procedure :: jm_toHashMap_0 => PaymentGateway_jm_toHashMap_0
    procedure :: jm_toHashMap_1 => PaymentGateway_jm_toHashMap_1
    procedure :: jm_toVector_0 => PaymentGateway_jm_toVector_0
    procedure :: jm_toVector_1 => PaymentGateway_jm_toVector_1
    procedure :: jm_getKey_0 => PaymentGateway_jm_getKey_0
  end type


contains

  function PaymentGateway_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGateway), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGateway)
      jresult => object
    end select
  end function

  recursive function PaymentGateway_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PaymentGateway), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGateway'
    this%f_storeName = ''
    this%f_name = ''
    this%f_enable = ''
    this%f_paymentMethod = ''
    this%f_mode = ''
    this%f_testProtocol = ''
    this%f_testServer = ''
    this%f_testPort = ''
    this%f_testPath = ''
    this%f_serverProtocol = ''
    this%f_server = ''
    this%f_serverPort = ''
    this%f_serverPath = ''
    this%f_timeout = ''
    this%f_userName = ''
    this%f_password = ''
    this%f_proxyProtocol = ''
    this%f_proxyServer = ''
    this%f_proxyPort = ''
    this%f_proxyPath = ''
    this%f_proxyUserName = ''
    this%f_proxyPassword = ''
    this%f_proxyTimeout = ''
    this%f_special1 = ''
    this%f_special2 = ''
    this%f_special3 = ''
    this%f_special4 = ''
    this%f_special5 = ''
    this%f_special6 = ''
    this%f_special7 = ''
    this%f_special8 = ''
    this%f_special9 = ''
    this%f_lastModified = ''
    this%f_timeEntered = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive subroutine PaymentGateway_jm_getFormData_1(this, j_hashMap)
    class(PaymentGateway), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_empty
    class(StoreFrontData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(EntryData), pointer :: jtemp4
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_empty = j_stringUtil%f_EMPTY_STRING
        jtemp1 => StoreFrontData_jm_getInstance_0()
        this%f_storeName = JR_toString(j_hashMap%jm_get_1(JR_toString(jtemp1%f_NAME)))
        associate (jstatic_N71120 => PaymentGatewayData_jstatic_NAME())
        this%f_name = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71120)))
        end associate
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_enable = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jtemp2%f_ENABLE))))
        associate (jstatic_N71322 => PaymentData_jstatic_METHOD())
        this%f_paymentMethod = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71322))))
        end associate
        associate (jstatic_N71416 => PaymentGatewayData_jstatic_MODE())
        this%f_mode = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71416))))
        end associate
        associate (jstatic_N71510 => PaymentGatewayData_jstatic_TESTPROTOCOL())
        this%f_testProtocol = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71510))))
        end associate
        associate (jstatic_N71604 => PaymentGatewayData_jstatic_TESTSERVER())
        this%f_testServer = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71604))))
        end associate
        associate (jstatic_N71698 => PaymentGatewayData_jstatic_TESTPORT())
        this%f_testPort = j_stringUtil%jm_getNonNull_1(JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71698))))
        end associate
        associate (jstatic_N71775 => PaymentGatewayData_jstatic_TESTPATH())
        this%f_testPath = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71775)))
        end associate
        if (.false.) then
            this%f_testPath = j_empty
        end if
        associate (jstatic_N71901 => PaymentGatewayData_jstatic_SERVERPROTOCOL())
        this%f_serverProtocol = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71901)))
        end associate
        if (.false.) then
            this%f_serverProtocol = j_empty
        end if
        associate (jstatic_N72027 => PaymentGatewayData_jstatic_SERVER())
        this%f_server = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72027)))
        end associate
        if (.false.) then
            this%f_server = j_empty
        end if
        associate (jstatic_N72153 => PaymentGatewayData_jstatic_SERVERPORT())
        this%f_serverPort = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72153)))
        end associate
        if (.false.) then
            this%f_serverPort = j_empty
        end if
        associate (jstatic_N72279 => PaymentGatewayData_jstatic_SERVERPATH())
        this%f_serverPath = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72279)))
        end associate
        if (.false.) then
            this%f_serverPath = j_empty
        end if
        associate (jstatic_N72405 => UserData_jstatic_USERNAME())
        this%f_userName = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72405)))
        end associate
        if (.false.) then
            this%f_userName = j_empty
        end if
        associate (jstatic_N72531 => UserData_jstatic_PASSWORD())
        this%f_password = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72531)))
        end associate
        if (.false.) then
            this%f_password = j_empty
        end if
        associate (jstatic_N72657 => PaymentGatewayData_jstatic_TIMEOUT())
        this%f_timeout = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72657)))
        end associate
        if (.false.) then
            this%f_timeout = j_empty
        end if
        associate (jstatic_N72783 => PaymentGatewayData_jstatic_PROXYPROTOCOL())
        this%f_proxyProtocol = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72783)))
        end associate
        if (.false.) then
            this%f_proxyProtocol = j_empty
        end if
        associate (jstatic_N72909 => PaymentGatewayData_jstatic_PROXYSERVER())
        this%f_proxyServer = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N72909)))
        end associate
        if (.false.) then
            this%f_proxyServer = j_empty
        end if
        associate (jstatic_N73035 => PaymentGatewayData_jstatic_PROXYPORT())
        this%f_proxyPort = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73035)))
        end associate
        if (.false.) then
            this%f_proxyPort = j_empty
        end if
        associate (jstatic_N73161 => PaymentGatewayData_jstatic_PROXYPATH())
        this%f_proxyPath = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73161)))
        end associate
        if (.false.) then
            this%f_proxyPath = j_empty
        end if
        associate (jstatic_N73287 => PaymentGatewayData_jstatic_PROXYUSERNAME())
        this%f_proxyUserName = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73287)))
        end associate
        if (.false.) then
            this%f_proxyUserName = j_empty
        end if
        associate (jstatic_N73413 => PaymentGatewayData_jstatic_PROXYPASSWORD())
        this%f_proxyPassword = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73413)))
        end associate
        if (.false.) then
            this%f_proxyPassword = j_empty
        end if
        associate (jstatic_N73539 => PaymentGatewayData_jstatic_PROXYTIMEOUT())
        this%f_proxyTimeout = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73539)))
        end associate
        if (.false.) then
            this%f_proxyTimeout = j_empty
        end if
        associate (jstatic_N73665 => PaymentGatewayData_jstatic_SPECIAL1())
        this%f_special1 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73665)))
        end associate
        if (.false.) then
            this%f_special1 = j_empty
        end if
        associate (jstatic_N73791 => PaymentGatewayData_jstatic_SPECIAL2())
        this%f_special2 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73791)))
        end associate
        if (.false.) then
            this%f_special2 = j_empty
        end if
        associate (jstatic_N73917 => PaymentGatewayData_jstatic_SPECIAL3())
        this%f_special3 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N73917)))
        end associate
        if (.false.) then
            this%f_special3 = j_empty
        end if
        associate (jstatic_N74043 => PaymentGatewayData_jstatic_SPECIAL4())
        this%f_special4 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74043)))
        end associate
        if (.false.) then
            this%f_special4 = j_empty
        end if
        associate (jstatic_N74169 => PaymentGatewayData_jstatic_SPECIAL5())
        this%f_special5 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74169)))
        end associate
        if (.false.) then
            this%f_special5 = j_empty
        end if
        associate (jstatic_N74295 => PaymentGatewayData_jstatic_SPECIAL6())
        this%f_special6 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74295)))
        end associate
        if (.false.) then
            this%f_special6 = j_empty
        end if
        associate (jstatic_N74421 => PaymentGatewayData_jstatic_SPECIAL7())
        this%f_special7 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74421)))
        end associate
        if (.false.) then
            this%f_special7 = j_empty
        end if
        associate (jstatic_N74547 => PaymentGatewayData_jstatic_SPECIAL8())
        this%f_special8 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74547)))
        end associate
        if (.false.) then
            this%f_special8 = j_empty
        end if
        associate (jstatic_N74673 => PaymentGatewayData_jstatic_SPECIAL9())
        this%f_special9 = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N74673)))
        end associate
        if (.false.) then
            this%f_special9 = j_empty
        end if
        jtemp3 => EntryData_jm_getInstance_0()
        this%f_lastModified = JR_toString(j_hashMap%jm_get_1(JR_toString(jtemp3%f_LASTMODIFIED)))
        if (.false.) then
            this%f_lastModified = j_empty
        end if
        jtemp4 => EntryData_jm_getInstance_0()
        this%f_timeEntered = JR_toString(j_hashMap%jm_get_1(JR_toString(jtemp4%f_TIMECREATED)))
        if (.false.) then
            this%f_timeEntered = j_empty
        end if
  end subroutine

  recursive function PaymentGateway_jm_getStoreName_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive function PaymentGateway_jm_getName_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function PaymentGateway_jm_getEnable_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_enable
        return
  end function

  recursive function PaymentGateway_jm_getPaymentMethod_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_paymentMethod
        return
  end function

  recursive function PaymentGateway_jm_getMode_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_mode
        return
  end function

  recursive function PaymentGateway_jm_getTestProtocol_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testProtocol
        return
  end function

  recursive function PaymentGateway_jm_getTestServer_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testServer
        return
  end function

  recursive function PaymentGateway_jm_getTestPort_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testPort
        return
  end function

  recursive function PaymentGateway_jm_getTestPath_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testPath
        return
  end function

  recursive function PaymentGateway_jm_getServerProtocol_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_serverProtocol
        return
  end function

  recursive function PaymentGateway_jm_getServer_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_server
        return
  end function

  recursive function PaymentGateway_jm_getServerPort_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_serverPort
        return
  end function

  recursive function PaymentGateway_jm_getServerPath_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_serverPath
        return
  end function

  recursive function PaymentGateway_jm_getUserName_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function PaymentGateway_jm_getPassword_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_password
        return
  end function

  recursive function PaymentGateway_jm_getProxyProtocol_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyProtocol
        return
  end function

  recursive function PaymentGateway_jm_getProxyServer_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyServer
        return
  end function

  recursive function PaymentGateway_jm_getProxyPath_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyPath
        return
  end function

  recursive function PaymentGateway_jm_getProxyPort_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyPort
        return
  end function

  recursive function PaymentGateway_jm_getProxyUserName_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyUserName
        return
  end function

  recursive function PaymentGateway_jm_getProxyPassword_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyPassword
        return
  end function

  recursive function PaymentGateway_jm_getTimeout_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeout
        return
  end function

  recursive function PaymentGateway_jm_getProxyTimeout_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_proxyTimeout
        return
  end function

  recursive function PaymentGateway_jm_getSpecial1_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special1
        return
  end function

  recursive function PaymentGateway_jm_getSpecial2_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special2
        return
  end function

  recursive function PaymentGateway_jm_getSpecial3_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special3
        return
  end function

  recursive function PaymentGateway_jm_getSpecial4_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special4
        return
  end function

  recursive function PaymentGateway_jm_getSpecial5_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special5
        return
  end function

  recursive function PaymentGateway_jm_getSpecial6_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special6
        return
  end function

  recursive function PaymentGateway_jm_getSpecial7_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special7
        return
  end function

  recursive function PaymentGateway_jm_getSpecial8_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special8
        return
  end function

  recursive function PaymentGateway_jm_getSpecial9_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special9
        return
  end function

  recursive function PaymentGateway_jm_getLastModified_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_lastModified
        return
  end function

  recursive function PaymentGateway_jm_getTimeEntered_0(this) result(jresult)
    class(PaymentGateway), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeEntered
        return
  end function

  recursive subroutine PaymentGateway_jm_setEnable_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_enable = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setStoreName_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setName_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setPaymentMethod_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_paymentMethod = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setMode_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_mode = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTestProtocol_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testProtocol = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTestServer_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testServer = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTestPort_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testPort = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTestPath_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testPath = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setServerProtocol_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_serverProtocol = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setServer_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_server = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setServerPort_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_serverPort = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setServerPath_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_serverPath = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTimeout_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_timeout = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setUserName_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userName = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setPassword_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_password = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyProtocol_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyProtocol = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyServer_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyServer = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyPort_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyPort = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyPath_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyPath = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyUserName_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyUserName = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyPassword_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyPassword = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setProxyTimeout_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_proxyTimeout = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial1_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special1 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial2_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special2 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial3_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special3 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial4_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special4 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial5_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special5 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial6_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special6 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial7_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special7 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial8_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special8 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setSpecial9_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_special9 = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setLastModified_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_lastModified = j_value
  end subroutine

  recursive subroutine PaymentGateway_jm_setTimeEntered_1(this, j_value)
    class(PaymentGateway), target :: this
    character(len=*), intent(in) :: j_value
        this%f_timeEntered = j_value
  end subroutine

  recursive function PaymentGateway_jm_toHashMap_0(this) result(jresult)
    class(PaymentGateway), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%jm_toHashMap_1(.true.)
        return
  end function

  recursive function PaymentGateway_jm_toHashMap_1(this, j_isEncrypted) result(jresult)
    class(PaymentGateway), target :: this
    logical, value :: j_isEncrypted
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_paymentGatewayHashMap
    class(SuperCrypt), pointer :: j_superCrypt
    class(StdUtil), pointer :: jtemp5
    class(EntryData), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(EntryData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StdUtil_jm_getInstance_0()
        j_paymentGatewayHashMap => jtemp5%jm_createHashMap_0()
        jtemp6 => EntryData_jm_getInstance_0()
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(jtemp6%f_ENABLE, this%f_enable)
        jtemp7 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jtemp7%f_NAME), this%f_storeName)
        associate (jstatic_N79352 => PaymentGatewayData_jstatic_NAME())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79352), this%jm_getName_0())
        end associate
        associate (jstatic_N79414 => PaymentData_jstatic_METHOD())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79414), this%f_paymentMethod)
        end associate
        associate (jstatic_N79472 => PaymentGatewayData_jstatic_MODE())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79472), this%f_mode)
        end associate
        associate (jstatic_N79530 => PaymentGatewayData_jstatic_TESTPROTOCOL())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79530), this%f_testProtocol)
        end associate
        associate (jstatic_N79588 => PaymentGatewayData_jstatic_TESTSERVER())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79588), this%f_testServer)
        end associate
        associate (jstatic_N79646 => PaymentGatewayData_jstatic_TESTPORT())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79646), this%f_testPort)
        end associate
        associate (jstatic_N79704 => PaymentGatewayData_jstatic_TESTPATH())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79704), this%f_testPath)
        end associate
        associate (jstatic_N79762 => PaymentGatewayData_jstatic_SERVERPROTOCOL())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79762), this%f_serverProtocol)
        end associate
        associate (jstatic_N79820 => PaymentGatewayData_jstatic_SERVER())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79820), this%f_server)
        end associate
        associate (jstatic_N79878 => PaymentGatewayData_jstatic_SERVERPORT())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79878), this%f_serverPort)
        end associate
        associate (jstatic_N79936 => PaymentGatewayData_jstatic_SERVERPATH())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N79936), this%f_serverPath)
        end associate
        if (j_isEncrypted) then
            j_superCrypt => SuperCrypt_jnew_1(PaymentGatewayData_jstatic_CRYPTNUM())
            associate (jstatic_N80191 => UserData_jstatic_USERNAME())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80191), j_superCrypt%jm_encrypt_1(this%f_userName))
            end associate
            associate (jstatic_N80268 => UserData_jstatic_PASSWORD())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80268), j_superCrypt%jm_encrypt_1(this%f_password))
            end associate
        else
            associate (jstatic_N80010 => UserData_jstatic_USERNAME())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80010), this%f_userName)
            end associate
            associate (jstatic_N80068 => UserData_jstatic_PASSWORD())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80068), this%f_password)
            end associate
        end if
        associate (jstatic_N80348 => PaymentGatewayData_jstatic_TIMEOUT())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80348), this%f_timeout)
        end associate
        associate (jstatic_N80406 => PaymentGatewayData_jstatic_PROXYPROTOCOL())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80406), this%f_proxyProtocol)
        end associate
        associate (jstatic_N80464 => PaymentGatewayData_jstatic_PROXYSERVER())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80464), this%f_proxyServer)
        end associate
        associate (jstatic_N80522 => PaymentGatewayData_jstatic_PROXYPORT())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80522), this%f_proxyPort)
        end associate
        associate (jstatic_N80580 => PaymentGatewayData_jstatic_PROXYPATH())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80580), this%f_proxyPath)
        end associate
        associate (jstatic_N80638 => PaymentGatewayData_jstatic_PROXYUSERNAME())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80638), this%f_proxyUserName)
        end associate
        associate (jstatic_N80696 => PaymentGatewayData_jstatic_PROXYPASSWORD())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80696), this%f_proxyPassword)
        end associate
        associate (jstatic_N80754 => PaymentGatewayData_jstatic_PROXYTIMEOUT())
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80754), this%f_proxyTimeout)
        end associate
        if (j_isEncrypted) then
            j_superCrypt => SuperCrypt_jnew_1(PaymentGatewayData_jstatic_CRYPTNUM())
            associate (jstatic_N81415 => PaymentGatewayData_jstatic_SPECIAL1())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81415), j_superCrypt%jm_encrypt_1(this%f_special1))
            end associate
            associate (jstatic_N81492 => PaymentGatewayData_jstatic_SPECIAL2())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81492), j_superCrypt%jm_encrypt_1(this%f_special2))
            end associate
            associate (jstatic_N81569 => PaymentGatewayData_jstatic_SPECIAL3())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81569), j_superCrypt%jm_encrypt_1(this%f_special3))
            end associate
            associate (jstatic_N81646 => PaymentGatewayData_jstatic_SPECIAL4())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81646), j_superCrypt%jm_encrypt_1(this%f_special4))
            end associate
            associate (jstatic_N81723 => PaymentGatewayData_jstatic_SPECIAL5())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81723), j_superCrypt%jm_encrypt_1(this%f_special5))
            end associate
            associate (jstatic_N81800 => PaymentGatewayData_jstatic_SPECIAL6())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81800), j_superCrypt%jm_encrypt_1(this%f_special6))
            end associate
            associate (jstatic_N81877 => PaymentGatewayData_jstatic_SPECIAL7())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81877), j_superCrypt%jm_encrypt_1(this%f_special7))
            end associate
            associate (jstatic_N81954 => PaymentGatewayData_jstatic_SPECIAL8())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81954), j_superCrypt%jm_encrypt_1(this%f_special8))
            end associate
        else
            associate (jstatic_N80828 => PaymentGatewayData_jstatic_SPECIAL1())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80828), this%f_special1)
            end associate
            associate (jstatic_N80886 => PaymentGatewayData_jstatic_SPECIAL2())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80886), this%f_special2)
            end associate
            associate (jstatic_N80944 => PaymentGatewayData_jstatic_SPECIAL3())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N80944), this%f_special3)
            end associate
            associate (jstatic_N81002 => PaymentGatewayData_jstatic_SPECIAL4())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81002), this%f_special4)
            end associate
            associate (jstatic_N81060 => PaymentGatewayData_jstatic_SPECIAL5())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81060), this%f_special5)
            end associate
            associate (jstatic_N81118 => PaymentGatewayData_jstatic_SPECIAL6())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81118), this%f_special6)
            end associate
            associate (jstatic_N81176 => PaymentGatewayData_jstatic_SPECIAL7())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81176), this%f_special7)
            end associate
            associate (jstatic_N81234 => PaymentGatewayData_jstatic_SPECIAL8())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81234), this%f_special8)
            end associate
            associate (jstatic_N81292 => PaymentGatewayData_jstatic_SPECIAL9())
            jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jstatic_N81292), this%f_special9)
            end associate
        end if
        jtemp8 => EntryData_jm_getInstance_0()
        jdiscardRef => j_paymentGatewayHashMap%jm_put_2(JR_toString(jtemp8%f_LASTMODIFIED), this%f_lastModified)
        jresult => j_paymentGatewayHashMap
        return
  end function

  recursive function PaymentGateway_jm_toVector_0(this) result(jresult)
    class(PaymentGateway), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_toVector_1(.true.)
        return
  end function

  recursive function PaymentGateway_jm_toVector_1(this, j_isEncrypted) result(jresult)
    class(PaymentGateway), target :: this
    logical, value :: j_isEncrypted
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_updateVector
    class(SuperCrypt), pointer :: j_superCrypt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_updateVector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_enable))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_storeName))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%jm_getName_0()))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_paymentMethod))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_mode))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_testProtocol))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_testServer))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_testPort))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_testPath))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_serverProtocol))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_server))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_serverPort))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_serverPath))
        if (j_isEncrypted) then
            j_superCrypt => SuperCrypt_jnew_1(PaymentGatewayData_jstatic_CRYPTNUM())
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_userName))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_password))
        else
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_userName))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_password))
        end if
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_timeout))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyProtocol))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyServer))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyPort))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyPath))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyUserName))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyPassword))
        jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_proxyTimeout))
        if (j_isEncrypted) then
            j_superCrypt => SuperCrypt_jnew_1(PaymentGatewayData_jstatic_CRYPTNUM())
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special1))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special2))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special3))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special4))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special5))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special6))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special7))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special8))
            jdiscardBoolean = j_updateVector%jm_add_1(j_superCrypt%jm_encrypt_1(this%f_special9))
        else
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special1))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special2))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special3))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special4))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special5))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special6))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special7))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special8))
            jdiscardBoolean = j_updateVector%jm_add_1(JR_boxString(this%f_special9))
        end if
        jresult => j_updateVector
        return
  end function

  recursive function PaymentGateway_jm_getKey_0(this) result(jresult)
    class(PaymentGateway), target :: this
    class(JObject), pointer :: jresult
        jresult => PaymentGatewayPrimaryKey_jnew_2(this%jm_getStoreName_0(), this%jm_getName_0())
        return
  end function
end module PaymentGateway_m

