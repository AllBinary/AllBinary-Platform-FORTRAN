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
! package org.allbinary.business.user.commerce.money.payment.gateway.transaction
module PaymentTransactionKeysFactory_m
  use JR_m
  use PaymentTransactionKeys_m
  implicit none

  type, extends(JObject) :: PaymentTransactionKeysFactory
    class(PaymentTransactionKeys), pointer :: f_TRXTYPE => null()
    class(PaymentTransactionKeys), pointer :: f_TENDER => null()
    class(PaymentTransactionKeys), pointer :: f_ACCT => null()
    class(PaymentTransactionKeys), pointer :: f_EXPDATE => null()
    class(PaymentTransactionKeys), pointer :: f_AMT => null()
    class(PaymentTransactionKeys), pointer :: f_AUTHCODE => null()
    class(PaymentTransactionKeys), pointer :: f_MICR => null()
    class(PaymentTransactionKeys), pointer :: f_CHECKNUM => null()
    class(PaymentTransactionKeys), pointer :: f_NAME => null()
    class(PaymentTransactionKeys), pointer :: f_STREET => null()
    class(PaymentTransactionKeys), pointer :: f_CITY => null()
    class(PaymentTransactionKeys), pointer :: f_STATE => null()
    class(PaymentTransactionKeys), pointer :: f_ZIP => null()
    class(PaymentTransactionKeys), pointer :: f_DL => null()
    class(PaymentTransactionKeys), pointer :: f_EMAIL => null()
    class(PaymentTransactionKeys), pointer :: f_COMMENT1 => null()
    class(PaymentTransactionKeys), pointer :: f_COMMENT2 => null()
    class(PaymentTransactionKeys), pointer :: f_ORIGID => null()
    class(PaymentTransactionKeys), pointer :: f_PONUM => null()
    class(PaymentTransactionKeys), pointer :: f_DESC => null()
    class(PaymentTransactionKeys), pointer :: f_DESC1TO4 => null()
    class(PaymentTransactionKeys), pointer :: f_INVNUM => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOZIP => null()
    class(PaymentTransactionKeys), pointer :: f_SWIPE => null()
    class(PaymentTransactionKeys), pointer :: f_TAXAMT => null()
    class(PaymentTransactionKeys), pointer :: f_COMMCARD => null()
    class(PaymentTransactionKeys), pointer :: f_DUTYAMT => null()
    class(PaymentTransactionKeys), pointer :: f_FRIEGHTAMT => null()
    class(PaymentTransactionKeys), pointer :: f_ORDERDATE => null()
    class(PaymentTransactionKeys), pointer :: f_TAXEXEMPT => null()
    class(PaymentTransactionKeys), pointer :: f_COUNTRYCODE => null()
    class(PaymentTransactionKeys), pointer :: f_CUSTCODE => null()
    class(PaymentTransactionKeys), pointer :: f_CVV2 => null()
    class(PaymentTransactionKeys), pointer :: f_ABA => null()
    class(PaymentTransactionKeys), pointer :: f_ACCTTYPE => null()
    class(PaymentTransactionKeys), pointer :: f_DISCOUNT => null()
    class(PaymentTransactionKeys), pointer :: f_FIRSTNAME => null()
    class(PaymentTransactionKeys), pointer :: f_LASTNAME => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPFROMZIP => null()
    class(PaymentTransactionKeys), pointer :: f_PRENOTE => null()
    class(PaymentTransactionKeys), pointer :: f_CHKTYPE => null()
    class(PaymentTransactionKeys), pointer :: f_DOB => null()
    class(PaymentTransactionKeys), pointer :: f_PHONENUM => null()
    class(PaymentTransactionKeys), pointer :: f_SS => null()
    class(PaymentTransactionKeys), pointer :: f_COMPANYNAME => null()
    class(PaymentTransactionKeys), pointer :: f_COUNTRY => null()
    class(PaymentTransactionKeys), pointer :: f_FREIGHTAMT => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOCITY => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOFIRSTNAME => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOLASTNAME => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOSTATE => null()
    class(PaymentTransactionKeys), pointer :: f_SHIPTOSTREET => null()
    class(PaymentTransactionKeys), pointer :: f_SPECIAL1 => null()
    class(PaymentTransactionKeys), pointer :: f_SPECIAL2 => null()
    class(PaymentTransactionKeys), pointer :: f_SPECIAL3 => null()
    class(PaymentTransactionKeys), pointer :: f_PARTNER => null()
    class(PaymentTransactionKeys), pointer :: f_VENDOR => null()
    class(PaymentTransactionKeys), pointer :: f_USER => null()
    class(PaymentTransactionKeys), pointer :: f_PWD => null()
    class(PaymentTransactionKeys), pointer :: f_CHKNUM => null()
    class(PaymentTransactionKeys), pointer :: f_AVSADDR => null()
    class(PaymentTransactionKeys), pointer :: f_AVSZIP => null()
    class(PaymentTransactionKeys), pointer :: f_PNREF => null()
    class(PaymentTransactionKeys), pointer :: f_RESPMSG => null()
    class(PaymentTransactionKeys), pointer :: f_RESULT => null()
    class(PaymentTransactionKeys), pointer :: f_ORIGRESULT => null()
    class(PaymentTransactionKeys), pointer :: f_STATUS => null()
    class(PaymentTransactionKeys), pointer :: f_FRAUDCODE => null()
    class(PaymentTransactionKeys), pointer :: f_FRAUDMSG => null()
    class(PaymentTransactionKeys), pointer :: f_ERRCODE => null()
    class(PaymentTransactionKeys), pointer :: f_SCORE => null()
    class(PaymentTransactionKeys), pointer :: f_REASON1 => null()
    class(PaymentTransactionKeys), pointer :: f_REASON2 => null()
    class(PaymentTransactionKeys), pointer :: f_REASON3 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION1 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION2 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION3 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION4 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION5 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION6 => null()
    class(PaymentTransactionKeys), pointer :: f_EXCEPTION7 => null()
  end type

  class(PaymentTransactionKeysFactory), pointer, save :: PaymentTransactionKeysFactory_jcell_instance => null()
  logical, save :: PaymentTransactionKeysFactory_jset_instance = .false.

