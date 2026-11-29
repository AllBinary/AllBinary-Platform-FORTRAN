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
module PaymentGatewayEncryptedMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use TableMappingInterface_m
  use PaymentGatewayInterface_m
  implicit none

  type, extends(TableMappingInterface) :: PaymentGatewayEncryptedMapping
    class(PaymentGatewayInterface), pointer :: f_paymentGatewayInterface => null()
  contains
    procedure :: jm_toHashMap_0 => PaymentGatewayEncryptedMapping_jm_toHashMap_0
    procedure :: jm_toVector_0 => PaymentGatewayEncryptedMapping_jm_toVector_0
    procedure :: jm_getKey_0 => PaymentGatewayEncryptedMapping_jm_getKey_0
  end type


contains

  function PaymentGatewayEncryptedMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayEncryptedMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayEncryptedMapping)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayEncryptedMapping_jnew_1(j_paymentGatewayInterface) result(this)
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(PaymentGatewayEncryptedMapping), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayEncryptedMapping'
    
        this%f_paymentGatewayInterface => j_paymentGatewayInterface
  end function

  recursive function PaymentGatewayEncryptedMapping_jm_toHashMap_0(this) result(jresult)
    class(PaymentGatewayEncryptedMapping), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_toHashMap_1(.true.)
        return
  end function

  recursive function PaymentGatewayEncryptedMapping_jm_toVector_0(this) result(jresult)
    class(PaymentGatewayEncryptedMapping), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_toVector_1(.true.)
        return
  end function

  recursive function PaymentGatewayEncryptedMapping_jm_getKey_0(this) result(jresult)
    class(PaymentGatewayEncryptedMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_paymentGatewayInterface%jm_getKey_0()
        return
  end function
end module PaymentGatewayEncryptedMapping_m

