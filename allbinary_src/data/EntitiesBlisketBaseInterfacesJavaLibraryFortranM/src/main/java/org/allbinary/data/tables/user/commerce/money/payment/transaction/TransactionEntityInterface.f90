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
! package org.allbinary.data.tables.user.commerce.money.payment.transaction
module TransactionEntityInterface_m
  use JR_m
  use PaymentTransactionInterface_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: TransactionEntityInterface
  contains
    procedure :: jm_remove_2 => TransactionEntityInterface_jm_remove_2
    procedure :: jm_add_3 => TransactionEntityInterface_jm_add_3
  end type


contains

  function TransactionEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionEntityInterface)
      jresult => object
    end select
  end function

  function TransactionEntityInterface_jnew_0() result(this)
    class(TransactionEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransactionEntityInterface'
  end function

  recursive subroutine TransactionEntityInterface_jm_remove_2(this, j_userName, j_orderNumber)
    class(TransactionEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    error stop 'AbstractMethodError: TransactionEntityInterface.remove'
  end subroutine

  recursive subroutine TransactionEntityInterface_jm_add_3(this, j_userName, j_orderNumber, j_paymentTransactionInterface)
    class(TransactionEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(PaymentTransactionInterface), target, optional :: j_paymentTransactionInterface
    error stop 'AbstractMethodError: TransactionEntityInterface.add'
  end subroutine
end module TransactionEntityInterface_m

