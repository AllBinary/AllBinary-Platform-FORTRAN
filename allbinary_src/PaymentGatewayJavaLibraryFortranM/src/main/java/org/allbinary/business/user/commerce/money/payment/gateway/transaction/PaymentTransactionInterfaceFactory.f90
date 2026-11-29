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
! package org.allbinary.business.user.commerce.money.payment.gateway.transaction
module PaymentTransactionInterfaceFactory_m
  use JR_m
  use OrderHistory_m
  use PaymentType_m
  use PaymentTypeUtil_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentTransactionInterfaceFactoryInterface_m
  use PaymentTransactionInterface_m
  implicit none

  type, extends(JObject) :: PaymentTransactionInterfaceFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => PaymentTransactionInterfaceFactory_jm_getInstance_1
  end type

  class(PaymentTransactionInterfaceFactory), pointer, save :: PaymentTransactionInterfaceFactory_jcell_instance => null()
  logical, save :: PaymentTransactionInterfaceFactory_jset_instance = .false.

contains

  function PaymentTransactionInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionInterfaceFactory)
      jresult => object
    end select
  end function

  function PaymentTransactionInterfaceFactory_jstatic_instance() result(jresult)
    class(PaymentTransactionInterfaceFactory), pointer :: jresult
    if (.not. PaymentTransactionInterfaceFactory_jset_instance) then
      PaymentTransactionInterfaceFactory_jset_instance = .true.
      PaymentTransactionInterfaceFactory_jcell_instance => PaymentTransactionInterfaceFactory_jnew_0()
    end if
    jresult => PaymentTransactionInterfaceFactory_jcell_instance
  end function

  subroutine PaymentTransactionInterfaceFactory_jsetstatic_instance(jvalue)
    class(PaymentTransactionInterfaceFactory), target, optional :: jvalue
    PaymentTransactionInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      PaymentTransactionInterfaceFactory_jcell_instance => jvalue
    else
      PaymentTransactionInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PaymentTransactionInterfaceFactory_jnew_0() result(this)
    class(PaymentTransactionInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionInterfaceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentTransactionInterfaceFactory_jm_getInstance_0() result(jresult)
    class(PaymentTransactionInterfaceFactory), pointer :: jresult
        jresult => PaymentTransactionInterfaceFactory_jstatic_instance()
        return
  end function

  recursive function PaymentTransactionInterfaceFactory_jm_getInstance_1(this, j_orderReview) result(jresult)
    class(PaymentTransactionInterfaceFactory), target :: this
    class(OrderHistory), target, optional :: j_orderReview
    class(PaymentTransactionInterface), pointer :: jresult
    character(len=:), allocatable :: j_gatewayName
    class(PaymentType), pointer :: j_paymentType
    class(PaymentTransactionInterfaceFactoryInterface), pointer :: j_paymentTransactionInterfaceFactoryInterface
    class(PaymentTransactionInterface), pointer :: j_paymentTransactionInterface
    class(CommonStrings), pointer :: j_commonStrings
    class(PaymentTypeUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_gatewayName = j_orderReview%jm_getPaymentMethod_0()
            if (.true.) then
                jtemp1 => PaymentTypeUtil_jm_getInstance_0()
                j_paymentType => jtemp1%jm_get_1(j_gatewayName)
                j_paymentTransactionInterfaceFactoryInterface => j_paymentType%jm_getPaymentTransactionInterfaceFactoryInterface_0()
                j_paymentTransactionInterface => j_paymentTransactionInterfaceFactoryInterface%jm_getInstance_1(j_orderReview)
                jresult => j_paymentTransactionInterface
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module PaymentTransactionInterfaceFactory_m

