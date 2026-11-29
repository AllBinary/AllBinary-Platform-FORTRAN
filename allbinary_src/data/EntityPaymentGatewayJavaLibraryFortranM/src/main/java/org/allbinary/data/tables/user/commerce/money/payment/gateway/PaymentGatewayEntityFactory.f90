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
! package org.allbinary.data.tables.user.commerce.money.payment.gateway
module PaymentGatewayEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentGatewayEntity_m
  implicit none

  type, extends(JObject) :: PaymentGatewayEntityFactory
  end type


contains

  function PaymentGatewayEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayEntityFactory)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayEntityFactory_jnew_0() result(this)
    class(PaymentGatewayEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayEntityFactory'
        continue
  end function

  recursive function PaymentGatewayEntityFactory_jm_getInstance_0() result(jresult)
    class(PaymentGatewayEntity), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => PaymentGatewayEntity_jnew_0()
            return
  end function
end module PaymentGatewayEntityFactory_m

