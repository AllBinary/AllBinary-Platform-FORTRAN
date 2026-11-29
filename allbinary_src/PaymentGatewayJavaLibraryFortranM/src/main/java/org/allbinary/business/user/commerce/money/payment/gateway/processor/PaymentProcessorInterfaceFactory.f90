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
! package org.allbinary.business.user.commerce.money.payment.gateway.processor
module PaymentProcessorInterfaceFactory_m
  use JR_m
  use PaymentTransactionInterface_m
  use PaymentTransactionInterfaceRequestFactory_m
  use PaymentType_m
  use PaymentTypeUtil_m
  use LogUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentProcessorInterfaceFactoryInterface_m
  use PaymentProcessorInterface_m
  use OrderHistory_m
  implicit none

  type, extends(JObject) :: PaymentProcessorInterfaceFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => PaymentProcessorInterfaceFactory_jm_getInstance_1
  end type

  class(PaymentProcessorInterfaceFactory), pointer, save :: PaymentProcessorInterfaceFactory_jcell_instance => null()
  logical, save :: PaymentProcessorInterfaceFactory_jset_instance = .false.

contains

  function PaymentProcessorInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessorInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessorInterfaceFactory)
      jresult => object
    end select
  end function

  function PaymentProcessorInterfaceFactory_jstatic_instance() result(jresult)
    class(PaymentProcessorInterfaceFactory), pointer :: jresult
    if (.not. PaymentProcessorInterfaceFactory_jset_instance) then
      PaymentProcessorInterfaceFactory_jset_instance = .true.
      PaymentProcessorInterfaceFactory_jcell_instance => PaymentProcessorInterfaceFactory_jnew_0()
    end if
    jresult => PaymentProcessorInterfaceFactory_jcell_instance
  end function

  subroutine PaymentProcessorInterfaceFactory_jsetstatic_instance(jvalue)
    class(PaymentProcessorInterfaceFactory), target, optional :: jvalue
    PaymentProcessorInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      PaymentProcessorInterfaceFactory_jcell_instance => jvalue
    else
      PaymentProcessorInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PaymentProcessorInterfaceFactory_jnew_0() result(this)
    class(PaymentProcessorInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessorInterfaceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentProcessorInterfaceFactory_jm_getInstance_0() result(jresult)
    class(PaymentProcessorInterfaceFactory), pointer :: jresult
        jresult => PaymentProcessorInterfaceFactory_jstatic_instance()
        return
  end function

  recursive function PaymentProcessorInterfaceFactory_jm_getInstance_1(this, j_transformInfoInterface) result(jresult)
    class(PaymentProcessorInterfaceFactory), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentProcessorInterface), pointer :: jresult
    class(PaymentTransactionInterface), pointer :: j_paymentTransactionInterface
    character(len=:), allocatable :: j_gatewayName
    class(PaymentType), pointer :: j_paymentType
    class(PaymentProcessorInterfaceFactoryInterface), pointer :: j_paymentProcessorInterfaceFactoryInterface
    class(CommonStrings), pointer :: j_commonStrings
    class(PaymentTransactionInterfaceRequestFactory), pointer :: jtemp1
    class(OrderHistory), pointer :: jtemp2
    class(StringValidationUtil), pointer :: jtemp3
    class(PaymentTypeUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => PaymentTransactionInterfaceRequestFactory_jm_getInstance_0()
            j_paymentTransactionInterface => jtemp1%jm_getInstance_1(j_transformInfoInterface)
            jtemp2 => j_paymentTransactionInterface%jm_getOrderHistory_0()
            j_gatewayName = jtemp2%jm_getPaymentMethod_0()
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp3%jm_isEmpty_1(j_gatewayName))) then
                jtemp4 => PaymentTypeUtil_jm_getInstance_0()
                j_paymentType => jtemp4%jm_get_1(j_gatewayName)
                j_paymentProcessorInterfaceFactoryInterface => j_paymentType%jm_getPaymentProcessorInterfaceFactoryInterface_0()
                jresult => PaymentProcessorInterface_jcast(j_paymentProcessorInterfaceFactoryInterface%jm_getInstance_2(j_transformInfoInterface, j_paymentTransactionInterface))
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module PaymentProcessorInterfaceFactory_m

