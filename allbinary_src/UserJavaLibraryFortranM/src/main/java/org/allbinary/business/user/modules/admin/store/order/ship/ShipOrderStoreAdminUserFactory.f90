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
! package org.allbinary.business.user.modules.admin.store.order.ship
module ShipOrderStoreAdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use ShipOrderStoreAdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: ShipOrderStoreAdminUserFactory
  contains
    procedure :: jm_getInstance_0 => ShipOrderStoreAdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => ShipOrderStoreAdminUserFactory_jm_getInstance_1
  end type


contains

  function ShipOrderStoreAdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShipOrderStoreAdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShipOrderStoreAdminUserFactory)
      jresult => object
    end select
  end function

  recursive function ShipOrderStoreAdminUserFactory_jnew_0() result(this)
    class(ShipOrderStoreAdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'ShipOrderStoreAdminUserFactory'
        continue
  end function

  recursive function ShipOrderStoreAdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(ShipOrderStoreAdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => ShipOrderStoreAdminUser_jnew_0()
        return
  end function

  recursive function ShipOrderStoreAdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(ShipOrderStoreAdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => ShipOrderStoreAdminUser_jnew_1(j_hashMap)
        return
  end function
end module ShipOrderStoreAdminUserFactory_m

