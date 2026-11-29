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
! package org.allbinary.business.user.commerce.money.payment.transaction
module PaymentTransactionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentTransactionData
  end type

  character(len=:), allocatable, save :: PaymentTransactionData_jcell_NAME
  logical, save :: PaymentTransactionData_jset_NAME = .false.

contains

  function PaymentTransactionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionData)
      jresult => object
    end select
  end function

  function PaymentTransactionData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentTransactionData_jset_NAME) then
      PaymentTransactionData_jset_NAME = .true.
      PaymentTransactionData_jcell_NAME = 'PAYMENTTRANSACTION_NAME'
    end if
    jresult = PaymentTransactionData_jcell_NAME
  end function

  subroutine PaymentTransactionData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentTransactionData_jset_NAME = .true.
    PaymentTransactionData_jcell_NAME = jvalue
  end subroutine

  recursive function PaymentTransactionData_jnew_0() result(this)
    class(PaymentTransactionData), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionData'
        continue
  end function
end module PaymentTransactionData_m

