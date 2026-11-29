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
module PaymentGatewayData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PaymentGatewayData
    character(len=:), allocatable :: f_key
  contains
    procedure :: jm_toString_0 => PaymentGatewayData_jm_toString_0
  end type

  integer(4), save :: PaymentGatewayData_jcell_CRYPTNUM
  logical, save :: PaymentGatewayData_jset_CRYPTNUM = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_ID => null()
  logical, save :: PaymentGatewayData_jset_ID = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_NAME => null()
  logical, save :: PaymentGatewayData_jset_NAME = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_VALUE => null()
  logical, save :: PaymentGatewayData_jset_VALUE = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PAYMENTTRANSACTIONINTERFACEFA_04a5bb46 => null()
  logical, save :: PaymentGatewayData_jset_PAYMENTTRANSACTIONINTERFACEFAC_9a31d780 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PAYMENTPROCESSORINTERFACEFACT_6e731712 => null()
  logical, save :: PaymentGatewayData_jset_PAYMENTPROCESSORINTERFACEFACTO_3aecf9cc = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_MODE => null()
  logical, save :: PaymentGatewayData_jset_MODE = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SERVERPROTOCOL => null()
  logical, save :: PaymentGatewayData_jset_SERVERPROTOCOL = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SERVER => null()
  logical, save :: PaymentGatewayData_jset_SERVER = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SERVERPORT => null()
  logical, save :: PaymentGatewayData_jset_SERVERPORT = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SERVERPATH => null()
  logical, save :: PaymentGatewayData_jset_SERVERPATH = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_TESTPROTOCOL => null()
  logical, save :: PaymentGatewayData_jset_TESTPROTOCOL = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_TESTSERVER => null()
  logical, save :: PaymentGatewayData_jset_TESTSERVER = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_TESTPORT => null()
  logical, save :: PaymentGatewayData_jset_TESTPORT = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_TESTPATH => null()
  logical, save :: PaymentGatewayData_jset_TESTPATH = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_TIMEOUT => null()
  logical, save :: PaymentGatewayData_jset_TIMEOUT = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYPROTOCOL => null()
  logical, save :: PaymentGatewayData_jset_PROXYPROTOCOL = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYSERVER => null()
  logical, save :: PaymentGatewayData_jset_PROXYSERVER = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYPATH => null()
  logical, save :: PaymentGatewayData_jset_PROXYPATH = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYUSERNAME => null()
  logical, save :: PaymentGatewayData_jset_PROXYUSERNAME = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYPASSWORD => null()
  logical, save :: PaymentGatewayData_jset_PROXYPASSWORD = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYPORT => null()
  logical, save :: PaymentGatewayData_jset_PROXYPORT = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_PROXYTIMEOUT => null()
  logical, save :: PaymentGatewayData_jset_PROXYTIMEOUT = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL1 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL1 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL2 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL2 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL3 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL3 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL4 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL4 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL5 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL5 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL6 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL6 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL7 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL7 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL8 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL8 = .false.
  class(PaymentGatewayData), pointer, save :: PaymentGatewayData_jcell_SPECIAL9 => null()
  logical, save :: PaymentGatewayData_jset_SPECIAL9 = .false.

