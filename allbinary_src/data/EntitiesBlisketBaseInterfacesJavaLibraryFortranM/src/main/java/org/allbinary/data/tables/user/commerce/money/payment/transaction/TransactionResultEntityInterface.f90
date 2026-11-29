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
module TransactionResultEntityInterface_m
  use JR_m
  use TransactionResultInterface_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: TransactionResultEntityInterface
  contains
    procedure :: jm_getTransactionResultInterface_1 => TransactionResultEntityInterface_jm_getTransactionResu_48cb52ae
    procedure :: jm_remove_2 => TransactionResultEntityInterface_jm_remove_2
    procedure :: jm_add_3 => TransactionResultEntityInterface_jm_add_3
  end type


contains

  function TransactionResultEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionResultEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionResultEntityInterface)
      jresult => object
    end select
  end function

  function TransactionResultEntityInterface_jnew_0() result(this)
    class(TransactionResultEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransactionResultEntityInterface'
  end function

  recursive function TransactionResultEntityInterface_jm_getTransactionResu_48cb52ae(this, j_orderNumber) result(jresult)
    class(TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransactionResultEntityInterface.getTransactionResultInterface'
  end function

  recursive subroutine TransactionResultEntityInterface_jm_remove_2(this, j_userName, j_orderNumber)
    class(TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    error stop 'AbstractMethodError: TransactionResultEntityInterface.remove'
  end subroutine

  recursive subroutine TransactionResultEntityInterface_jm_add_3(this, j_userName, j_orderNumber, j_resultInterface)
    class(TransactionResultEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_orderNumber
    class(TransactionResultInterface), target, optional :: j_resultInterface
    error stop 'AbstractMethodError: TransactionResultEntityInterface.add'
  end subroutine
end module TransactionResultEntityInterface_m

