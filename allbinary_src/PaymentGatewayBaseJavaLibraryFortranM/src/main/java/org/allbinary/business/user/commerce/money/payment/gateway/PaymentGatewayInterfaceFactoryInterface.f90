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
module PaymentGatewayInterfaceFactoryInterface_m
  use JR_m
  use HashMap_m
  use PaymentGatewayInterface_m
  implicit none

  type, extends(JObject) :: PaymentGatewayInterfaceFactoryInterface
  contains
    procedure :: jm_getInstance_1 => PaymentGatewayInterfaceFactoryInterface_jm_getInstance_1
  end type


contains

  function PaymentGatewayInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function PaymentGatewayInterfaceFactoryInterface_jnew_0() result(this)
    class(PaymentGatewayInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayInterfaceFactoryInterface'
  end function

  recursive function PaymentGatewayInterfaceFactoryInterface_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(PaymentGatewayInterfaceFactoryInterface), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PaymentGatewayInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayInterfaceFactoryInterface.getInstance'
  end function
end module PaymentGatewayInterfaceFactoryInterface_m

