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
module PaymentTransactionKeys_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentTransactionKeys
    character(len=:), allocatable :: f_key
  contains
    procedure :: jm_toString_0 => PaymentTransactionKeys_jm_toString_0
  end type


contains

  function PaymentTransactionKeys_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionKeys), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionKeys)
      jresult => object
    end select
  end function

  recursive function PaymentTransactionKeys_jnew_1(j_value) result(this)
    character(len=*), intent(in) :: j_value
    class(PaymentTransactionKeys), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionKeys'
    this%f_key = ''
    
        this%f_key = j_value
  end function

  recursive function PaymentTransactionKeys_jm_toString_0(this) result(jresult)
    class(PaymentTransactionKeys), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_key
        return
  end function
end module PaymentTransactionKeys_m

