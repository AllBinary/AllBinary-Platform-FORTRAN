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
module CreditCardType_m
  use JR_m
  implicit none

  type, extends(JObject) :: CreditCardType
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_toString_0 => CreditCardType_jm_toString_0
  end type

  integer(4), save :: CreditCardType_jcell_MAXLEN
  logical, save :: CreditCardType_jset_MAXLEN = .false.

contains

  function CreditCardType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CreditCardType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CreditCardType)
      jresult => object
    end select
  end function

  function CreditCardType_jstatic_MAXLEN() result(jresult)
    integer(4) :: jresult
    if (.not. CreditCardType_jset_MAXLEN) then
      CreditCardType_jset_MAXLEN = .true.
      CreditCardType_jcell_MAXLEN = 19
    end if
    jresult = CreditCardType_jcell_MAXLEN
  end function

  subroutine CreditCardType_jsetstatic_MAXLEN(jvalue)
    integer(4), value :: jvalue
    CreditCardType_jset_MAXLEN = .true.
    CreditCardType_jcell_MAXLEN = jvalue
  end subroutine

  recursive function CreditCardType_jnew_1(j_cardType) result(this)
    character(len=*), intent(in) :: j_cardType
    class(CreditCardType), pointer :: this
    allocate(this)
    this%jclass = 'CreditCardType'
    this%f_name = ''
    
        this%f_name = j_cardType
  end function

  recursive function CreditCardType_jm_toString_0(this) result(jresult)
    class(CreditCardType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module CreditCardType_m

