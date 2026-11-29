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
module PaymentInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentInterface
  contains
    procedure :: jm_setName_1 => PaymentInterface_jm_setName_1
    procedure :: jm_setType_1 => PaymentInterface_jm_setType_1
    procedure :: jm_setExpiration_1 => PaymentInterface_jm_setExpiration_1
    procedure :: jm_setNumber_1 => PaymentInterface_jm_setNumber_1
    procedure :: jm_getId_0 => PaymentInterface_jm_getId_0
    procedure :: jm_getName_0 => PaymentInterface_jm_getName_0
    procedure :: jm_getType_0 => PaymentInterface_jm_getType_0
    procedure :: jm_getExpiration_0 => PaymentInterface_jm_getExpiration_0
    procedure :: jm_getEncryption_0 => PaymentInterface_jm_getEncryption_0
    procedure :: jm_getNumber_0 => PaymentInterface_jm_getNumber_0
    procedure :: jm_getLastFour_0 => PaymentInterface_jm_getLastFour_0
    procedure :: jm_isDefault_0 => PaymentInterface_jm_isDefault_0
  end type


contains

  function PaymentInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentInterface)
      jresult => object
    end select
  end function

  function PaymentInterface_jnew_0() result(this)
    class(PaymentInterface), pointer :: this
    allocate(this)
    this%jclass = 'PaymentInterface'
  end function

  recursive subroutine PaymentInterface_jm_setName_1(this, j_value)
    class(PaymentInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentInterface.setName'
  end subroutine

  recursive subroutine PaymentInterface_jm_setType_1(this, j_value)
    class(PaymentInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentInterface.setType'
  end subroutine

  recursive subroutine PaymentInterface_jm_setExpiration_1(this, j_value)
    class(PaymentInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentInterface.setExpiration'
  end subroutine

  recursive subroutine PaymentInterface_jm_setNumber_1(this, j_value)
    class(PaymentInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PaymentInterface.setNumber'
  end subroutine

  recursive function PaymentInterface_jm_getId_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getId'
  end function

  recursive function PaymentInterface_jm_getName_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getName'
  end function

  recursive function PaymentInterface_jm_getType_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getType'
  end function

  recursive function PaymentInterface_jm_getExpiration_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getExpiration'
  end function

  recursive function PaymentInterface_jm_getEncryption_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getEncryption'
  end function

  recursive function PaymentInterface_jm_getNumber_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getNumber'
  end function

  recursive function PaymentInterface_jm_getLastFour_0(this) result(jresult)
    class(PaymentInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PaymentInterface.getLastFour'
  end function

  recursive function PaymentInterface_jm_isDefault_0(this) result(jresult)
    class(PaymentInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: PaymentInterface.isDefault'
  end function
end module PaymentInterface_m