contains

  function PaymentTransactionKeysFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionKeysFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionKeysFactory)
      jresult => object
    end select
  end function

  function PaymentTransactionKeysFactory_jstatic_instance() result(jresult)
    class(PaymentTransactionKeysFactory), pointer :: jresult
    if (.not. PaymentTransactionKeysFactory_jset_instance) then
      PaymentTransactionKeysFactory_jset_instance = .true.
      PaymentTransactionKeysFactory_jcell_instance => PaymentTransactionKeysFactory_jnew_0()
    end if
    jresult => PaymentTransactionKeysFactory_jcell_instance
  end function

  subroutine PaymentTransactionKeysFactory_jsetstatic_instance(jvalue)
    class(PaymentTransactionKeysFactory), target, optional :: jvalue
    PaymentTransactionKeysFactory_jset_instance = .true.
    if (present(jvalue)) then
      PaymentTransactionKeysFactory_jcell_instance => jvalue
    else
      PaymentTransactionKeysFactory_jcell_instance => null()
    end if
  end subroutine

  function PaymentTransactionKeysFactory_jnew_0() result(this)
    class(PaymentTransactionKeysFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionKeysFactory'
    this%f_TRXTYPE => PaymentTransactionKeys_jnew_1('TRXTYPE')
    this%f_TENDER => PaymentTransactionKeys_jnew_1('TENDER')
    this%f_ACCT => PaymentTransactionKeys_jnew_1('ACCT')
    this%f_EXPDATE => PaymentTransactionKeys_jnew_1('EXPDATE')
    this%f_AMT => PaymentTransactionKeys_jnew_1('AMT')
    this%f_AUTHCODE => PaymentTransactionKeys_jnew_1('AUTHCODE')
    this%f_MICR => PaymentTransactionKeys_jnew_1('MICR')
    this%f_CHECKNUM => PaymentTransactionKeys_jnew_1('CHECKNUM')
    this%f_NAME => PaymentTransactionKeys_jnew_1('NAME')
    this%f_STREET => PaymentTransactionKeys_jnew_1('STREET')
    this%f_CITY => PaymentTransactionKeys_jnew_1('CITY')
    this%f_STATE => PaymentTransactionKeys_jnew_1('STATE')
    this%f_ZIP => PaymentTransactionKeys_jnew_1('ZIP')
    this%f_DL => PaymentTransactionKeys_jnew_1('DL')
    this%f_EMAIL => PaymentTransactionKeys_jnew_1('EMAIL')
    this%f_COMMENT1 => PaymentTransactionKeys_jnew_1('COMMENT1')
    this%f_COMMENT2 => PaymentTransactionKeys_jnew_1('COMMENT2')
    this%f_ORIGID => PaymentTransactionKeys_jnew_1('ORIGID')
    this%f_PONUM => PaymentTransactionKeys_jnew_1('PONUM')
    this%f_DESC => PaymentTransactionKeys_jnew_1('PaymentTransactionDESC')
    this%f_DESC1TO4 => PaymentTransactionKeys_jnew_1('DESC1TO4')
    this%f_INVNUM => PaymentTransactionKeys_jnew_1('INVNUM')
    this%f_SHIPTOZIP => PaymentTransactionKeys_jnew_1('SHIPTOZIP')
    this%f_SWIPE => PaymentTransactionKeys_jnew_1('SWIPE')
    this%f_TAXAMT => PaymentTransactionKeys_jnew_1('TAXAMT')
    this%f_COMMCARD => PaymentTransactionKeys_jnew_1('COMMCARD')
    this%f_DUTYAMT => PaymentTransactionKeys_jnew_1('DUTYAMT')
    this%f_FRIEGHTAMT => PaymentTransactionKeys_jnew_1('FRIEGHTAMT')
    this%f_ORDERDATE => PaymentTransactionKeys_jnew_1('ORDERDATE')
    this%f_TAXEXEMPT => PaymentTransactionKeys_jnew_1('TAXEXEMPT')
    this%f_COUNTRYCODE => PaymentTransactionKeys_jnew_1('COUNTRYCODE')
    this%f_CUSTCODE => PaymentTransactionKeys_jnew_1('CUSTCODE')
    this%f_CVV2 => PaymentTransactionKeys_jnew_1('CVV2')
    this%f_ABA => PaymentTransactionKeys_jnew_1('ABA')
    this%f_ACCTTYPE => PaymentTransactionKeys_jnew_1('ACCTTYPE')
    this%f_DISCOUNT => PaymentTransactionKeys_jnew_1('DISCOUNT')
    this%f_FIRSTNAME => PaymentTransactionKeys_jnew_1('FIRSTNAME')
    this%f_LASTNAME => PaymentTransactionKeys_jnew_1('LASNAME')
    this%f_SHIPFROMZIP => PaymentTransactionKeys_jnew_1('SHIPFROMZIP')
    this%f_PRENOTE => PaymentTransactionKeys_jnew_1('PRENOTE')
    this%f_CHKTYPE => PaymentTransactionKeys_jnew_1('CHKTYPE')
    this%f_DOB => PaymentTransactionKeys_jnew_1('DOB')
    this%f_PHONENUM => PaymentTransactionKeys_jnew_1('PHONENUM')
    this%f_SS => PaymentTransactionKeys_jnew_1('SS')
    this%f_COMPANYNAME => PaymentTransactionKeys_jnew_1('COMPANYNAME')
    this%f_COUNTRY => PaymentTransactionKeys_jnew_1('COUNTRY')
    this%f_FREIGHTAMT => PaymentTransactionKeys_jnew_1('FREIGHTAMT')
    this%f_SHIPTOCITY => PaymentTransactionKeys_jnew_1('SHIPTOCITY')
    this%f_SHIPTOFIRSTNAME => PaymentTransactionKeys_jnew_1('SHIPTOFIRSTNAME')
    this%f_SHIPTOLASTNAME => PaymentTransactionKeys_jnew_1('SHIPTOLASTNAME')
    this%f_SHIPTOSTATE => PaymentTransactionKeys_jnew_1('SHIPTOSTATE')
    this%f_SHIPTOSTREET => PaymentTransactionKeys_jnew_1('SHIPTOSTREET')
    this%f_SPECIAL1 => PaymentTransactionKeys_jnew_1('SPECIAL1')
    this%f_SPECIAL2 => PaymentTransactionKeys_jnew_1('SPECIAL2')
    this%f_SPECIAL3 => PaymentTransactionKeys_jnew_1('SPECIAL3')
    this%f_PARTNER => PaymentTransactionKeys_jnew_1('PARTNER')
    this%f_VENDOR => PaymentTransactionKeys_jnew_1('VENDOR')
    this%f_USER => PaymentTransactionKeys_jnew_1('USER')
    this%f_PWD => PaymentTransactionKeys_jnew_1('PWD')
    this%f_CHKNUM => PaymentTransactionKeys_jnew_1('CHKNUM')
    this%f_AVSADDR => PaymentTransactionKeys_jnew_1('AVSADDR')
    this%f_AVSZIP => PaymentTransactionKeys_jnew_1('AVSZIP')
    this%f_PNREF => PaymentTransactionKeys_jnew_1('PNREF')
    this%f_RESPMSG => PaymentTransactionKeys_jnew_1('RESPMSG')
    this%f_RESULT => PaymentTransactionKeys_jnew_1('RESULT')
    this%f_ORIGRESULT => PaymentTransactionKeys_jnew_1('ORIGRESULT')
    this%f_STATUS => PaymentTransactionKeys_jnew_1('STATUS')
    this%f_FRAUDCODE => PaymentTransactionKeys_jnew_1('FRAUDCODE')
    this%f_FRAUDMSG => PaymentTransactionKeys_jnew_1('FRAUDMSG')
    this%f_ERRCODE => PaymentTransactionKeys_jnew_1('ERRCODE')
    this%f_SCORE => PaymentTransactionKeys_jnew_1('SCORE')
    this%f_REASON1 => PaymentTransactionKeys_jnew_1('REASON1')
    this%f_REASON2 => PaymentTransactionKeys_jnew_1('REASON2')
    this%f_REASON3 => PaymentTransactionKeys_jnew_1('REASON3')
    this%f_EXCEPTION1 => PaymentTransactionKeys_jnew_1('EXCEPTION1')
    this%f_EXCEPTION2 => PaymentTransactionKeys_jnew_1('EXCEPTION2')
    this%f_EXCEPTION3 => PaymentTransactionKeys_jnew_1('EXCEPTION3')
    this%f_EXCEPTION4 => PaymentTransactionKeys_jnew_1('EXCEPTION4')
    this%f_EXCEPTION5 => PaymentTransactionKeys_jnew_1('EXCEPTION5')
    this%f_EXCEPTION6 => PaymentTransactionKeys_jnew_1('EXCEPTION6')
    this%f_EXCEPTION7 => PaymentTransactionKeys_jnew_1('EXCEPTION7')
  end function

  recursive function PaymentTransactionKeysFactory_jm_getInstance_0() result(jresult)
    class(PaymentTransactionKeysFactory), pointer :: jresult
        jresult => PaymentTransactionKeysFactory_jstatic_instance()
        return
  end function
end module PaymentTransactionKeysFactory_m

