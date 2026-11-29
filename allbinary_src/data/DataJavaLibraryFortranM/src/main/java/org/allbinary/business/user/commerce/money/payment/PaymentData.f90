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
module PaymentData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentData
  end type

  integer(4), save :: PaymentData_jcell_MIN
  logical, save :: PaymentData_jset_MIN = .false.
  integer(4), save :: PaymentData_jcell_MAX
  logical, save :: PaymentData_jset_MAX = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_ADDNEW
  logical, save :: PaymentData_jset_ADDNEW = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_VIEW
  logical, save :: PaymentData_jset_VIEW = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_SELECT
  logical, save :: PaymentData_jset_SELECT = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_CHANGE
  logical, save :: PaymentData_jset_CHANGE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_PAYMENT
  logical, save :: PaymentData_jset_PAYMENT = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_METHOD
  logical, save :: PaymentData_jset_METHOD = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_ID
  logical, save :: PaymentData_jset_ID = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_NUMBER
  logical, save :: PaymentData_jset_NUMBER = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_NAME
  logical, save :: PaymentData_jset_NAME = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_TYPE
  logical, save :: PaymentData_jset_TYPE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_EXPIRATION
  logical, save :: PaymentData_jset_EXPIRATION = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_TENDERTYPE
  logical, save :: PaymentData_jset_TENDERTYPE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_TRANSACTIONTYPE
  logical, save :: PaymentData_jset_TRANSACTIONTYPE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_ABA
  logical, save :: PaymentData_jset_ABA = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_ACCOUNT
  logical, save :: PaymentData_jset_ACCOUNT = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_ACCOUNTTYPE
  logical, save :: PaymentData_jset_ACCOUNTTYPE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_AUTHORIZATIONCODE
  logical, save :: PaymentData_jset_AUTHORIZATIONCODE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_CHECKNUMBER
  logical, save :: PaymentData_jset_CHECKNUMBER = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_CHECKTYPE
  logical, save :: PaymentData_jset_CHECKTYPE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_DRIVERSLICENSE
  logical, save :: PaymentData_jset_DRIVERSLICENSE = .false.
  character(len=:), allocatable, save :: PaymentData_jcell_MAGNETICINKCHECKREADER
  logical, save :: PaymentData_jset_MAGNETICINKCHECKREADER = .false.

