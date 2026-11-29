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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway
module PaymentGatewayDomNodeFactoryInterface_m
  use JR_m
  use PaymentGatewayInterface_m
  use DomNodeInterface_m
  implicit none

  type, extends(JObject) :: PaymentGatewayDomNodeFactoryInterface
  contains
    procedure :: jm_getInstance_1 => PaymentGatewayDomNodeFactoryInterface_jm_getInstance_1
  end type


contains

  function PaymentGatewayDomNodeFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayDomNodeFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayDomNodeFactoryInterface)
      jresult => object
    end select
  end function

  function PaymentGatewayDomNodeFactoryInterface_jnew_0() result(this)
    class(PaymentGatewayDomNodeFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayDomNodeFactoryInterface'
  end function

  recursive function PaymentGatewayDomNodeFactoryInterface_jm_getInstance_1(this, j_paymentGatewayInterface) result(jresult)
    class(PaymentGatewayDomNodeFactoryInterface), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(DomNodeInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayDomNodeFactoryInterface.getInstance'
  end function
end module PaymentGatewayDomNodeFactoryInterface_m

