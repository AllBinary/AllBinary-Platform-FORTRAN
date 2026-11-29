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
module PaymentProcessorInterfaceFactoryInterface_m
  use JR_m
  use PaymentTransactionInterface_m
  use TransformInfoInterface_m
  use PaymentProcessorInterface_m
  implicit none

  type, extends(JObject) :: PaymentProcessorInterfaceFactoryInterface
  contains
    procedure :: jm_getInstance_2 => PaymentProcessorInterfaceFactoryInterface_jm_getInstance_2
  end type


contains

  function PaymentProcessorInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessorInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessorInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function PaymentProcessorInterfaceFactoryInterface_jnew_0() result(this)
    class(PaymentProcessorInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessorInterfaceFactoryInterface'
  end function

  recursive function PaymentProcessorInterfaceFactoryInterface_jm_getInstance_2(this, j_transformInfoInterface, j_paymentTransactionInterface) result(jresult)
    class(PaymentProcessorInterfaceFactoryInterface), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentTransactionInterface), target, optional :: j_paymentTransactionInterface
    class(PaymentProcessorInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentProcessorInterfaceFactoryInterface.getInstance'
  end function
end module PaymentProcessorInterfaceFactoryInterface_m

