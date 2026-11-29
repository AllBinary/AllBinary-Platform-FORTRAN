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
module PaymentEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentEntity_m
  implicit none

  type, extends(JObject) :: PaymentEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getPaymentEntityInstance_0 => PaymentEntityFactory_jm_getPaymentEntityInstance_0
  end type

  class(PaymentEntityFactory), pointer, save :: PaymentEntityFactory_jcell_instance => null()
  logical, save :: PaymentEntityFactory_jset_instance = .false.

contains

  function PaymentEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentEntityFactory)
      jresult => object
    end select
  end function

  function PaymentEntityFactory_jstatic_instance() result(jresult)
    class(PaymentEntityFactory), pointer :: jresult
    if (.not. PaymentEntityFactory_jset_instance) then
      PaymentEntityFactory_jset_instance = .true.
      PaymentEntityFactory_jcell_instance => PaymentEntityFactory_jnew_0()
    end if
    jresult => PaymentEntityFactory_jcell_instance
  end function

  subroutine PaymentEntityFactory_jsetstatic_instance(jvalue)
    class(PaymentEntityFactory), target, optional :: jvalue
    PaymentEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      PaymentEntityFactory_jcell_instance => jvalue
    else
      PaymentEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PaymentEntityFactory_jnew_0() result(this)
    class(PaymentEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentEntityFactory_jm_getInstance_0() result(jresult)
    class(PaymentEntityFactory), pointer :: jresult
        jresult => PaymentEntityFactory_jstatic_instance()
        return
  end function

  recursive function PaymentEntityFactory_jm_getPaymentEntityInstance_0(this) result(jresult)
    class(PaymentEntityFactory), target :: this
    class(PaymentEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => PaymentEntity_jnew_0()
            return
  end function
end module PaymentEntityFactory_m

