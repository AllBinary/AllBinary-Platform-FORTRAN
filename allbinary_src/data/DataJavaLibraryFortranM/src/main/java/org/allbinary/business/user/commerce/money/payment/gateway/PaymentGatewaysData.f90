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
! package org.allbinary.business.user.commerce.money.payment.gateway
module PaymentGatewaysData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentGatewaysData
  end type

  character(len=:), allocatable, save :: PaymentGatewaysData_jcell_NAME
  logical, save :: PaymentGatewaysData_jset_NAME = .false.

contains

  function PaymentGatewaysData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewaysData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewaysData)
      jresult => object
    end select
  end function

  function PaymentGatewaysData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewaysData_jset_NAME) then
      PaymentGatewaysData_jset_NAME = .true.
      PaymentGatewaysData_jcell_NAME = 'PAYMENTGATEWAYS_NAME'
    end if
    jresult = PaymentGatewaysData_jcell_NAME
  end function

  subroutine PaymentGatewaysData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewaysData_jset_NAME = .true.
    PaymentGatewaysData_jcell_NAME = jvalue
  end subroutine

  recursive function PaymentGatewaysData_jnew_0() result(this)
    class(PaymentGatewaysData), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewaysData'
        continue
  end function
end module PaymentGatewaysData_m

