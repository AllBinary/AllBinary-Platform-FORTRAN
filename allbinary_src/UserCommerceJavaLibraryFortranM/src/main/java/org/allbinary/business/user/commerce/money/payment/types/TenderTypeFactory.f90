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
module TenderTypeFactory_m
  use JR_m
  use TenderType_m
  implicit none

  type, extends(JObject) :: TenderTypeFactory
    class(TenderType), pointer :: f_CREDITCARD => null()
    class(TenderType), pointer :: f_CHECK => null()
    class(TenderType), pointer :: f_ACH => null()
  end type

  class(TenderTypeFactory), pointer, save :: TenderTypeFactory_jcell_instance => null()
  logical, save :: TenderTypeFactory_jset_instance = .false.

contains

  function TenderTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TenderTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TenderTypeFactory)
      jresult => object
    end select
  end function

  function TenderTypeFactory_jstatic_instance() result(jresult)
    class(TenderTypeFactory), pointer :: jresult
    if (.not. TenderTypeFactory_jset_instance) then
      TenderTypeFactory_jset_instance = .true.
      TenderTypeFactory_jcell_instance => TenderTypeFactory_jnew_0()
    end if
    jresult => TenderTypeFactory_jcell_instance
  end function

  subroutine TenderTypeFactory_jsetstatic_instance(jvalue)
    class(TenderTypeFactory), target, optional :: jvalue
    TenderTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      TenderTypeFactory_jcell_instance => jvalue
    else
      TenderTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function TenderTypeFactory_jnew_0() result(this)
    class(TenderTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'TenderTypeFactory'
    this%f_CREDITCARD => TenderType_jnew_1('Credit Card')
    this%f_CHECK => TenderType_jnew_1('Check')
    this%f_ACH => TenderType_jnew_1('Ach')
  end function

  recursive function TenderTypeFactory_jm_getInstance_0() result(jresult)
    class(TenderTypeFactory), pointer :: jresult
        jresult => TenderTypeFactory_jstatic_instance()
        return
  end function
end module TenderTypeFactory_m

