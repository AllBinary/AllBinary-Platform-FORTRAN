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
module PaymentGatewayInterfaceFactory_m
  use JR_m
  use HashMap_m
  use BasicPaymentType_m
  use BasicPaymentTypeUtil_m
  use StdUtil_m
  use RequestParams_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentGatewayInterfaceFactoryInterface_m
  use PaymentGatewayInterface_m
  use PaymentGatewayData_m
  implicit none

  type, extends(PaymentGatewayInterfaceFactoryInterface) :: PaymentGatewayInterfaceFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => PaymentGatewayInterfaceFactory_jm_getInstance_1
    procedure :: jm_getInstance_1b => PaymentGatewayInterfaceFactory_jm_getInstance_1b
    procedure :: jm_getInstance_1c => PaymentGatewayInterfaceFactory_jm_getInstance_1c
  end type


contains

  function PaymentGatewayInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayInterfaceFactory)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayInterfaceFactory_jnew_0() result(this)
    class(PaymentGatewayInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayInterfaceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentGatewayInterfaceFactory_jm_getInstance_1(this, j_httpServletRequest) result(jresult)
    class(PaymentGatewayInterfaceFactory), target :: this
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(PaymentGatewayInterface), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(RequestParams), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            associate (jstatic_N70614 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70614%jm_contains_1(jtemp1%f_PAYMENT)) then
                call this%f_logUtil%jm_putF_3('Getting', this, j_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jtemp2 => RequestParams_jnew_1(j_httpServletRequest)
            jresult => this%jm_getInstance_1(jtemp2%jm_toHashMap_0())
            return
  end function

  recursive function PaymentGatewayInterfaceFactory_jm_getInstance_1b(this, j_paymentType) result(jresult)
    class(PaymentGatewayInterfaceFactory), target :: this
    class(BasicPaymentType), target, optional :: j_paymentType
    class(PaymentGatewayInterface), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp4%jm_createHashMap_0()
        associate (jstatic_N71068 => PaymentGatewayData_jstatic_NAME())
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N71068), j_paymentType%jm_getName_0())
        end associate
        jresult => this%jm_getInstance_1c(j_hashMap)
        return
  end function

  recursive function PaymentGatewayInterfaceFactory_jm_getInstance_1c(this, j_hashMap) result(jresult)
    class(PaymentGatewayInterfaceFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PaymentGatewayInterface), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: j_gatewayName
    class(BasicPaymentType), pointer :: j_paymentType
    class(PaymentGatewayInterfaceFactoryInterface), pointer :: j_paymentGatewayInterfaceFactoryInterface
    class(BasicPaymentTypeUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            associate (jstatic_N71287 => PaymentGatewayData_jstatic_NAME())
            j_gatewayName = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N71287)))
            end associate
            jtemp5 => BasicPaymentTypeUtil_jm_getInstance_0()
            j_paymentType => jtemp5%jm_get_1(j_gatewayName)
            associate (jstatic_N71403 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71403%jm_contains_1(jtemp6%f_PAYMENT)) then
                call this%f_logUtil%jm_putF_3(((('Getting PaymentGatewayInterface for PaymentType: ' // j_paymentType%jm_getName_0()) // ' with: ') // JR_toString(j_hashMap)), this, j_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_paymentGatewayInterfaceFactoryInterface => j_paymentType%jm_getPaymentGatewayInterfaceFactoryInterface_0()
            jresult => j_paymentGatewayInterfaceFactoryInterface%jm_getInstance_1c(j_hashMap)
            return
  end function
end module PaymentGatewayInterfaceFactory_m