contains

  function PaymentGatewayData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayData)
      jresult => object
    end select
  end function

  function PaymentGatewayData_jstatic_CRYPTNUM() result(jresult)
    integer(4) :: jresult
    if (.not. PaymentGatewayData_jset_CRYPTNUM) then
      PaymentGatewayData_jset_CRYPTNUM = .true.
      PaymentGatewayData_jcell_CRYPTNUM = 5
    end if
    jresult = PaymentGatewayData_jcell_CRYPTNUM
  end function

  subroutine PaymentGatewayData_jsetstatic_CRYPTNUM(jvalue)
    integer(4), value :: jvalue
    PaymentGatewayData_jset_CRYPTNUM = .true.
    PaymentGatewayData_jcell_CRYPTNUM = jvalue
  end subroutine

  function PaymentGatewayData_jstatic_ID() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_ID) then
      PaymentGatewayData_jset_ID = .true.
      PaymentGatewayData_jcell_ID => PaymentGatewayData_jnew_1('PAYMENTGATEWAY_ID')
    end if
    jresult => PaymentGatewayData_jcell_ID
  end function

  subroutine PaymentGatewayData_jsetstatic_ID(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_ID = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_ID => jvalue
    else
      PaymentGatewayData_jcell_ID => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_NAME() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_NAME) then
      PaymentGatewayData_jset_NAME = .true.
      PaymentGatewayData_jcell_NAME => PaymentGatewayData_jnew_1('PAYMENTGATEWAY_NAME')
    end if
    jresult => PaymentGatewayData_jcell_NAME
  end function

  subroutine PaymentGatewayData_jsetstatic_NAME(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_NAME = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_NAME => jvalue
    else
      PaymentGatewayData_jcell_NAME => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_VALUE() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_VALUE) then
      PaymentGatewayData_jset_VALUE = .true.
      PaymentGatewayData_jcell_VALUE => PaymentGatewayData_jnew_1('PAYMENTGATEWAY_VALUE')
    end if
    jresult => PaymentGatewayData_jcell_VALUE
  end function

  subroutine PaymentGatewayData_jsetstatic_VALUE(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_VALUE = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_VALUE => jvalue
    else
      PaymentGatewayData_jcell_VALUE => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PAYMENTTRANSACTIONINTERFACE_3a42dd92() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PAYMENTTRANSACTIONINTERFACEFAC_9a31d780) then
      PaymentGatewayData_jset_PAYMENTTRANSACTIONINTERFACEFAC_9a31d780 = .true.
      PaymentGatewayData_jcell_PAYMENTTRANSACTIONINTERFACEFA_04a5bb46 => PaymentGatewayData_jnew_1('PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE')
    end if
    jresult => PaymentGatewayData_jcell_PAYMENTTRANSACTIONINTERFACEFA_04a5bb46
  end function

  subroutine PaymentGatewayData_jsetstatic_PAYMENTTRANSACTIONINTERF_919b21ae(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PAYMENTTRANSACTIONINTERFACEFAC_9a31d780 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PAYMENTTRANSACTIONINTERFACEFA_04a5bb46 => jvalue
    else
      PaymentGatewayData_jcell_PAYMENTTRANSACTIONINTERFACEFA_04a5bb46 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PAYMENTPROCESSORINTERFACEFA_f54c5c5e() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PAYMENTPROCESSORINTERFACEFACTO_3aecf9cc) then
      PaymentGatewayData_jset_PAYMENTPROCESSORINTERFACEFACTO_3aecf9cc = .true.
      PaymentGatewayData_jcell_PAYMENTPROCESSORINTERFACEFACT_6e731712 => PaymentGatewayData_jnew_1('PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE')
    end if
    jresult => PaymentGatewayData_jcell_PAYMENTPROCESSORINTERFACEFACT_6e731712
  end function

  subroutine PaymentGatewayData_jsetstatic_PAYMENTPROCESSORINTERFAC_66def77a(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PAYMENTPROCESSORINTERFACEFACTO_3aecf9cc = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PAYMENTPROCESSORINTERFACEFACT_6e731712 => jvalue
    else
      PaymentGatewayData_jcell_PAYMENTPROCESSORINTERFACEFACT_6e731712 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_MODE() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_MODE) then
      PaymentGatewayData_jset_MODE = .true.
      PaymentGatewayData_jcell_MODE => PaymentGatewayData_jnew_1('MODE')
    end if
    jresult => PaymentGatewayData_jcell_MODE
  end function

  subroutine PaymentGatewayData_jsetstatic_MODE(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_MODE = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_MODE => jvalue
    else
      PaymentGatewayData_jcell_MODE => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SERVERPROTOCOL() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SERVERPROTOCOL) then
      PaymentGatewayData_jset_SERVERPROTOCOL = .true.
      PaymentGatewayData_jcell_SERVERPROTOCOL => PaymentGatewayData_jnew_1('SERVERPROTOCOL')
    end if
    jresult => PaymentGatewayData_jcell_SERVERPROTOCOL
  end function

  subroutine PaymentGatewayData_jsetstatic_SERVERPROTOCOL(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SERVERPROTOCOL = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SERVERPROTOCOL => jvalue
    else
      PaymentGatewayData_jcell_SERVERPROTOCOL => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SERVER() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SERVER) then
      PaymentGatewayData_jset_SERVER = .true.
      PaymentGatewayData_jcell_SERVER => PaymentGatewayData_jnew_1('SERVER')
    end if
    jresult => PaymentGatewayData_jcell_SERVER
  end function

  subroutine PaymentGatewayData_jsetstatic_SERVER(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SERVER = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SERVER => jvalue
    else
      PaymentGatewayData_jcell_SERVER => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SERVERPORT() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SERVERPORT) then
      PaymentGatewayData_jset_SERVERPORT = .true.
      PaymentGatewayData_jcell_SERVERPORT => PaymentGatewayData_jnew_1('SERVERPORT')
    end if
    jresult => PaymentGatewayData_jcell_SERVERPORT
  end function

  subroutine PaymentGatewayData_jsetstatic_SERVERPORT(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SERVERPORT = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SERVERPORT => jvalue
    else
      PaymentGatewayData_jcell_SERVERPORT => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SERVERPATH() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SERVERPATH) then
      PaymentGatewayData_jset_SERVERPATH = .true.
      PaymentGatewayData_jcell_SERVERPATH => PaymentGatewayData_jnew_1('SERVERPATH')
    end if
    jresult => PaymentGatewayData_jcell_SERVERPATH
  end function

  subroutine PaymentGatewayData_jsetstatic_SERVERPATH(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SERVERPATH = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SERVERPATH => jvalue
    else
      PaymentGatewayData_jcell_SERVERPATH => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_TESTPROTOCOL() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_TESTPROTOCOL) then
      PaymentGatewayData_jset_TESTPROTOCOL = .true.
      PaymentGatewayData_jcell_TESTPROTOCOL => PaymentGatewayData_jnew_1('TESTSERVERPROTOCOL')
    end if
    jresult => PaymentGatewayData_jcell_TESTPROTOCOL
  end function

  subroutine PaymentGatewayData_jsetstatic_TESTPROTOCOL(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_TESTPROTOCOL = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_TESTPROTOCOL => jvalue
    else
      PaymentGatewayData_jcell_TESTPROTOCOL => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_TESTSERVER() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_TESTSERVER) then
      PaymentGatewayData_jset_TESTSERVER = .true.
      PaymentGatewayData_jcell_TESTSERVER => PaymentGatewayData_jnew_1('TESTSERVER')
    end if
    jresult => PaymentGatewayData_jcell_TESTSERVER
  end function

  subroutine PaymentGatewayData_jsetstatic_TESTSERVER(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_TESTSERVER = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_TESTSERVER => jvalue
    else
      PaymentGatewayData_jcell_TESTSERVER => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_TESTPORT() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_TESTPORT) then
      PaymentGatewayData_jset_TESTPORT = .true.
      PaymentGatewayData_jcell_TESTPORT => PaymentGatewayData_jnew_1('TESTPORT')
    end if
    jresult => PaymentGatewayData_jcell_TESTPORT
  end function

  subroutine PaymentGatewayData_jsetstatic_TESTPORT(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_TESTPORT = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_TESTPORT => jvalue
    else
      PaymentGatewayData_jcell_TESTPORT => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_TESTPATH() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_TESTPATH) then
      PaymentGatewayData_jset_TESTPATH = .true.
      PaymentGatewayData_jcell_TESTPATH => PaymentGatewayData_jnew_1('TESTSERVERPATH')
    end if
    jresult => PaymentGatewayData_jcell_TESTPATH
  end function

  subroutine PaymentGatewayData_jsetstatic_TESTPATH(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_TESTPATH = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_TESTPATH => jvalue
    else
      PaymentGatewayData_jcell_TESTPATH => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_TIMEOUT() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_TIMEOUT) then
      PaymentGatewayData_jset_TIMEOUT = .true.
      PaymentGatewayData_jcell_TIMEOUT => PaymentGatewayData_jnew_1('TIMEOUT')
    end if
    jresult => PaymentGatewayData_jcell_TIMEOUT
  end function

  subroutine PaymentGatewayData_jsetstatic_TIMEOUT(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_TIMEOUT = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_TIMEOUT => jvalue
    else
      PaymentGatewayData_jcell_TIMEOUT => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYPROTOCOL() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYPROTOCOL) then
      PaymentGatewayData_jset_PROXYPROTOCOL = .true.
      PaymentGatewayData_jcell_PROXYPROTOCOL => PaymentGatewayData_jnew_1('PROXYPROTOCOL')
    end if
    jresult => PaymentGatewayData_jcell_PROXYPROTOCOL
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYPROTOCOL(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYPROTOCOL = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYPROTOCOL => jvalue
    else
      PaymentGatewayData_jcell_PROXYPROTOCOL => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYSERVER() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYSERVER) then
      PaymentGatewayData_jset_PROXYSERVER = .true.
      PaymentGatewayData_jcell_PROXYSERVER => PaymentGatewayData_jnew_1('PROXYSERVER')
    end if
    jresult => PaymentGatewayData_jcell_PROXYSERVER
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYSERVER(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYSERVER = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYSERVER => jvalue
    else
      PaymentGatewayData_jcell_PROXYSERVER => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYPATH() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYPATH) then
      PaymentGatewayData_jset_PROXYPATH = .true.
      PaymentGatewayData_jcell_PROXYPATH => PaymentGatewayData_jnew_1('PROXYPATH')
    end if
    jresult => PaymentGatewayData_jcell_PROXYPATH
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYPATH(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYPATH = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYPATH => jvalue
    else
      PaymentGatewayData_jcell_PROXYPATH => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYUSERNAME() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYUSERNAME) then
      PaymentGatewayData_jset_PROXYUSERNAME = .true.
      PaymentGatewayData_jcell_PROXYUSERNAME => PaymentGatewayData_jnew_1('PROXYUSERNAME')
    end if
    jresult => PaymentGatewayData_jcell_PROXYUSERNAME
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYUSERNAME(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYUSERNAME = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYUSERNAME => jvalue
    else
      PaymentGatewayData_jcell_PROXYUSERNAME => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYPASSWORD() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYPASSWORD) then
      PaymentGatewayData_jset_PROXYPASSWORD = .true.
      PaymentGatewayData_jcell_PROXYPASSWORD => PaymentGatewayData_jnew_1('PROXYPASSWORD')
    end if
    jresult => PaymentGatewayData_jcell_PROXYPASSWORD
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYPASSWORD(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYPASSWORD = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYPASSWORD => jvalue
    else
      PaymentGatewayData_jcell_PROXYPASSWORD => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYPORT() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYPORT) then
      PaymentGatewayData_jset_PROXYPORT = .true.
      PaymentGatewayData_jcell_PROXYPORT => PaymentGatewayData_jnew_1('PROXYPORT')
    end if
    jresult => PaymentGatewayData_jcell_PROXYPORT
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYPORT(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYPORT = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYPORT => jvalue
    else
      PaymentGatewayData_jcell_PROXYPORT => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_PROXYTIMEOUT() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_PROXYTIMEOUT) then
      PaymentGatewayData_jset_PROXYTIMEOUT = .true.
      PaymentGatewayData_jcell_PROXYTIMEOUT => PaymentGatewayData_jnew_1('PROXYTIMEOUT')
    end if
    jresult => PaymentGatewayData_jcell_PROXYTIMEOUT
  end function

  subroutine PaymentGatewayData_jsetstatic_PROXYTIMEOUT(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_PROXYTIMEOUT = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_PROXYTIMEOUT => jvalue
    else
      PaymentGatewayData_jcell_PROXYTIMEOUT => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL1() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL1) then
      PaymentGatewayData_jset_SPECIAL1 = .true.
      PaymentGatewayData_jcell_SPECIAL1 => PaymentGatewayData_jnew_1('SPECIAL1')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL1
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL1(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL1 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL1 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL1 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL2() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL2) then
      PaymentGatewayData_jset_SPECIAL2 = .true.
      PaymentGatewayData_jcell_SPECIAL2 => PaymentGatewayData_jnew_1('SPECIAL2')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL2
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL2(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL2 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL2 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL2 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL3() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL3) then
      PaymentGatewayData_jset_SPECIAL3 = .true.
      PaymentGatewayData_jcell_SPECIAL3 => PaymentGatewayData_jnew_1('SPECIAL3')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL3
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL3(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL3 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL3 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL3 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL4() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL4) then
      PaymentGatewayData_jset_SPECIAL4 = .true.
      PaymentGatewayData_jcell_SPECIAL4 => PaymentGatewayData_jnew_1('SPECIAL4')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL4
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL4(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL4 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL4 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL4 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL5() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL5) then
      PaymentGatewayData_jset_SPECIAL5 = .true.
      PaymentGatewayData_jcell_SPECIAL5 => PaymentGatewayData_jnew_1('SPECIAL5')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL5
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL5(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL5 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL5 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL5 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL6() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL6) then
      PaymentGatewayData_jset_SPECIAL6 = .true.
      PaymentGatewayData_jcell_SPECIAL6 => PaymentGatewayData_jnew_1('SPECIAL6')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL6
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL6(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL6 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL6 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL6 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL7() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL7) then
      PaymentGatewayData_jset_SPECIAL7 = .true.
      PaymentGatewayData_jcell_SPECIAL7 => PaymentGatewayData_jnew_1('SPECIAL7')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL7
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL7(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL7 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL7 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL7 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL8() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL8) then
      PaymentGatewayData_jset_SPECIAL8 = .true.
      PaymentGatewayData_jcell_SPECIAL8 => PaymentGatewayData_jnew_1('SPECIAL8')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL8
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL8(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL8 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL8 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL8 => null()
    end if
  end subroutine

  function PaymentGatewayData_jstatic_SPECIAL9() result(jresult)
    class(PaymentGatewayData), pointer :: jresult
    if (.not. PaymentGatewayData_jset_SPECIAL9) then
      PaymentGatewayData_jset_SPECIAL9 = .true.
      PaymentGatewayData_jcell_SPECIAL9 => PaymentGatewayData_jnew_1('SPECIAL9')
    end if
    jresult => PaymentGatewayData_jcell_SPECIAL9
  end function

  subroutine PaymentGatewayData_jsetstatic_SPECIAL9(jvalue)
    class(PaymentGatewayData), target, optional :: jvalue
    PaymentGatewayData_jset_SPECIAL9 = .true.
    if (present(jvalue)) then
      PaymentGatewayData_jcell_SPECIAL9 => jvalue
    else
      PaymentGatewayData_jcell_SPECIAL9 => null()
    end if
  end subroutine

  recursive function PaymentGatewayData_jnew_1(j_value) result(this)
    character(len=*), intent(in) :: j_value
    class(PaymentGatewayData), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayData'
    this%f_key = ''
    
        this%f_key = j_value
  end function

  recursive function PaymentGatewayData_jm_toString_0(this) result(jresult)
    class(PaymentGatewayData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_key
        return
  end function
end module PaymentGatewayData_m

