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
! package org.allbinary.data.generator
module PaymentGatewayIdGenerator_m
  use JR_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use StringMaker_m
  use UniqueIdGenerator_m
  implicit none

  type, extends(UniqueIdGenerator) :: PaymentGatewayIdGenerator
    character(len=:), allocatable :: f_IDFILE
  end type


contains

  function PaymentGatewayIdGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayIdGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayIdGenerator)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayIdGenerator_jnew_0() result(this)
    class(PaymentGatewayIdGenerator), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(PATH_GLOBALS), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayIdGenerator'
    this%f_IDFILE = ''
    this%f_IDFILE = 'paymentgatewayId'
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp1 => PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_INIT_PATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IDFILE)
        jdiscardRef => j_stringBuffer%jm_append_1(UniqueIdGenerator_jstatic_EXT())
        call this%UniqueIdGenerator%jm_setFile_2(j_stringBuffer%jm_toString_0(), this%f_IDFILE)
  end function
end module PaymentGatewayIdGenerator_m

function PaymentGatewayIdGenerator_jnew_0_jext() result(this)
  use PaymentGatewayIdGenerator_m, only: JObject, PaymentGatewayIdGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentGatewayIdGenerator_jnew_0()
end function

