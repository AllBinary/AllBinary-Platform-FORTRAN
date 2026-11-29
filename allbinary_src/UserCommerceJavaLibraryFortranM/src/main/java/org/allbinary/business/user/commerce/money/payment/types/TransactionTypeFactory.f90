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
module TransactionTypeFactory_m
  use JR_m
  use TransactionType_m
  implicit none

  type, extends(JObject) :: TransactionTypeFactory
    class(TransactionType), pointer :: f_SALE => null()
    class(TransactionType), pointer :: f_CREDIT => null()
    class(TransactionType), pointer :: f_AUTHORIZATION => null()
    class(TransactionType), pointer :: f_DELAYEDCAPTURE => null()
    class(TransactionType), pointer :: f_VOID => null()
    class(TransactionType), pointer :: f_INQUIRY => null()
  end type

  class(TransactionTypeFactory), pointer, save :: TransactionTypeFactory_jcell_instance => null()
  logical, save :: TransactionTypeFactory_jset_instance = .false.

contains

  function TransactionTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransactionTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransactionTypeFactory)
      jresult => object
    end select
  end function

  function TransactionTypeFactory_jstatic_instance() result(jresult)
    class(TransactionTypeFactory), pointer :: jresult
    if (.not. TransactionTypeFactory_jset_instance) then
      TransactionTypeFactory_jset_instance = .true.
      TransactionTypeFactory_jcell_instance => TransactionTypeFactory_jnew_0()
    end if
    jresult => TransactionTypeFactory_jcell_instance
  end function

  subroutine TransactionTypeFactory_jsetstatic_instance(jvalue)
    class(TransactionTypeFactory), target, optional :: jvalue
    TransactionTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransactionTypeFactory_jcell_instance => jvalue
    else
      TransactionTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function TransactionTypeFactory_jnew_0() result(this)
    class(TransactionTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransactionTypeFactory'
    this%f_SALE => TransactionType_jnew_1('Sale')
    this%f_CREDIT => TransactionType_jnew_1('Credit')
    this%f_AUTHORIZATION => TransactionType_jnew_1('Authorization')
    this%f_DELAYEDCAPTURE => TransactionType_jnew_1('Delayed Capture')
    this%f_VOID => TransactionType_jnew_1('Void')
    this%f_INQUIRY => TransactionType_jnew_1('Inquiry')
  end function

  recursive function TransactionTypeFactory_jm_getInstance_0() result(jresult)
    class(TransactionTypeFactory), pointer :: jresult
        jresult => TransactionTypeFactory_jstatic_instance()
        return
  end function
end module TransactionTypeFactory_m

