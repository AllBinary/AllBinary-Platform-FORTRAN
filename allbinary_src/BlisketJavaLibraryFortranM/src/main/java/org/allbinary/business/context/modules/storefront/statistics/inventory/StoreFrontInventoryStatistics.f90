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
! package org.allbinary.business.context.modules.storefront.statistics.inventory
module StoreFrontInventoryStatistics_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use ItemInterface_m
  use Money_m
  use InventoryEntityFactory_m
  use InventoryEntityInterface_m
  use StdUtil_m
  use Integer_m
  use Long_m
  use StoreFrontInventoryStatisticsInterface_m
  use StoreFrontInventoryStatisticsData_m
  use Integer_m
  use Long_m
  implicit none

  type, extends(StoreFrontInventoryStatisticsInterface) :: StoreFrontInventoryStatistics
    integer(8) :: f_totalNumberOfItems = 0_8
    class(Money), pointer :: f_totalInventorySaleValueMoney => null()
  contains
    procedure :: jm_getNumber_0 => StoreFrontInventoryStatistics_jm_getNumber_0
    procedure :: jm_getTotal_0 => StoreFrontInventoryStatistics_jm_getTotal_0
    procedure :: jm_toHashMap_0 => StoreFrontInventoryStatistics_jm_toHashMap_0
    procedure :: jm_toVector_0 => StoreFrontInventoryStatistics_jm_toVector_0
    procedure :: jm_getKey_0 => StoreFrontInventoryStatistics_jm_getKey_0
  end type


contains

  function StoreFrontInventoryStatistics_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontInventoryStatistics), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontInventoryStatistics)
      jresult => object
    end select
  end function

  recursive function StoreFrontInventoryStatistics_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(StoreFrontInventoryStatistics), pointer :: this
    class(InventoryEntityInterface), pointer :: j_inventoryEntityInterface
    class(BasicArrayList), pointer :: j_itemVector
    integer(4) :: j_size
    class(ItemInterface), pointer :: j_itemInterface
    integer(4) :: j_numberInStock
    class(Money), pointer :: j_itemPriceMoney
    integer(4) :: j_index
    class(InventoryEntityFactory), pointer :: jtemp1
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontInventoryStatistics'
    
    
        this%f_totalInventorySaleValueMoney => Money_jnew_0()
        jtemp1 => InventoryEntityFactory_jm_getInstance_0()
        j_inventoryEntityInterface => jtemp1%jm_getInventoryEntityInstance_0()
        j_itemVector => j_inventoryEntityInterface%jm_getItems_1(j_storeFrontInterface)
        j_size = j_itemVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_itemInterface => ItemInterface_jcast(j_itemVector%jm_get_1(j_index))
            jtemp2 = j_itemInterface%jm_getNumber_0()
            j_numberInStock = int(jtemp2, 4)
            this%f_totalNumberOfItems = (this%f_totalNumberOfItems + int(j_numberInStock, 8))
            j_itemPriceMoney => j_itemInterface%jm_getPrice_0()
            call j_itemPriceMoney%jm_multiply_1(j_numberInStock)
            call this%f_totalInventorySaleValueMoney%jm_add_1(j_itemPriceMoney%jm_toString_0())
            j_index = j_index + 1
        end do
  end function

  recursive function StoreFrontInventoryStatistics_jm_getNumber_0(this) result(jresult)
    class(StoreFrontInventoryStatistics), target :: this
    integer(8) :: jresult
        jresult = this%f_totalNumberOfItems
        return
  end function

  recursive function StoreFrontInventoryStatistics_jm_getTotal_0(this) result(jresult)
    class(StoreFrontInventoryStatistics), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_totalInventorySaleValueMoney
        return
  end function

  recursive function StoreFrontInventoryStatistics_jm_toHashMap_0(this) result(jresult)
    class(StoreFrontInventoryStatistics), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp3
    class(StoreFrontInventoryStatisticsData), pointer :: jtemp4
    integer(8) :: jtemp5
    class(StoreFrontInventoryStatisticsData), pointer :: jtemp6
    class(Money), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp3%jm_createHashMap_0()
        jtemp4 => StoreFrontInventoryStatisticsData_jm_getInstance_0()
        jtemp5 = this%jm_getNumber_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp4%f_NUMBEROFITEMS, JR_toString(jtemp5))
        jtemp6 => StoreFrontInventoryStatisticsData_jm_getInstance_0()
        jtemp7 => this%jm_getTotal_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp6%f_TOTALVALUE, jtemp7%jm_toString_0())
        jresult => j_hashMap
        return
  end function

  recursive function StoreFrontInventoryStatistics_jm_toVector_0(this) result(jresult)
    class(StoreFrontInventoryStatistics), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreFrontInventoryStatistics_jm_getKey_0(this) result(jresult)
    class(StoreFrontInventoryStatistics), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function
end module StoreFrontInventoryStatistics_m

