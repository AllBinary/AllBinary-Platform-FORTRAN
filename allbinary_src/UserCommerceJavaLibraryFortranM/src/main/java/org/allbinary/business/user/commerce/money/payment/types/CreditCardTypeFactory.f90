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
! package org.allbinary.business.user.commerce.money.payment.types
module CreditCardTypeFactory_m
  use JR_m
  use CreditCardType_m
  implicit none

  type, extends(JObject) :: CreditCardTypeFactory
    class(CreditCardType), pointer :: f_VISA => null()
    class(CreditCardType), pointer :: f_MASTERCARD => null()
    class(CreditCardType), pointer :: f_DISCOVER => null()
    class(CreditCardType), pointer :: f_AMERICANEXPRESS => null()
  end type

  class(CreditCardTypeFactory), pointer, save :: CreditCardTypeFactory_jcell_instance => null()
  logical, save :: CreditCardTypeFactory_jset_instance = .false.

contains

  function CreditCardTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CreditCardTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CreditCardTypeFactory)
      jresult => object
    end select
  end function

  function CreditCardTypeFactory_jstatic_instance() result(jresult)
    class(CreditCardTypeFactory), pointer :: jresult
    if (.not. CreditCardTypeFactory_jset_instance) then
      CreditCardTypeFactory_jset_instance = .true.
      CreditCardTypeFactory_jcell_instance => CreditCardTypeFactory_jnew_0()
    end if
    jresult => CreditCardTypeFactory_jcell_instance
  end function

  subroutine CreditCardTypeFactory_jsetstatic_instance(jvalue)
    class(CreditCardTypeFactory), target, optional :: jvalue
    CreditCardTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      CreditCardTypeFactory_jcell_instance => jvalue
    else
      CreditCardTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function CreditCardTypeFactory_jnew_0() result(this)
    class(CreditCardTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'CreditCardTypeFactory'
    this%f_VISA => CreditCardType_jnew_1('Visa')
    this%f_MASTERCARD => CreditCardType_jnew_1('MasterCard')
    this%f_DISCOVER => CreditCardType_jnew_1('Discover')
    this%f_AMERICANEXPRESS => CreditCardType_jnew_1('AMX')
  end function

  recursive function CreditCardTypeFactory_jm_getInstance_0() result(jresult)
    class(CreditCardTypeFactory), pointer :: jresult
        jresult => CreditCardTypeFactory_jstatic_instance()
        return
  end function
end module CreditCardTypeFactory_m

