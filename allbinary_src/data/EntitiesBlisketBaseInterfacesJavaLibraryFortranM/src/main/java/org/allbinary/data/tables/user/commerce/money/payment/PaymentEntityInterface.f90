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
! package org.allbinary.data.tables.user.commerce.money.payment
module PaymentEntityInterface_m
  use JR_m
  use BasicArrayList_m
  use PaymentInterface_m
  use BasicDataTableInterface_m
  use Integer_m
  implicit none

  type, extends(BasicDataTableInterface) :: PaymentEntityInterface
  contains
    procedure :: jm_getLastId_1 => PaymentEntityInterface_jm_getLastId_1
    procedure :: jm_setDefault_2 => PaymentEntityInterface_jm_setDefault_2
    procedure :: jm_getDefault_1 => PaymentEntityInterface_jm_getDefault_1
    procedure :: jm_get_1 => PaymentEntityInterface_jm_get_1
    procedure :: jm_add_2 => PaymentEntityInterface_jm_add_2
    procedure :: jm_remove_2 => PaymentEntityInterface_jm_remove_2
    procedure :: jm_insert_1 => PaymentEntityInterface_jm_insert_1
  end type


contains

  function PaymentEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentEntityInterface)
      jresult => object
    end select
  end function

  function PaymentEntityInterface_jnew_0() result(this)
    class(PaymentEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentEntityInterface'
  end function

  recursive function PaymentEntityInterface_jm_getLastId_1(this, j_userName) result(jresult)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentEntityInterface.getLastId'
  end function

  recursive subroutine PaymentEntityInterface_jm_setDefault_2(this, j_userName, j_index)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    error stop 'AbstractMethodError: PaymentEntityInterface.setDefault'
  end subroutine

  recursive function PaymentEntityInterface_jm_getDefault_1(this, j_userName) result(jresult)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), pointer :: jresult
    error stop 'AbstractMethodError: PaymentEntityInterface.getDefault'
  end function

  recursive function PaymentEntityInterface_jm_get_1(this, j_userName) result(jresult)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PaymentEntityInterface.get'
  end function

  recursive subroutine PaymentEntityInterface_jm_add_2(this, j_userName, j_paymentInterface)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    class(PaymentInterface), target, optional :: j_paymentInterface
    error stop 'AbstractMethodError: PaymentEntityInterface.add'
  end subroutine

  recursive subroutine PaymentEntityInterface_jm_remove_2(this, j_userName, j_index)
    class(PaymentEntityInterface), target :: this
    character(len=*), intent(in) :: j_userName
    integer(4), value :: j_index
    error stop 'AbstractMethodError: PaymentEntityInterface.remove'
  end subroutine

  recursive subroutine PaymentEntityInterface_jm_insert_1(this, j_values)
    class(PaymentEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: PaymentEntityInterface.insert'
  end subroutine
end module PaymentEntityInterface_m

