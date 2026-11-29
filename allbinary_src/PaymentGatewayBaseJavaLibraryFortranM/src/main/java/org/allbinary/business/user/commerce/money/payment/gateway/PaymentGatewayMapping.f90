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
module PaymentGatewayMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use TableMappingInterface_m
  use PaymentGatewayInterface_m
  implicit none

  type, extends(TableMappingInterface) :: PaymentGatewayMapping
    class(PaymentGatewayInterface), pointer :: f_paymentGatewayInterface => null()
  contains
    procedure :: jm_toHashMap_0 => PaymentGatewayMapping_jm_toHashMap_0
    procedure :: jm_toVector_0 => PaymentGatewayMapping_jm_toVector_0
    procedure :: jm_getKey_0 => PaymentGatewayMapping_jm_getKey_0
  end type


contains

  function PaymentGatewayMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayMapping)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayMapping_jnew_1(j_paymentGatewayInterface) result(this)
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(PaymentGatewayMapping), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayMapping'
    
        this%f_paymentGatewayInterface => j_paymentGatewayInterface
  end function

  recursive function PaymentGatewayMapping_jm_toHashMap_0(this) result(jresult)
    class(PaymentGatewayMapping), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_toHashMap_1(.false.)
        return
  end function

  recursive function PaymentGatewayMapping_jm_toVector_0(this) result(jresult)
    class(PaymentGatewayMapping), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_toVector_1(.false.)
        return
  end function

  recursive function PaymentGatewayMapping_jm_getKey_0(this) result(jresult)
    class(PaymentGatewayMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_getKey_0()
        return
  end function
end module PaymentGatewayMapping_m

