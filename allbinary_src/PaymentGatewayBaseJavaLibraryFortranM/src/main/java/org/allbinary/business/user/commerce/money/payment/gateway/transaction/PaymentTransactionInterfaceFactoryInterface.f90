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
module PaymentTransactionInterfaceFactoryInterface_m
  use JR_m
  use OrderHistory_m
  use TenderType_m
  use PaymentTransactionInterface_m
  implicit none

  type, extends(JObject) :: PaymentTransactionInterfaceFactoryInterface
  contains
    procedure :: jm_getInstance_1 => PaymentTransactionInterfaceFactoryInterface_jm_getInstance_1
    procedure :: jm_getSaleTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getSale_fe146800
    procedure :: jm_getCreditTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getCred_55634cce
    procedure :: jm_getAuthorizationTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getAuth_1abb9300
    procedure :: jm_getCaptureDelayedTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getCapt_b0906e6b
    procedure :: jm_getVoidTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getVoid_569c1bd3
    procedure :: jm_getInquiryTransaction_1 => PaymentTransactionInterfaceFactoryInterface_jm_getInqu_78375b32
  end type


contains

  function PaymentTransactionInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function PaymentTransactionInterfaceFactoryInterface_jnew_0() result(this)
    class(PaymentTransactionInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionInterfaceFactoryInterface'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getInstance_1(this, j_orderHistory) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(OrderHistory), target, optional :: j_orderHistory
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getInstance'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getSale_fe146800(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getSaleTransaction'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getCred_55634cce(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getCreditTransaction'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getAuth_1abb9300(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getAuthorizationTransaction'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getCapt_b0906e6b(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getCaptureDelayedTransaction'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getVoid_569c1bd3(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getVoidTransaction'
  end function

  recursive function PaymentTransactionInterfaceFactoryInterface_jm_getInqu_78375b32(this, j_tenderType) result(jresult)
    class(PaymentTransactionInterfaceFactoryInterface), target :: this
    class(TenderType), target, optional :: j_tenderType
    class(PaymentTransactionInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentTransactionInterfaceFactoryInterface.getInquiryTransaction'
  end function
end module PaymentTransactionInterfaceFactoryInterface_m

