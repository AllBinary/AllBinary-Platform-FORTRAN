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
module PaymentGatewayInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use TableMappingInterface_m
  implicit none

  type, extends(TableMappingInterface) :: PaymentGatewayInterface
  contains
    procedure :: jm_getEnable_0 => PaymentGatewayInterface_jm_getEnable_0
    procedure :: jm_getStoreName_0 => PaymentGatewayInterface_jm_getStoreName_0
    procedure :: jm_getName_0 => PaymentGatewayInterface_jm_getName_0
    procedure :: jm_getPaymentMethod_0 => PaymentGatewayInterface_jm_getPaymentMethod_0
    procedure :: jm_getMode_0 => PaymentGatewayInterface_jm_getMode_0
    procedure :: jm_getTestProtocol_0 => PaymentGatewayInterface_jm_getTestProtocol_0
    procedure :: jm_getTestServer_0 => PaymentGatewayInterface_jm_getTestServer_0
    procedure :: jm_getTestPort_0 => PaymentGatewayInterface_jm_getTestPort_0
    procedure :: jm_getTestPath_0 => PaymentGatewayInterface_jm_getTestPath_0
    procedure :: jm_getServerProtocol_0 => PaymentGatewayInterface_jm_getServerProtocol_0
    procedure :: jm_getServer_0 => PaymentGatewayInterface_jm_getServer_0
    procedure :: jm_getServerPort_0 => PaymentGatewayInterface_jm_getServerPort_0
    procedure :: jm_getServerPath_0 => PaymentGatewayInterface_jm_getServerPath_0
    procedure :: jm_getUserName_0 => PaymentGatewayInterface_jm_getUserName_0
    procedure :: jm_getPassword_0 => PaymentGatewayInterface_jm_getPassword_0
    procedure :: jm_getProxyProtocol_0 => PaymentGatewayInterface_jm_getProxyProtocol_0
    procedure :: jm_getProxyServer_0 => PaymentGatewayInterface_jm_getProxyServer_0
    procedure :: jm_getProxyPath_0 => PaymentGatewayInterface_jm_getProxyPath_0
    procedure :: jm_getProxyPort_0 => PaymentGatewayInterface_jm_getProxyPort_0
    procedure :: jm_getProxyUserName_0 => PaymentGatewayInterface_jm_getProxyUserName_0
    procedure :: jm_getProxyPassword_0 => PaymentGatewayInterface_jm_getProxyPassword_0
    procedure :: jm_getTimeout_0 => PaymentGatewayInterface_jm_getTimeout_0
    procedure :: jm_getProxyTimeout_0 => PaymentGatewayInterface_jm_getProxyTimeout_0
    procedure :: jm_getSpecial1_0 => PaymentGatewayInterface_jm_getSpecial1_0
    procedure :: jm_getSpecial2_0 => PaymentGatewayInterface_jm_getSpecial2_0
    procedure :: jm_getSpecial3_0 => PaymentGatewayInterface_jm_getSpecial3_0
    procedure :: jm_getSpecial4_0 => PaymentGatewayInterface_jm_getSpecial4_0
    procedure :: jm_getSpecial5_0 => PaymentGatewayInterface_jm_getSpecial5_0
    procedure :: jm_getSpecial6_0 => PaymentGatewayInterface_jm_getSpecial6_0
    procedure :: jm_getSpecial7_0 => PaymentGatewayInterface_jm_getSpecial7_0
    procedure :: jm_getSpecial8_0 => PaymentGatewayInterface_jm_getSpecial8_0
    procedure :: jm_getSpecial9_0 => PaymentGatewayInterface_jm_getSpecial9_0
    procedure :: jm_getLastModified_0 => PaymentGatewayInterface_jm_getLastModified_0
    procedure :: jm_getTimeEntered_0 => PaymentGatewayInterface_jm_getTimeEntered_0
    procedure :: jm_setEnable_1 => PaymentGatewayInterface_jm_setEnable_1
    procedure :: jm_setStoreName_1 => PaymentGatewayInterface_jm_setStoreName_1
    procedure :: jm_setName_1 => PaymentGatewayInterface_jm_setName_1
    procedure :: jm_setPaymentMethod_1 => PaymentGatewayInterface_jm_setPaymentMethod_1
    procedure :: jm_setMode_1 => PaymentGatewayInterface_jm_setMode_1
    procedure :: jm_setTestProtocol_1 => PaymentGatewayInterface_jm_setTestProtocol_1
    procedure :: jm_setTestServer_1 => PaymentGatewayInterface_jm_setTestServer_1
    procedure :: jm_setTestPort_1 => PaymentGatewayInterface_jm_setTestPort_1
    procedure :: jm_setTestPath_1 => PaymentGatewayInterface_jm_setTestPath_1
    procedure :: jm_setServerProtocol_1 => PaymentGatewayInterface_jm_setServerProtocol_1
    procedure :: jm_setServer_1 => PaymentGatewayInterface_jm_setServer_1
    procedure :: jm_setServerPort_1 => PaymentGatewayInterface_jm_setServerPort_1
    procedure :: jm_setServerPath_1 => PaymentGatewayInterface_jm_setServerPath_1
    procedure :: jm_setUserName_1 => PaymentGatewayInterface_jm_setUserName_1
    procedure :: jm_setPassword_1 => PaymentGatewayInterface_jm_setPassword_1
    procedure :: jm_setProxyProtocol_1 => PaymentGatewayInterface_jm_setProxyProtocol_1
    procedure :: jm_setProxyServer_1 => PaymentGatewayInterface_jm_setProxyServer_1
    procedure :: jm_setProxyPath_1 => PaymentGatewayInterface_jm_setProxyPath_1
    procedure :: jm_setProxyPort_1 => PaymentGatewayInterface_jm_setProxyPort_1
    procedure :: jm_setProxyUserName_1 => PaymentGatewayInterface_jm_setProxyUserName_1
    procedure :: jm_setProxyPassword_1 => PaymentGatewayInterface_jm_setProxyPassword_1
    procedure :: jm_setTimeout_1 => PaymentGatewayInterface_jm_setTimeout_1
    procedure :: jm_setProxyTimeout_1 => PaymentGatewayInterface_jm_setProxyTimeout_1
    procedure :: jm_setSpecial1_1 => PaymentGatewayInterface_jm_setSpecial1_1
    procedure :: jm_setSpecial2_1 => PaymentGatewayInterface_jm_setSpecial2_1
    procedure :: jm_setSpecial3_1 => PaymentGatewayInterface_jm_setSpecial3_1
    procedure :: jm_setSpecial4_1 => PaymentGatewayInterface_jm_setSpecial4_1
    procedure :: jm_setSpecial5_1 => PaymentGatewayInterface_jm_setSpecial5_1
    procedure :: jm_setSpecial6_1 => PaymentGatewayInterface_jm_setSpecial6_1
    procedure :: jm_setSpecial7_1 => PaymentGatewayInterface_jm_setSpecial7_1
    procedure :: jm_setSpecial8_1 => PaymentGatewayInterface_jm_setSpecial8_1
    procedure :: jm_setSpecial9_1 => PaymentGatewayInterface_jm_setSpecial9_1
    procedure :: jm_setLastModified_1 => PaymentGatewayInterface_jm_setLastModified_1
    procedure :: jm_setTimeEntered_1 => PaymentGatewayInterface_jm_setTimeEntered_1
    procedure :: jm_toHashMap_1 => PaymentGatewayInterface_jm_toHashMap_1
    procedure :: jm_toVector_1 => PaymentGatewayInterface_jm_toVector_1
  end type