contains

  function PaymentData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentData)
      jresult => object
    end select
  end function

  function PaymentData_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. PaymentData_jset_MIN) then
      PaymentData_jset_MIN = .true.
      PaymentData_jcell_MIN = 4
    end if
    jresult = PaymentData_jcell_MIN
  end function

  subroutine PaymentData_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    PaymentData_jset_MIN = .true.
    PaymentData_jcell_MIN = jvalue
  end subroutine

  function PaymentData_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. PaymentData_jset_MAX) then
      PaymentData_jset_MAX = .true.
      PaymentData_jcell_MAX = 19
    end if
    jresult = PaymentData_jcell_MAX
  end function

  subroutine PaymentData_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    PaymentData_jset_MAX = .true.
    PaymentData_jcell_MAX = jvalue
  end subroutine

  function PaymentData_jstatic_ADDNEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_ADDNEW) then
      PaymentData_jset_ADDNEW = .true.
      PaymentData_jcell_ADDNEW = 'Add New Payment'
    end if
    jresult = PaymentData_jcell_ADDNEW
  end function

  subroutine PaymentData_jsetstatic_ADDNEW(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_ADDNEW = .true.
    PaymentData_jcell_ADDNEW = jvalue
  end subroutine

  function PaymentData_jstatic_VIEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_VIEW) then
      PaymentData_jset_VIEW = .true.
      PaymentData_jcell_VIEW = 'View Payment'
    end if
    jresult = PaymentData_jcell_VIEW
  end function

  subroutine PaymentData_jsetstatic_VIEW(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_VIEW = .true.
    PaymentData_jcell_VIEW = jvalue
  end subroutine

  function PaymentData_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_SELECT) then
      PaymentData_jset_SELECT = .true.
      PaymentData_jcell_SELECT = 'Select Payment'
    end if
    jresult = PaymentData_jcell_SELECT
  end function

  subroutine PaymentData_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_SELECT = .true.
    PaymentData_jcell_SELECT = jvalue
  end subroutine

  function PaymentData_jstatic_CHANGE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_CHANGE) then
      PaymentData_jset_CHANGE = .true.
      PaymentData_jcell_CHANGE = 'Change Payment'
    end if
    jresult = PaymentData_jcell_CHANGE
  end function

  subroutine PaymentData_jsetstatic_CHANGE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_CHANGE = .true.
    PaymentData_jcell_CHANGE = jvalue
  end subroutine

  function PaymentData_jstatic_PAYMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_PAYMENT) then
      PaymentData_jset_PAYMENT = .true.
      PaymentData_jcell_PAYMENT = 'PAYMENT'
    end if
    jresult = PaymentData_jcell_PAYMENT
  end function

  subroutine PaymentData_jsetstatic_PAYMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_PAYMENT = .true.
    PaymentData_jcell_PAYMENT = jvalue
  end subroutine

  function PaymentData_jstatic_METHOD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_METHOD) then
      PaymentData_jset_METHOD = .true.
      PaymentData_jcell_METHOD = 'PAYMENT_METHOD'
    end if
    jresult = PaymentData_jcell_METHOD
  end function

  subroutine PaymentData_jsetstatic_METHOD(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_METHOD = .true.
    PaymentData_jcell_METHOD = jvalue
  end subroutine

  function PaymentData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_ID) then
      PaymentData_jset_ID = .true.
      PaymentData_jcell_ID = 'PAYMENT_ID'
    end if
    jresult = PaymentData_jcell_ID
  end function

  subroutine PaymentData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_ID = .true.
    PaymentData_jcell_ID = jvalue
  end subroutine

  function PaymentData_jstatic_NUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_NUMBER) then
      PaymentData_jset_NUMBER = .true.
      PaymentData_jcell_NUMBER = 'PAYMENT_NUMBER'
    end if
    jresult = PaymentData_jcell_NUMBER
  end function

  subroutine PaymentData_jsetstatic_NUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_NUMBER = .true.
    PaymentData_jcell_NUMBER = jvalue
  end subroutine

  function PaymentData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_NAME) then
      PaymentData_jset_NAME = .true.
      PaymentData_jcell_NAME = 'PAYMENT_NAME'
    end if
    jresult = PaymentData_jcell_NAME
  end function

  subroutine PaymentData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_NAME = .true.
    PaymentData_jcell_NAME = jvalue
  end subroutine

  function PaymentData_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_TYPE) then
      PaymentData_jset_TYPE = .true.
      PaymentData_jcell_TYPE = 'PAYMENT_TYPE'
    end if
    jresult = PaymentData_jcell_TYPE
  end function

  subroutine PaymentData_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_TYPE = .true.
    PaymentData_jcell_TYPE = jvalue
  end subroutine

  function PaymentData_jstatic_EXPIRATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_EXPIRATION) then
      PaymentData_jset_EXPIRATION = .true.
      PaymentData_jcell_EXPIRATION = 'PAYMENT_EXPIRATION'
    end if
    jresult = PaymentData_jcell_EXPIRATION
  end function

  subroutine PaymentData_jsetstatic_EXPIRATION(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_EXPIRATION = .true.
    PaymentData_jcell_EXPIRATION = jvalue
  end subroutine

  function PaymentData_jstatic_TENDERTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_TENDERTYPE) then
      PaymentData_jset_TENDERTYPE = .true.
      PaymentData_jcell_TENDERTYPE = 'PAYMENT_TENDERTYPE'
    end if
    jresult = PaymentData_jcell_TENDERTYPE
  end function

  subroutine PaymentData_jsetstatic_TENDERTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_TENDERTYPE = .true.
    PaymentData_jcell_TENDERTYPE = jvalue
  end subroutine

  function PaymentData_jstatic_TRANSACTIONTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_TRANSACTIONTYPE) then
      PaymentData_jset_TRANSACTIONTYPE = .true.
      PaymentData_jcell_TRANSACTIONTYPE = 'PAYMENT_TRANSACTIONTYPE'
    end if
    jresult = PaymentData_jcell_TRANSACTIONTYPE
  end function

  subroutine PaymentData_jsetstatic_TRANSACTIONTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_TRANSACTIONTYPE = .true.
    PaymentData_jcell_TRANSACTIONTYPE = jvalue
  end subroutine

  function PaymentData_jstatic_ABA() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_ABA) then
      PaymentData_jset_ABA = .true.
      PaymentData_jcell_ABA = 'PAYMENT_ABA'
    end if
    jresult = PaymentData_jcell_ABA
  end function

  subroutine PaymentData_jsetstatic_ABA(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_ABA = .true.
    PaymentData_jcell_ABA = jvalue
  end subroutine

  function PaymentData_jstatic_ACCOUNT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_ACCOUNT) then
      PaymentData_jset_ACCOUNT = .true.
      PaymentData_jcell_ACCOUNT = 'PAYMENT_ACCOUNT'
    end if
    jresult = PaymentData_jcell_ACCOUNT
  end function

  subroutine PaymentData_jsetstatic_ACCOUNT(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_ACCOUNT = .true.
    PaymentData_jcell_ACCOUNT = jvalue
  end subroutine

  function PaymentData_jstatic_ACCOUNTTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_ACCOUNTTYPE) then
      PaymentData_jset_ACCOUNTTYPE = .true.
      PaymentData_jcell_ACCOUNTTYPE = 'PAYMENT_ACCOUNTTYPE'
    end if
    jresult = PaymentData_jcell_ACCOUNTTYPE
  end function

  subroutine PaymentData_jsetstatic_ACCOUNTTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_ACCOUNTTYPE = .true.
    PaymentData_jcell_ACCOUNTTYPE = jvalue
  end subroutine

  function PaymentData_jstatic_AUTHORIZATIONCODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_AUTHORIZATIONCODE) then
      PaymentData_jset_AUTHORIZATIONCODE = .true.
      PaymentData_jcell_AUTHORIZATIONCODE = 'PAYMENT_AUTHORIZATIONCODE'
    end if
    jresult = PaymentData_jcell_AUTHORIZATIONCODE
  end function

  subroutine PaymentData_jsetstatic_AUTHORIZATIONCODE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_AUTHORIZATIONCODE = .true.
    PaymentData_jcell_AUTHORIZATIONCODE = jvalue
  end subroutine

  function PaymentData_jstatic_CHECKNUMBER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_CHECKNUMBER) then
      PaymentData_jset_CHECKNUMBER = .true.
      PaymentData_jcell_CHECKNUMBER = 'PAYMENT_CHECKNUMBER'
    end if
    jresult = PaymentData_jcell_CHECKNUMBER
  end function

  subroutine PaymentData_jsetstatic_CHECKNUMBER(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_CHECKNUMBER = .true.
    PaymentData_jcell_CHECKNUMBER = jvalue
  end subroutine

  function PaymentData_jstatic_CHECKTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_CHECKTYPE) then
      PaymentData_jset_CHECKTYPE = .true.
      PaymentData_jcell_CHECKTYPE = 'PAYMENT_CHECKTYPE'
    end if
    jresult = PaymentData_jcell_CHECKTYPE
  end function

  subroutine PaymentData_jsetstatic_CHECKTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_CHECKTYPE = .true.
    PaymentData_jcell_CHECKTYPE = jvalue
  end subroutine

  function PaymentData_jstatic_DRIVERSLICENSE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_DRIVERSLICENSE) then
      PaymentData_jset_DRIVERSLICENSE = .true.
      PaymentData_jcell_DRIVERSLICENSE = 'PAYMENT_DRIVERSLICENSE'
    end if
    jresult = PaymentData_jcell_DRIVERSLICENSE
  end function

  subroutine PaymentData_jsetstatic_DRIVERSLICENSE(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_DRIVERSLICENSE = .true.
    PaymentData_jcell_DRIVERSLICENSE = jvalue
  end subroutine

  function PaymentData_jstatic_MAGNETICINKCHECKREADER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentData_jset_MAGNETICINKCHECKREADER) then
      PaymentData_jset_MAGNETICINKCHECKREADER = .true.
      PaymentData_jcell_MAGNETICINKCHECKREADER = 'PAYMENT_MAGNETICINKCHECKREADER'
    end if
    jresult = PaymentData_jcell_MAGNETICINKCHECKREADER
  end function

  subroutine PaymentData_jsetstatic_MAGNETICINKCHECKREADER(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentData_jset_MAGNETICINKCHECKREADER = .true.
    PaymentData_jcell_MAGNETICINKCHECKREADER = jvalue
  end subroutine

  function PaymentData_jnew_0() result(this)
    class(PaymentData), pointer :: this
    allocate(this)
    this%jclass = 'PaymentData'
  end function
end module PaymentData_m

