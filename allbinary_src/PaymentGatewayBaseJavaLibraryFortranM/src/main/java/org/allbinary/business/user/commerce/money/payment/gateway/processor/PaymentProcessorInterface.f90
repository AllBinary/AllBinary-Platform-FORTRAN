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
! package org.allbinary.business.user.commerce.money.payment.gateway.processor
module PaymentProcessorInterface_m
  use JR_m
  use PaymentException_m
  use DomNodeInterface_m
  implicit none

  type, extends(DomNodeInterface) :: PaymentProcessorInterface
  contains
    procedure :: jm_process_0 => PaymentProcessorInterface_jm_process_0
  end type


contains

  function PaymentProcessorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessorInterface)
      jresult => object
    end select
  end function

  function PaymentProcessorInterface_jnew_0() result(this)
    class(PaymentProcessorInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessorInterface'
  end function

  recursive subroutine PaymentProcessorInterface_jm_process_0(this)
    class(PaymentProcessorInterface), target :: this
    error stop 'AbstractMethodError: PaymentProcessorInterface.process'
  end subroutine
end module PaymentProcessorInterface_m

