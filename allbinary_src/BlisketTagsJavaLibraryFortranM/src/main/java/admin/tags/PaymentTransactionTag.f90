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
! package admin.tags
module PaymentTransactionTag_m
  use JR_m
  use PaymentTransactionHelperFactory_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: PaymentTransactionTag
  end type


contains

  function PaymentTransactionTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionTag)
      jresult => object
    end select
  end function

  recursive function PaymentTransactionTag_jnew_0() result(this)
    class(PaymentTransactionTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentTransactionTag'
        call this%jm_setTagHelperFactory_1(PaymentTransactionHelperFactory_jas_TagHelperFactoryIn_1ef4ea5c(PaymentTransactionHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(PaymentTransactionHelperFactory_jas_TagHelperFactoryIn_1ef4ea5c(PaymentTransactionHelperFactory_jnew_0()))
  end function
end module PaymentTransactionTag_m

function PaymentTransactionTag_jnew_0_jext() result(this)
  use PaymentTransactionTag_m, only: JObject, PaymentTransactionTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentTransactionTag_jnew_0()
end function

