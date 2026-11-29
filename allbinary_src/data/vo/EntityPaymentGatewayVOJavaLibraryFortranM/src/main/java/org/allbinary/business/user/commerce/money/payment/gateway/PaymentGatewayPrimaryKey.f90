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
module PaymentGatewayPrimaryKey_m
  use JR_m
  use StoreFront_m
  use StringMaker_m
  use CommonSeps_m
  use Serializable_m
  use PaymentGateway_m
  implicit none

  type, extends(JObject) :: PaymentGatewayPrimaryKey
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_getStoreName_0 => PaymentGatewayPrimaryKey_jm_getStoreName_0
    procedure :: jm_setStoreName_1 => PaymentGatewayPrimaryKey_jm_setStoreName_1
    procedure :: jm_getName_0 => PaymentGatewayPrimaryKey_jm_getName_0
    procedure :: jm_setName_1 => PaymentGatewayPrimaryKey_jm_setName_1
    procedure :: jm_toString_0 => PaymentGatewayPrimaryKey_jm_toString_0
  end type


contains

  function PaymentGatewayPrimaryKey_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayPrimaryKey), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayPrimaryKey)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayPrimaryKey_jnew_2(j_storeName, j_gatewayName) result(this)
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_gatewayName
    class(PaymentGatewayPrimaryKey), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayPrimaryKey'
    this%f_storeName = ''
    this%f_name = ''
    
    
        call this%jm_setStoreName_1(j_storeName)
        call this%jm_setName_1(j_gatewayName)
  end function

  recursive function PaymentGatewayPrimaryKey_jm_getStoreName_0(this) result(jresult)
    class(PaymentGatewayPrimaryKey), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive subroutine PaymentGatewayPrimaryKey_jm_setStoreName_1(this, j_storeName)
    class(PaymentGatewayPrimaryKey), target :: this
    character(len=*), intent(in) :: j_storeName
        this%f_storeName = j_storeName
  end subroutine

  recursive function PaymentGatewayPrimaryKey_jm_getName_0(this) result(jresult)
    class(PaymentGatewayPrimaryKey), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine PaymentGatewayPrimaryKey_jm_setName_1(this, j_name)
    class(PaymentGatewayPrimaryKey), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function PaymentGatewayPrimaryKey_jm_toString_0(this) result(jresult)
    class(PaymentGatewayPrimaryKey), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('PaymentGatewayPrimaryKey'%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1('StoreFront'%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' =')
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getStoreName_0())
        jtemp1 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1('PaymentGateway'%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1('=')
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PaymentGatewayPrimaryKey_m

