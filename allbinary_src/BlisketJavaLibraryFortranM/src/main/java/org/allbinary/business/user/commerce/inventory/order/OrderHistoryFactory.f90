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
! package org.allbinary.business.user.commerce.inventory.order
module OrderHistoryFactory_m
  use JR_m
  use OrderHistoryEntity_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use OrderHistory_m
  implicit none

  type, extends(JObject) :: OrderHistoryFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function OrderHistoryFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryFactory)
      jresult => object
    end select
  end function

  recursive function OrderHistoryFactory_jnew_0() result(this)
    class(OrderHistoryFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function OrderHistoryFactory_jm_getInstance_1(j_id) result(jresult)
    character(len=*), intent(in) :: j_id
    class(OrderHistory), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(OrderHistoryEntity), pointer :: j_orderHistoryEntityInterface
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
            j_orderHistoryEntityInterface => OrderHistoryEntity_jnew_0()
            jresult => OrderHistory_jcast(j_orderHistoryEntityInterface%jm_getOrder_1(j_id))
            return
  end function
end module OrderHistoryFactory_m

