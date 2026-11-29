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
! package org.allbinary.business.user.commerce.money.payment
module PaymentException_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentException
  end type


contains

  function PaymentException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentException)
      jresult => object
    end select
  end function

  recursive function PaymentException_jnew_1(j_error) result(this)
    character(len=*), intent(in) :: j_error
    class(PaymentException), pointer :: this
    allocate(this)
    this%jclass = 'PaymentException'
        continue ! super()
  end function
end module PaymentException_m

function PaymentException_jnew_1_jext(p1) result(this)
  use PaymentException_m, only: JObject, PaymentException_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => PaymentException_jnew_1(p1)
end function