contains

  function PaymentGatewayInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayInterface)
      jresult => object
    end select
  end function

  function PaymentGatewayInterface_jnew_0() result(this)
    class(PaymentGatewayInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayInterface'
  end function

  recursive function PaymentGatewayInterface_jm_getEnable_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getEnable'
  end function

  recursive function PaymentGatewayInterface_jm_getStoreName_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getStoreName'
  end function

  recursive function PaymentGatewayInterface_jm_getName_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getName'
  end function

  recursive function PaymentGatewayInterface_jm_getPaymentMethod_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getPaymentMethod'
  end function

  recursive function PaymentGatewayInterface_jm_getMode_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getMode'
  end function

  recursive function PaymentGatewayInterface_jm_getTestProtocol_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTestProtocol'
  end function

  recursive function PaymentGatewayInterface_jm_getTestServer_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTestServer'
  end function

  recursive function PaymentGatewayInterface_jm_getTestPort_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTestPort'
  end function

  recursive function PaymentGatewayInterface_jm_getTestPath_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTestPath'
  end function

  recursive function PaymentGatewayInterface_jm_getServerProtocol_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getServerProtocol'
  end function

  recursive function PaymentGatewayInterface_jm_getServer_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getServer'
  end function

  recursive function PaymentGatewayInterface_jm_getServerPort_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getServerPort'
  end function

  recursive function PaymentGatewayInterface_jm_getServerPath_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getServerPath'
  end function

  recursive function PaymentGatewayInterface_jm_getUserName_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getUserName'
  end function

  recursive function PaymentGatewayInterface_jm_getPassword_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getPassword'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyProtocol_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyProtocol'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyServer_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyServer'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyPath_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyPath'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyPort_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyPort'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyUserName_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyUserName'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyPassword_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyPassword'
  end function

  recursive function PaymentGatewayInterface_jm_getTimeout_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTimeout'
  end function

  recursive function PaymentGatewayInterface_jm_getProxyTimeout_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getProxyTimeout'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial1_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial1'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial2_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial2'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial3_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial3'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial4_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial4'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial5_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial5'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial6_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial6'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial7_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial7'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial8_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial8'
  end function

  recursive function PaymentGatewayInterface_jm_getSpecial9_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getSpecial9'
  end function

  recursive function PaymentGatewayInterface_jm_getLastModified_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getLastModified'
  end function

  recursive function PaymentGatewayInterface_jm_getTimeEntered_0(this) result(jresult)
    class(PaymentGatewayInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.getTimeEntered'
  end function

  recursive subroutine PaymentGatewayInterface_jm_setEnable_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setEnable'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setStoreName_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setStoreName'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setName_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setName'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setPaymentMethod_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setPaymentMethod'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setMode_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setMode'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTestProtocol_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTestProtocol'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTestServer_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTestServer'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTestPort_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTestPort'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTestPath_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTestPath'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setServerProtocol_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setServerProtocol'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setServer_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setServer'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setServerPort_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setServerPort'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setServerPath_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setServerPath'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setUserName_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setUserName'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setPassword_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setPassword'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyProtocol_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyProtocol'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyServer_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyServer'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyPath_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyPath'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyPort_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyPort'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyUserName_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyUserName'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyPassword_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyPassword'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTimeout_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTimeout'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setProxyTimeout_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setProxyTimeout'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial1_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial1'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial2_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial2'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial3_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial3'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial4_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial4'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial5_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial5'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial6_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial6'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial7_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial7'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial8_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial8'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setSpecial9_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setSpecial9'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setLastModified_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setLastModified'
  end subroutine

  recursive subroutine PaymentGatewayInterface_jm_setTimeEntered_1(this, j_value)
    class(PaymentGatewayInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentGatewayInterface.setTimeEntered'
  end subroutine

  recursive function PaymentGatewayInterface_jm_toHashMap_1(this, j_isEncrypted) result(jresult)
    class(PaymentGatewayInterface), target :: this
    logical, value :: j_isEncrypted
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.toHashMap'
  end function

  recursive function PaymentGatewayInterface_jm_toVector_1(this, j_isEncrypted) result(jresult)
    class(PaymentGatewayInterface), target :: this
    logical, value :: j_isEncrypted
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterface.toVector'
  end function
end module PaymentGatewayInterface_m

