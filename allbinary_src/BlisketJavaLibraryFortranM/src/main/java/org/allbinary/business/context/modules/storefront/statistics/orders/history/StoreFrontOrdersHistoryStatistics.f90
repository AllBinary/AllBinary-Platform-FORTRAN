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
! package org.allbinary.business.context.modules.storefront.statistics.orders.history
module StoreFrontOrdersHistoryStatistics_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use OrderHistoryInterface_m
  use Money_m
  use OrderHistoryEntityFactory_m
  use OrderHistoryEntityInterface_m
  use StdUtil_m
  use Long_m
  use StoreFrontOrdersHistoryStatisticsInterface_m
  use StoreFrontOrdersHistoryStatisticsData_m
  use Long_m
  implicit none

  type, extends(StoreFrontOrdersHistoryStatisticsInterface) :: StoreFrontOrdersHistoryStatistics
    integer(8) :: f_numberOfOrdersLong = 0_8
    class(Money), pointer :: f_subTotalMoney => null()
    class(Money), pointer :: f_shippingCostMoney => null()
    class(Money), pointer :: f_taxesMoney => null()
    class(Money), pointer :: f_totalMoney => null()
  contains
    procedure :: jm_getNumberOfOrders_0 => StoreFrontOrdersHistoryStatistics_jm_getNumberOfOrders_0
    procedure :: jm_getSubTotal_0 => StoreFrontOrdersHistoryStatistics_jm_getSubTotal_0
    procedure :: jm_getShippingCost_0 => StoreFrontOrdersHistoryStatistics_jm_getShippingCost_0
    procedure :: jm_getTaxes_0 => StoreFrontOrdersHistoryStatistics_jm_getTaxes_0
    procedure :: jm_getTotal_0 => StoreFrontOrdersHistoryStatistics_jm_getTotal_0
    procedure :: jm_toHashMap_0 => StoreFrontOrdersHistoryStatistics_jm_toHashMap_0
    procedure :: jm_toVector_0 => StoreFrontOrdersHistoryStatistics_jm_toVector_0
    procedure :: jm_getKey_0 => StoreFrontOrdersHistoryStatistics_jm_getKey_0
  end type


contains

  function StoreFrontOrdersHistoryStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontOrdersHistoryStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontOrdersHistoryStatistics)
      jresult => object
    end select
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(StoreFrontOrdersHistoryStatistics), pointer :: this
    class(OrderHistoryEntityInterface), pointer :: j_orderHistoryEntityInterface
    class(BasicArrayList), pointer :: j_orderHistoryInterfaceVector
    integer(8) :: j_numberOfOrders
    class(OrderHistoryInterface), pointer :: j_orderHistoryInterface
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontOrdersHistoryStatistics'
    
    
    
    
    
        this%f_subTotalMoney => Money_jnew_0()
        this%f_shippingCostMoney => Money_jnew_0()
        this%f_taxesMoney => Money_jnew_0()
        this%f_totalMoney => Money_jnew_0()
        j_orderHistoryEntityInterface => OrderHistoryEntityFactory_jm_getInstance_0()
        j_orderHistoryInterfaceVector => j_orderHistoryEntityInterface%jm_getStoreOrders_1(j_storeFrontInterface)
        j_numberOfOrders = 0_8
        continue
        j_size = j_orderHistoryInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_orderHistoryInterface => OrderHistoryInterface_jcast(j_orderHistoryInterfaceVector%jm_get_1(j_index))
            j_numberOfOrders = (j_numberOfOrders + 1_8)
            call this%f_subTotalMoney%jm_add_1(j_orderHistoryInterface%jm_getSubTotal_0())
            call this%f_shippingCostMoney%jm_add_1(j_orderHistoryInterface%jm_getShippingCost_0())
            call this%f_taxesMoney%jm_add_1(j_orderHistoryInterface%jm_getTaxes_0())
            call this%f_totalMoney%jm_add_1(j_orderHistoryInterface%jm_getTotal_0())
            j_index = j_index + 1
        end do
        this%f_numberOfOrdersLong = j_numberOfOrders
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getNumberOfOrders_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_numberOfOrdersLong
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getSubTotal_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_subTotalMoney
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getShippingCost_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_shippingCostMoney
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getTaxes_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_taxesMoney
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getTotal_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_totalMoney
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_toHashMap_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: j_storeFrontOrdersHistoryStatisticsData
    class(StdUtil), pointer :: jtemp1
    integer(8) :: jtemp2
    class(Money), pointer :: jtemp3
    class(Money), pointer :: jtemp4
    class(Money), pointer :: jtemp5
    class(Money), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_storeFrontOrdersHistoryStatisticsData => StoreFrontOrdersHistoryStatisticsData_jm_getInstance_0()
        jtemp2 = this%jm_getNumberOfOrders_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontOrdersHistoryStatisticsData%f_NUMBEROFORDERS, JR_toString(jtemp2))
        jtemp3 => this%jm_getSubTotal_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontOrdersHistoryStatisticsData%f_SUBTOTAL, jtemp3%jm_toString_0())
        jtemp4 => this%jm_getShippingCost_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontOrdersHistoryStatisticsData%f_SHIPPINGCOST, jtemp4%jm_toString_0())
        jtemp5 => this%jm_getTaxes_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontOrdersHistoryStatisticsData%f_TAXES, jtemp5%jm_toString_0())
        jtemp6 => this%jm_getTotal_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontOrdersHistoryStatisticsData%f_TOTAL, jtemp6%jm_toString_0())
        jresult => j_hashMap
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_toVector_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreFrontOrdersHistoryStatistics_jm_getKey_0(this) result(jresult)
    class(StoreFrontOrdersHistoryStatistics), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function
end module StoreFrontOrdersHistoryStatistics_m

