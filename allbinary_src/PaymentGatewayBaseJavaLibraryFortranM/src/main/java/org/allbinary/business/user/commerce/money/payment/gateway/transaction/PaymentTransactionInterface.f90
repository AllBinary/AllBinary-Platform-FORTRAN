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
module PaymentTransactionInterface_m
  use JR_m
  use OrderHistory_m
  use TableMappingInterface_m
  use DomNodeInterface_m
  implicit none

  type, extends(TableMappingInterface) :: PaymentTransactionInterface
  contains
    procedure :: jm_getOrderHistory_0 => PaymentTransactionInterface_jm_getOrderHistory_0
  end type


contains

  function PaymentTransactionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionInterface)
      jresult => object
    end select
  end function

  function PaymentTransactionInterface_jnew_0() result(this)
    class(PaymentTransactionInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionInterface'
  end function

  recursive function PaymentTransactionInterface_jm_getOrderHistory_0(this) result(jresult)
    class(PaymentTransactionInterface), target :: this
    class(OrderHistory), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterface.getOrderHistory'
  end function
end module PaymentTransactionInterface_m

