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
! package org.allbinary.data.tables.user.commerce.money.payment.gateway
module PaymentGatewayEntityInterface_m
  use JR_m
  use BasicArrayList_m
  use PaymentGatewayInterface_m
  use BasicPaymentType_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: PaymentGatewayEntityInterface
  contains
    procedure :: jm_getPaymentGatewayInterface_2 => PaymentGatewayEntityInterface_jm_getPaymentGatewayInterface_2
    procedure :: jm_findPaymentTypeVectorByStore_1 => PaymentGatewayEntityInterface_jm_findPaymentTypeVectorByStore_1
    procedure :: jm_remove_2 => PaymentGatewayEntityInterface_jm_remove_2
    procedure :: jm_add_1 => PaymentGatewayEntityInterface_jm_add_1
    procedure :: jm_update_1 => PaymentGatewayEntityInterface_jm_update_1
  end type


contains

  function PaymentGatewayEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayEntityInterface)
      jresult => object
    end select
  end function

  function PaymentGatewayEntityInterface_jnew_0() result(this)
    class(PaymentGatewayEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayEntityInterface'
  end function

  recursive function PaymentGatewayEntityInterface_jm_getPaymentGatewayInterface_2(this, j_storeName, j_paymentType) result(jresult)
    class(PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    class(PaymentGatewayInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayEntityInterface.getPaymentGatewayInterface'
  end function

  recursive function PaymentGatewayEntityInterface_jm_findPaymentTypeVectorByStore_1(this, j_storeName) result(jresult)
    class(PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PaymentGatewayEntityInterface.findPaymentTypeVectorByStore'
  end function

  recursive subroutine PaymentGatewayEntityInterface_jm_remove_2(this, j_storeName, j_paymentType)
    class(PaymentGatewayEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicPaymentType), target, optional :: j_paymentType
    error stop 'AbstractMethodError: PaymentGatewayEntityInterface.remove'
  end subroutine

  recursive subroutine PaymentGatewayEntityInterface_jm_add_1(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntityInterface), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    error stop 'AbstractMethodError: PaymentGatewayEntityInterface.add'
  end subroutine

  recursive subroutine PaymentGatewayEntityInterface_jm_update_1(this, j_paymentGatewayInterface)
    class(PaymentGatewayEntityInterface), target :: this
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    error stop 'AbstractMethodError: PaymentGatewayEntityInterface.update'
  end subroutine
end module PaymentGatewayEntityInterface_m

