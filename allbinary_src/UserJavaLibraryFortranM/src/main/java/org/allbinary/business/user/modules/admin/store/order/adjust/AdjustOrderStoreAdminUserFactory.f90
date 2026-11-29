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
! package org.allbinary.business.user.modules.admin.store.order.adjust
module AdjustOrderStoreAdminUserFactory_m
  use JR_m
  use HashMap_m
  use UserFactoryInterface_m
  use UserInterface_m
  use AdjustOrderStoreAdminUser_m
  implicit none

  type, extends(UserFactoryInterface) :: AdjustOrderStoreAdminUserFactory
  contains
    procedure :: jm_getInstance_0 => AdjustOrderStoreAdminUserFactory_jm_getInstance_0
    procedure :: jm_getInstance_1 => AdjustOrderStoreAdminUserFactory_jm_getInstance_1
  end type


contains

  function AdjustOrderStoreAdminUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdjustOrderStoreAdminUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdjustOrderStoreAdminUserFactory)
      jresult => object
    end select
  end function

  recursive function AdjustOrderStoreAdminUserFactory_jnew_0() result(this)
    class(AdjustOrderStoreAdminUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdjustOrderStoreAdminUserFactory'
        continue
  end function

  recursive function AdjustOrderStoreAdminUserFactory_jm_getInstance_0(this) result(jresult)
    class(AdjustOrderStoreAdminUserFactory), target :: this
    class(UserInterface), pointer :: jresult
        jresult => AdjustOrderStoreAdminUser_jnew_0()
        return
  end function

  recursive function AdjustOrderStoreAdminUserFactory_jm_getInstance_1(this, j_hashMap) result(jresult)
    class(AdjustOrderStoreAdminUserFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
        jresult => AdjustOrderStoreAdminUser_jnew_1(j_hashMap)
        return
  end function
end module AdjustOrderStoreAdminUserFactory_m

